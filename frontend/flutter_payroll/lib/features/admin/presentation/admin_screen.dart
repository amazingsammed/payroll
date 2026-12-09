import 'package:flutter/material.dart';

import '../data/admin_repository.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 3, vsync: this);
  final AdminRepository _repository = AdminRepository();
  Map<String, dynamic>? _meta;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeta();
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _loadMeta() async {
    try {
      final meta = await _repository.meta();
      if (!mounted) return;
      setState(() {
        _meta = meta;
        _error = null;
      });
    } catch (exception) {
      if (!mounted) return;
      setState(() => _error = exception.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: Colors.white,
          child: TabBar(
            controller: _tabs,
            labelColor: const Color(0xFF047857),
            indicatorColor: const Color(0xFF047857),
            tabs: const [
              Tab(text: 'Analysis dimensions'),
              Tab(text: 'Salary grades'),
              Tab(text: 'Register employee'),
            ],
          ),
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(_error!, style: const TextStyle(color: Color(0xFFBE123C))),
          ),
        Expanded(
          child: TabBarView(
            controller: _tabs,
            children: [
              _AnalysisCodesTab(repository: _repository),
              _SalaryGradesTab(repository: _repository),
              _RegisterEmployeeTab(repository: _repository, meta: _meta, onRefreshMeta: _loadMeta),
            ],
          ),
        ),
      ],
    );
  }
}

class _AnalysisCodesTab extends StatefulWidget {
  const _AnalysisCodesTab({required this.repository});

  final AdminRepository repository;

  @override
  State<_AnalysisCodesTab> createState() => _AnalysisCodesTabState();
}

class _AnalysisCodesTabState extends State<_AnalysisCodesTab> {
  List<Map<String, dynamic>> _codes = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final codes = await widget.repository.analysisCodes();
      if (!mounted) return;
      setState(() => _codes = codes);
    } catch (exception) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(exception.toString())));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _editCode({Map<String, dynamic>? code}) async {
    final codeController = TextEditingController(text: code?['code']?.toString() ?? '');
    final nameController = TextEditingController(text: code?['name']?.toString() ?? '');
    final descriptionController = TextEditingController(text: code?['description']?.toString() ?? '');
    var active = code?['is_active'] != false;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(code == null ? 'New analysis dimension' : 'Edit analysis dimension'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: codeController, decoration: const InputDecoration(labelText: 'Code', hintText: 'employee_type')),
                const SizedBox(height: 12),
                TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
                const SizedBox(height: 12),
                TextField(controller: descriptionController, decoration: const InputDecoration(labelText: 'Description')),
                SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Active'), value: active, onChanged: (value) => setDialogState(() => active = value)),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Save')),
          ],
        ),
      ),
    );

    if (saved == true) {
      try {
        final payload = {
          'code': codeController.text.trim(),
          'name': nameController.text.trim(),
          'description': descriptionController.text.trim(),
          'is_active': active,
        };
        if (code == null) {
          await widget.repository.createAnalysisCode(payload);
        } else {
          await widget.repository.updateAnalysisCode(code['id'] as int, payload);
        }
        await _load();
      } catch (exception) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(exception.toString())));
      }
    }

    codeController.dispose();
    nameController.dispose();
    descriptionController.dispose();
  }

  Future<void> _editDimension(Map<String, dynamic> code, {Map<String, dynamic>? dimension}) async {
    final codeController = TextEditingController(text: dimension?['code']?.toString() ?? '');
    final nameController = TextEditingController(text: dimension?['name']?.toString() ?? '');
    final orderController = TextEditingController(text: dimension?['sort_order']?.toString() ?? '0');
    var active = dimension?['is_active'] != false;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text('${dimension == null ? 'New' : 'Edit'} analysis code — ${code['name']}'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: codeController, decoration: const InputDecoration(labelText: 'Code')),
                const SizedBox(height: 12),
                TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
                const SizedBox(height: 12),
                TextField(controller: orderController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Sort order')),
                SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Active'), value: active, onChanged: (value) => setDialogState(() => active = value)),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Save')),
          ],
        ),
      ),
    );

    if (saved == true) {
      try {
        final payload = {
          'code': codeController.text.trim(),
          'name': nameController.text.trim(),
          'sort_order': int.tryParse(orderController.text) ?? 0,
          'is_active': active,
        };
        if (dimension == null) {
          await widget.repository.createDimension(code['id'] as int, payload);
        } else {
          await widget.repository.updateDimension(dimension['id'] as int, payload);
        }
        await _load();
      } catch (exception) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(exception.toString())));
      }
    }

    codeController.dispose();
    nameController.dispose();
    orderController.dispose();
  }

  Future<void> _deleteCode(Map<String, dynamic> code) async {
    final confirmed = await _confirm('Delete ${code['name']} and all dimensions?');
    if (!confirmed) return;
    try {
      await widget.repository.deleteAnalysisCode(code['id'] as int);
      await _load();
    } catch (exception) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(exception.toString())));
    }
  }

  Future<void> _deleteDimension(Map<String, dynamic> dimension) async {
    final confirmed = await _confirm('Delete ${dimension['name']}?');
    if (!confirmed) return;
    try {
      await widget.repository.deleteDimension(dimension['id'] as int);
      await _load();
    } catch (exception) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(exception.toString())));
    }
  }

  Future<bool> _confirm(String message) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(message),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
              FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Row(
            children: [
              const Expanded(child: Text('Analysis dimensions are headers; codes are the lines', style: TextStyle(fontWeight: FontWeight.w600))),
              FilledButton.icon(onPressed: () => _editCode(), icon: const Icon(Icons.add), label: const Text('Dimension')),
            ],
          ),
          const SizedBox(height: 8),
          for (final code in _codes)
            Card(
              child: ExpansionTile(
                title: Text('${code['name']} · ${code['code']}', style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(code['description']?.toString() ?? 'No description'),
                childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(onPressed: () => _editDimension(code), icon: const Icon(Icons.add, size: 16), label: const Text('Analysis code')),
                      IconButton(onPressed: () => _editCode(code: code), icon: const Icon(Icons.edit_outlined, size: 18)),
                      IconButton(onPressed: () => _deleteCode(code), icon: const Icon(Icons.delete_outline, size: 18, color: Color(0xFFBE123C))),
                    ],
                  ),
                  for (final dimension in (code['dimensions'] as List? ?? const []).cast<Map>())
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(dimension['name'].toString()),
                      subtitle: Text('${dimension['code']} · order ${dimension['sort_order']}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(onPressed: () => _editDimension(code, dimension: Map<String, dynamic>.from(dimension)), icon: const Icon(Icons.edit_outlined, size: 18)),
                          IconButton(onPressed: () => _deleteDimension(Map<String, dynamic>.from(dimension)), icon: const Icon(Icons.delete_outline, size: 18, color: Color(0xFFBE123C))),
                        ],
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _SalaryGradesTab extends StatefulWidget {
  const _SalaryGradesTab({required this.repository});

  final AdminRepository repository;

  @override
  State<_SalaryGradesTab> createState() => _SalaryGradesTabState();
}

class _SalaryGradesTabState extends State<_SalaryGradesTab> {
  List<Map<String, dynamic>> _grades = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final grades = await widget.repository.salaryGrades();
      if (!mounted) return;
      setState(() => _grades = grades);
    } catch (exception) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(exception.toString())));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _editGrade({Map<String, dynamic>? grade}) async {
    final payload = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => _SalaryGradeDialog(grade: grade),
    );
    if (payload == null) return;

    try {
      if (grade == null) {
        await widget.repository.createSalaryGrade(payload);
      } else {
        await widget.repository.updateSalaryGrade(grade['id'] as int, payload);
      }
      await _load();
    } catch (exception) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(exception.toString())));
    }
  }

  Future<void> _deleteGrade(Map<String, dynamic> grade) async {
    try {
      await widget.repository.deleteSalaryGrade(grade['id'] as int);
      await _load();
    } catch (exception) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(exception.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Row(
            children: [
              const Expanded(child: Text('Dart-model salary grades', style: TextStyle(fontWeight: FontWeight.w600))),
              FilledButton.icon(onPressed: () => _editGrade(), icon: const Icon(Icons.add), label: const Text('Grade')),
            ],
          ),
          const SizedBox(height: 8),
          for (final grade in _grades)
            Card(
              child: ExpansionTile(
                title: Text('${grade['code']} · ${grade['name']}', style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('${grade['step_count']} steps'),
                childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(onPressed: () => _editGrade(grade: grade), icon: const Icon(Icons.edit_outlined, size: 18)),
                      IconButton(onPressed: () => _deleteGrade(grade), icon: const Icon(Icons.delete_outline, size: 18, color: Color(0xFFBE123C))),
                    ],
                  ),
                  for (final step in (grade['steps'] as List? ?? const []).cast<Map>())
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text('Step ${step['number']}'),
                      trailing: Text('GHS ${step['monthly_basic']}'),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _SalaryGradeDialog extends StatefulWidget {
  const _SalaryGradeDialog({this.grade});

  final Map<String, dynamic>? grade;

  @override
  State<_SalaryGradeDialog> createState() => _SalaryGradeDialogState();
}

class _SalaryGradeDialogState extends State<_SalaryGradeDialog> {
  late final TextEditingController _code = TextEditingController(text: widget.grade?['code']?.toString() ?? '');
  late final TextEditingController _name = TextEditingController(text: widget.grade?['name']?.toString() ?? '');
  final List<Map<String, TextEditingController>> _steps = [];
  bool _active = true;

  @override
  void initState() {
    super.initState();
    _active = widget.grade?['is_active'] != false;
    final existing = (widget.grade?['steps'] as List? ?? const []).cast<Map>();
    if (existing.isEmpty) {
      _steps.add(_newStep(1));
      _steps.add(_newStep(2));
    } else {
      for (final step in existing) {
        _steps.add({
          'number': TextEditingController(text: step['number'].toString()),
          'amount': TextEditingController(text: step['monthly_basic'].toString()),
        });
      }
    }
  }

  Map<String, TextEditingController> _newStep(int number) {
    return {
      'number': TextEditingController(text: '$number'),
      'amount': TextEditingController(),
    };
  }

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
    for (final step in _steps) {
      step['number']?.dispose();
      step['amount']?.dispose();
    }
    super.dispose();
  }

  void _addStep() {
    setState(() {
      _steps.add(_newStep(_steps.length + 1));
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.grade == null ? 'New salary grade' : 'Edit salary grade'),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: _code, decoration: const InputDecoration(labelText: 'Code')),
              const SizedBox(height: 12),
              TextField(controller: _name, decoration: const InputDecoration(labelText: 'Name')),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Expanded(child: Text('Steps', style: TextStyle(fontWeight: FontWeight.w600))),
                  TextButton.icon(onPressed: _addStep, icon: const Icon(Icons.add, size: 16), label: const Text('Add')),
                ],
              ),
              for (var index = 0; index < _steps.length; index++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      SizedBox(width: 70, child: TextField(controller: _steps[index]['number'], keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'No.'))),
                      const SizedBox(width: 8),
                      Expanded(child: TextField(controller: _steps[index]['amount'], keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Monthly basic'))),
                      IconButton(
                        onPressed: _steps.length == 1 ? null : () => setState(() {
                          _steps[index]['number']?.dispose();
                          _steps[index]['amount']?.dispose();
                          _steps.removeAt(index);
                        }),
                        icon: const Icon(Icons.delete_outline, size: 18, color: Color(0xFFBE123C)),
                      ),
                    ],
                  ),
                ),
              SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('Active'), value: _active, onChanged: (value) => setState(() => _active = value)),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(
          onPressed: () {
            final steps = _steps
                .map((step) => {
                      'number': int.tryParse(step['number']?.text ?? '') ?? 0,
                      'monthly_basic': double.tryParse(step['amount']?.text ?? '') ?? 0,
                    })
                .where((step) => (step['number'] as int) > 0)
                .toList();
            Navigator.pop(context, {
              'code': _code.text.trim(),
              'name': _name.text.trim(),
              'is_active': _active,
              'steps': steps,
            });
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _RegisterEmployeeTab extends StatefulWidget {
  const _RegisterEmployeeTab({required this.repository, required this.meta, required this.onRefreshMeta});

  final AdminRepository repository;
  final Map<String, dynamic>? meta;
  final Future<void> Function() onRefreshMeta;

  @override
  State<_RegisterEmployeeTab> createState() => _RegisterEmployeeTabState();
}

class _RegisterEmployeeTabState extends State<_RegisterEmployeeTab> {
  final _formKey = GlobalKey<FormState>();
  final _number = TextEditingController();
  final _first = TextEditingController();
  final _middle = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _jobTitle = TextEditingController();
  final _tin = TextEditingController();
  final _ssnit = TextEditingController();

  String? _status;
  String? _type;
  String? _category;
  String? _contract;
  String? _payment;
  String? _departmentCode;
  String? _branchCode;
  String? _gradeId;
  String? _step;
  String? _payrollGroupId;
  DateTime _employmentDate = DateTime.now();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _applyDefaults();
  }

  @override
  void didUpdateWidget(covariant _RegisterEmployeeTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.meta != widget.meta) _applyDefaults();
  }

  void _applyDefaults() {
    _status ??= _firstOption('employment_status');
    _type ??= _firstOption('employee_type');
    _category ??= _firstOption('employee_category');
    _contract ??= _firstOption('contract_type');
    _payment ??= _firstOption('payment_method');
  }

  String? _firstOption(String code) {
    final options = _options(code);
    return options.isEmpty ? null : options.first['code']?.toString();
  }

  List<Map<String, dynamic>> _options(String code) {
    final codes = (widget.meta?['analysis_codes'] as List? ?? const []).cast<Map>();
    Map<String, dynamic>? match;
    for (final row in codes) {
      if (row['code'] == code) {
        match = Map<String, dynamic>.from(row);
        break;
      }
    }
    return (match?['dimensions'] as List? ?? const []).map((row) => Map<String, dynamic>.from(row as Map)).toList();
  }

  List<Map<String, dynamic>> get _salaryGrades => (widget.meta?['salary_grades'] as List? ?? const []).map((row) => Map<String, dynamic>.from(row as Map)).toList();

  Map<String, dynamic>? get _selectedGrade {
    final grades = _salaryGrades;
    for (final grade in grades) {
      if (grade['id'].toString() == _gradeId) return grade;
    }
    return null;
  }

  int? _resolveId(String code, String? value, String table) {
    if (value == null || value.isEmpty) return null;
    final options = _options(code);
    for (final option in options) {
      if (option['code'] == value) {
        final metadata = option['metadata'];
        if (metadata is Map && metadata['${table}_id'] != null) return int.tryParse(metadata['${table}_id'].toString());
      }
    }
    final rows = (widget.meta?[table == 'department' ? 'departments' : 'branches'] as List? ?? const []).cast<Map>();
    for (final row in rows) {
      if (row['code'] == value) return int.tryParse(row['id'].toString());
    }
    return null;
  }

  @override
  void dispose() {
    _number.dispose();
    _first.dispose();
    _middle.dispose();
    _last.dispose();
    _email.dispose();
    _phone.dispose();
    _jobTitle.dispose();
    _tin.dispose();
    _ssnit.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    try {
      final payload = <String, dynamic>{
        'employee_number': _number.text.trim(),
        'first_name': _first.text.trim(),
        'middle_name': _middle.text.trim(),
        'last_name': _last.text.trim(),
        'email': _email.text.trim(),
        'phone': _phone.text.trim(),
        'employment_date': _employmentDate.toIso8601String().substring(0, 10),
        'employment_status': _status,
        'employment_type': _type,
        'employee_category': _category,
        'contract_type': _contract,
        'payment_method': _payment,
        'job_title': _jobTitle.text.trim(),
        'tin': _tin.text.trim(),
        'ssnit_number': _ssnit.text.trim(),
        'department_id': _resolveId('department', _departmentCode, 'department'),
        'branch_id': _resolveId('branch', _branchCode, 'branch'),
        'salary_grade_id': int.tryParse(_gradeId ?? ''),
        'salary_step': int.tryParse(_step ?? ''),
        'payroll_group_id': int.tryParse(_payrollGroupId ?? ''),
      };
      payload.removeWhere((key, value) => value == null || value.toString().isEmpty);
      await widget.repository.createEmployee(payload);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Employee registered successfully.')));
      _number.clear();
      _first.clear();
      _middle.clear();
      _last.clear();
      _email.clear();
      _phone.clear();
      _jobTitle.clear();
      _tin.clear();
      _ssnit.clear();
      setState(() {
        _gradeId = null;
        _step = null;
      });
    } catch (exception) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(exception.toString())));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.meta == null) return const Center(child: CircularProgressIndicator());

    final payrollGroups = (widget.meta?['payroll_groups'] as List? ?? const []).cast<Map>();
    final grade = _selectedGrade;
    final steps = (grade?['steps'] as List? ?? const []).cast<Map>();

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const Text('Register employee', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          _text(_number, 'Employee number', required: true),
          _text(_first, 'First name', required: true),
          _text(_middle, 'Middle name'),
          _text(_last, 'Last name', required: true),
          _text(_email, 'Email'),
          _text(_phone, 'Phone'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Employment date'),
            subtitle: Text(_employmentDate.toIso8601String().substring(0, 10)),
            trailing: const Icon(Icons.calendar_today_outlined),
            onTap: () async {
              final selected = await showDatePicker(context: context, initialDate: _employmentDate, firstDate: DateTime(2000), lastDate: DateTime(2100));
              if (selected != null) setState(() => _employmentDate = selected);
            },
          ),
          _dropdown('Employment status', 'employment_status', _status, (value) => setState(() => _status = value)),
          _dropdown('Employment type', 'employee_type', _type, (value) => setState(() => _type = value)),
          _dropdown('Employee category', 'employee_category', _category, (value) => setState(() => _category = value)),
          _dropdown('Contract type', 'contract_type', _contract, (value) => setState(() => _contract = value)),
          _dropdown('Department', 'department', _departmentCode, (value) => setState(() => _departmentCode = value)),
          _dropdown('Branch', 'branch', _branchCode, (value) => setState(() => _branchCode = value)),
          _text(_jobTitle, 'Job title'),
          _text(_tin, 'TIN'),
          _text(_ssnit, 'SSNIT number'),
          _dropdown('Payment method', 'payment_method', _payment, (value) => setState(() => _payment = value)),
          DropdownButtonFormField<String>(
            initialValue: _payrollGroupId,
            decoration: const InputDecoration(labelText: 'Payroll group'),
            items: payrollGroups.map((row) => DropdownMenuItem(value: row['id'].toString(), child: Text(row['name'].toString()))).toList(),
            onChanged: (value) => setState(() => _payrollGroupId = value),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _gradeId,
            decoration: const InputDecoration(labelText: 'Salary grade'),
            items: _salaryGrades.map((row) => DropdownMenuItem(value: row['id'].toString(), child: Text('${row['code']} · ${row['name']}'))).toList(),
            onChanged: (value) {
              setState(() {
                _gradeId = value;
                _step = null;
              });
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _step,
            decoration: const InputDecoration(labelText: 'Salary step'),
            items: steps.map((step) => DropdownMenuItem(value: step['number'].toString(), child: Text('Step ${step['number']} · GHS ${step['monthly_basic']}'))).toList(),
            onChanged: (value) => setState(() => _step = value),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _saving ? null : _submit,
            child: Text(_saving ? 'Saving…' : 'Create employee'),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _text(TextEditingController controller, String label, {bool required = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
        validator: required ? (value) => value == null || value.trim().isEmpty ? '$label is required' : null : null,
      ),
    );
  }

  Widget _dropdown(String label, String code, String? value, ValueChanged<String?> onChanged) {
    final options = _options(code);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        initialValue: value,
        decoration: InputDecoration(labelText: label),
        items: options.map((row) => DropdownMenuItem(value: row['code'].toString(), child: Text(row['name'].toString()))).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
