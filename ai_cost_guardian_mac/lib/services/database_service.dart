import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../models/ai_provider.dart';
import '../models/usage_record.dart';
import '../models/project.dart';
import '../models/alert.dart';
import 'dart:convert';

class DatabaseService {
  static Database? _database;
  static final DatabaseService instance = DatabaseService._init();

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('ai_cost_guardian.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    // Initialize FFI for desktop
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    final String dbPath = join(appDocDir.path, 'AIcostGuardian', fileName);
    
    // Create directory if it doesn't exist
    final dbDir = Directory(dirname(dbPath));
    if (!await dbDir.exists()) {
      await dbDir.create(recursive: true);
    }

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    // Create providers table
    await db.execute('''
      CREATE TABLE providers (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        api_key TEXT NOT NULL,
        base_url TEXT,
        organization_id TEXT,
        pricing TEXT NOT NULL,
        is_active INTEGER NOT NULL,
        created_at TEXT NOT NULL,
        updated_at TEXT,
        metadata TEXT
      )
    ''');

    // Create usage_records table
    await db.execute('''
      CREATE TABLE usage_records (
        id TEXT PRIMARY KEY,
        provider_id TEXT NOT NULL,
        provider_name TEXT NOT NULL,
        model TEXT NOT NULL,
        prompt_tokens INTEGER NOT NULL,
        completion_tokens INTEGER NOT NULL,
        total_tokens INTEGER NOT NULL,
        cost REAL NOT NULL,
        timestamp TEXT NOT NULL,
        project_id TEXT,
        project_name TEXT,
        endpoint TEXT,
        request_id TEXT,
        status_code INTEGER,
        latency_ms REAL,
        metadata TEXT,
        error TEXT,
        FOREIGN KEY (provider_id) REFERENCES providers (id)
      )
    ''');

    // Create projects table
    await db.execute('''
      CREATE TABLE projects (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT,
        budget REAL NOT NULL,
        spent REAL NOT NULL,
        created_at TEXT NOT NULL,
        updated_at TEXT,
        is_active INTEGER NOT NULL,
        color TEXT,
        metadata TEXT
      )
    ''');

    // Create alerts table
    await db.execute('''
      CREATE TABLE alerts (
        id TEXT PRIMARY KEY,
        type TEXT NOT NULL,
        severity TEXT NOT NULL,
        title TEXT NOT NULL,
        message TEXT NOT NULL,
        timestamp TEXT NOT NULL,
        is_read INTEGER NOT NULL,
        project_id TEXT,
        provider_id TEXT,
        metadata TEXT
      )
    ''');

    // Create indexes for better performance
    await db.execute('CREATE INDEX idx_usage_timestamp ON usage_records(timestamp)');
    await db.execute('CREATE INDEX idx_usage_provider ON usage_records(provider_id)');
    await db.execute('CREATE INDEX idx_usage_project ON usage_records(project_id)');
    await db.execute('CREATE INDEX idx_alerts_timestamp ON alerts(timestamp)');
  }

  // Provider CRUD operations
  Future<String> insertProvider(AIProvider provider) async {
    final db = await database;
    await db.insert('providers', {
      'id': provider.id,
      'name': provider.name,
      'type': provider.type.toString(),
      'api_key': provider.apiKey,
      'base_url': provider.baseUrl,
      'organization_id': provider.organizationId,
      'pricing': jsonEncode(provider.pricing),
      'is_active': provider.isActive ? 1 : 0,
      'created_at': provider.createdAt.toIso8601String(),
      'updated_at': provider.updatedAt?.toIso8601String(),
      'metadata': provider.metadata != null ? jsonEncode(provider.metadata) : null,
    });
    return provider.id;
  }

  Future<List<AIProvider>> getProviders() async {
    final db = await database;
    final maps = await db.query('providers', orderBy: 'created_at DESC');
    return maps.map((map) => _providerFromMap(map)).toList();
  }

  Future<AIProvider?> getProvider(String id) async {
    final db = await database;
    final maps = await db.query('providers', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return _providerFromMap(maps.first);
  }

  Future<void> updateProvider(AIProvider provider) async {
    final db = await database;
    await db.update(
      'providers',
      {
        'name': provider.name,
        'type': provider.type.toString(),
        'api_key': provider.apiKey,
        'base_url': provider.baseUrl,
        'organization_id': provider.organizationId,
        'pricing': jsonEncode(provider.pricing),
        'is_active': provider.isActive ? 1 : 0,
        'updated_at': DateTime.now().toIso8601String(),
        'metadata': provider.metadata != null ? jsonEncode(provider.metadata) : null,
      },
      where: 'id = ?',
      whereArgs: [provider.id],
    );
  }

  Future<void> deleteProvider(String id) async {
    final db = await database;
    await db.delete('providers', where: 'id = ?', whereArgs: [id]);
  }

  // Usage Record CRUD operations
  Future<String> insertUsageRecord(UsageRecord record) async {
    final db = await database;
    await db.insert('usage_records', {
      'id': record.id,
      'provider_id': record.providerId,
      'provider_name': record.providerName,
      'model': record.model,
      'prompt_tokens': record.promptTokens,
      'completion_tokens': record.completionTokens,
      'total_tokens': record.totalTokens,
      'cost': record.cost,
      'timestamp': record.timestamp.toIso8601String(),
      'project_id': record.projectId,
      'project_name': record.projectName,
      'endpoint': record.endpoint,
      'request_id': record.requestId,
      'status_code': record.statusCode,
      'latency_ms': record.latencyMs,
      'metadata': record.metadata != null ? jsonEncode(record.metadata) : null,
      'error': record.error,
    });
    return record.id;
  }

  Future<List<UsageRecord>> getUsageRecords({
    DateTime? startDate,
    DateTime? endDate,
    String? providerId,
    String? projectId,
    int? limit,
  }) async {
    final db = await database;
    String whereClause = '1=1';
    List<dynamic> whereArgs = [];

    if (startDate != null) {
      whereClause += ' AND timestamp >= ?';
      whereArgs.add(startDate.toIso8601String());
    }
    if (endDate != null) {
      whereClause += ' AND timestamp <= ?';
      whereArgs.add(endDate.toIso8601String());
    }
    if (providerId != null) {
      whereClause += ' AND provider_id = ?';
      whereArgs.add(providerId);
    }
    if (projectId != null) {
      whereClause += ' AND project_id = ?';
      whereArgs.add(projectId);
    }

    final maps = await db.query(
      'usage_records',
      where: whereClause,
      whereArgs: whereArgs,
      orderBy: 'timestamp DESC',
      limit: limit,
    );
    
    return maps.map((map) => _usageRecordFromMap(map)).toList();
  }

  // Project CRUD operations
  Future<String> insertProject(Project project) async {
    final db = await database;
    await db.insert('projects', {
      'id': project.id,
      'name': project.name,
      'description': project.description,
      'budget': project.budget,
      'spent': project.spent,
      'created_at': project.createdAt.toIso8601String(),
      'updated_at': project.updatedAt?.toIso8601String(),
      'is_active': project.isActive ? 1 : 0,
      'color': project.color,
      'metadata': project.metadata != null ? jsonEncode(project.metadata) : null,
    });
    return project.id;
  }

  Future<List<Project>> getProjects() async {
    final db = await database;
    final maps = await db.query('projects', orderBy: 'created_at DESC');
    return maps.map((map) => _projectFromMap(map)).toList();
  }

  Future<void> updateProject(Project project) async {
    final db = await database;
    await db.update(
      'projects',
      {
        'name': project.name,
        'description': project.description,
        'budget': project.budget,
        'spent': project.spent,
        'updated_at': DateTime.now().toIso8601String(),
        'is_active': project.isActive ? 1 : 0,
        'color': project.color,
        'metadata': project.metadata != null ? jsonEncode(project.metadata) : null,
      },
      where: 'id = ?',
      whereArgs: [project.id],
    );
  }

  // Alert CRUD operations
  Future<String> insertAlert(Alert alert) async {
    final db = await database;
    await db.insert('alerts', {
      'id': alert.id,
      'type': alert.type.toString(),
      'severity': alert.severity.toString(),
      'title': alert.title,
      'message': alert.message,
      'timestamp': alert.timestamp.toIso8601String(),
      'is_read': alert.isRead ? 1 : 0,
      'project_id': alert.projectId,
      'provider_id': alert.providerId,
      'metadata': alert.metadata != null ? jsonEncode(alert.metadata) : null,
    });
    return alert.id;
  }

  Future<List<Alert>> getAlerts({bool? unreadOnly}) async {
    final db = await database;
    final maps = await db.query(
      'alerts',
      where: unreadOnly == true ? 'is_read = 0' : null,
      orderBy: 'timestamp DESC',
    );
    return maps.map((map) => _alertFromMap(map)).toList();
  }

  Future<void> markAlertAsRead(String id) async {
    final db = await database;
    await db.update(
      'alerts',
      {'is_read': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Analytics queries
  Future<Map<String, double>> getTotalCostByProvider({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await database;
    String whereClause = '1=1';
    List<dynamic> whereArgs = [];

    if (startDate != null) {
      whereClause += ' AND timestamp >= ?';
      whereArgs.add(startDate.toIso8601String());
    }
    if (endDate != null) {
      whereClause += ' AND timestamp <= ?';
      whereArgs.add(endDate.toIso8601String());
    }

    final result = await db.rawQuery('''
      SELECT provider_name, SUM(cost) as total_cost
      FROM usage_records
      WHERE $whereClause
      GROUP BY provider_name
    ''', whereArgs);

    return Map.fromEntries(
      result.map((row) => MapEntry(
        row['provider_name'] as String,
        row['total_cost'] as double,
      )),
    );
  }

  // Helper methods for mapping
  AIProvider _providerFromMap(Map<String, dynamic> map) {
    return AIProvider(
      id: map['id'],
      name: map['name'],
      type: AIProviderType.values.firstWhere(
        (e) => e.toString() == map['type'],
      ),
      apiKey: map['api_key'],
      baseUrl: map['base_url'],
      organizationId: map['organization_id'],
      pricing: Map<String, double>.from(jsonDecode(map['pricing'])),
      isActive: map['is_active'] == 1,
      createdAt: DateTime.parse(map['created_at']),
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at']) : null,
      metadata: map['metadata'] != null ? jsonDecode(map['metadata']) : null,
    );
  }

  UsageRecord _usageRecordFromMap(Map<String, dynamic> map) {
    return UsageRecord(
      id: map['id'],
      providerId: map['provider_id'],
      providerName: map['provider_name'],
      model: map['model'],
      promptTokens: map['prompt_tokens'],
      completionTokens: map['completion_tokens'],
      totalTokens: map['total_tokens'],
      cost: map['cost'],
      timestamp: DateTime.parse(map['timestamp']),
      projectId: map['project_id'],
      projectName: map['project_name'],
      endpoint: map['endpoint'],
      requestId: map['request_id'],
      statusCode: map['status_code'],
      latencyMs: map['latency_ms'],
      metadata: map['metadata'] != null ? jsonDecode(map['metadata']) : null,
      error: map['error'],
    );
  }

  Project _projectFromMap(Map<String, dynamic> map) {
    return Project(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      budget: map['budget'],
      spent: map['spent'],
      createdAt: DateTime.parse(map['created_at']),
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at']) : null,
      isActive: map['is_active'] == 1,
      color: map['color'],
      metadata: map['metadata'] != null ? jsonDecode(map['metadata']) : null,
    );
  }

  Alert _alertFromMap(Map<String, dynamic> map) {
    return Alert(
      id: map['id'],
      type: AlertType.values.firstWhere(
        (e) => e.toString() == map['type'],
      ),
      severity: AlertSeverity.values.firstWhere(
        (e) => e.toString() == map['severity'],
      ),
      title: map['title'],
      message: map['message'],
      timestamp: DateTime.parse(map['timestamp']),
      isRead: map['is_read'] == 1,
      projectId: map['project_id'],
      providerId: map['provider_id'],
      metadata: map['metadata'] != null ? jsonDecode(map['metadata']) : null,
    );
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}