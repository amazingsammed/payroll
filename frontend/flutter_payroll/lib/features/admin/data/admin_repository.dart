import '../../../core/api_client.dart';

class AdminRepository {
  final ApiClient _api = ApiClient.instance;

  Future<Map<String, dynamic>> meta() async {
    return Map<String, dynamic>.from(await _api.get('/organization/meta') as Map);
  }

  Future<List<Map<String, dynamic>>> analysisCodes() async {
    final data = await _api.get('/analysis-codes');
    return List<dynamic>.from(data as List? ?? const []).map((row) => Map<String, dynamic>.from(row as Map)).toList();
  }

  Future<void> createAnalysisCode(Map<String, dynamic> payload) async {
    await _api.post('/analysis-codes', data: payload);
  }

  Future<void> updateAnalysisCode(int id, Map<String, dynamic> payload) async {
    await _api.put('/analysis-codes/$id', data: payload);
  }

  Future<void> deleteAnalysisCode(int id) async {
    await _api.delete('/analysis-codes/$id');
  }

  Future<void> createDimension(int codeId, Map<String, dynamic> payload) async {
    await _api.post('/analysis-codes/$codeId/dimensions', data: payload);
  }

  Future<void> updateDimension(int id, Map<String, dynamic> payload) async {
    await _api.put('/analysis-code-dimensions/$id', data: payload);
  }

  Future<void> deleteDimension(int id) async {
    await _api.delete('/analysis-code-dimensions/$id');
  }

  Future<List<Map<String, dynamic>>> salaryGrades() async {
    final data = await _api.get('/salary-grades');
    return List<dynamic>.from(data as List? ?? const []).map((row) => Map<String, dynamic>.from(row as Map)).toList();
  }

  Future<void> createSalaryGrade(Map<String, dynamic> payload) async {
    await _api.post('/salary-grades', data: payload);
  }

  Future<void> updateSalaryGrade(int id, Map<String, dynamic> payload) async {
    await _api.put('/salary-grades/$id', data: payload);
  }

  Future<void> deleteSalaryGrade(int id) async {
    await _api.delete('/salary-grades/$id');
  }

  Future<Map<String, dynamic>> createEmployee(Map<String, dynamic> payload) async {
    return Map<String, dynamic>.from(await _api.post('/employees', data: payload) as Map);
  }
}
