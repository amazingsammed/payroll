// This is a generated file - do not edit.
//
// Generated from timesheet/v1/workforce.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use timesheetDescriptor instead')
const Timesheet$json = {
  '1': 'Timesheet',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'organization_id', '3': 2, '4': 1, '5': 3, '10': 'organizationId'},
    {'1': 'employee_id', '3': 3, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'payroll_period_id', '3': 4, '4': 1, '5': 3, '10': 'payrollPeriodId'},
    {'1': 'week_start', '3': 5, '4': 1, '5': 9, '10': 'weekStart'},
    {'1': 'week_end', '3': 6, '4': 1, '5': 9, '10': 'weekEnd'},
    {'1': 'status', '3': 7, '4': 1, '5': 9, '10': 'status'},
    {
      '1': 'total_normal_hours',
      '3': 8,
      '4': 1,
      '5': 1,
      '10': 'totalNormalHours'
    },
    {
      '1': 'total_overtime_hours',
      '3': 9,
      '4': 1,
      '5': 1,
      '10': 'totalOvertimeHours'
    },
    {
      '1': 'lines',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.payroll.workforce.v1.TimesheetLine',
      '10': 'lines'
    },
    {'1': 'submitted_at', '3': 11, '4': 1, '5': 9, '10': 'submittedAt'},
    {'1': 'approved_at', '3': 12, '4': 1, '5': 9, '10': 'approvedAt'},
  ],
};

/// Descriptor for `Timesheet`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timesheetDescriptor = $convert.base64Decode(
    'CglUaW1lc2hlZXQSDgoCaWQYASABKANSAmlkEicKD29yZ2FuaXphdGlvbl9pZBgCIAEoA1IOb3'
    'JnYW5pemF0aW9uSWQSHwoLZW1wbG95ZWVfaWQYAyABKANSCmVtcGxveWVlSWQSKgoRcGF5cm9s'
    'bF9wZXJpb2RfaWQYBCABKANSD3BheXJvbGxQZXJpb2RJZBIdCgp3ZWVrX3N0YXJ0GAUgASgJUg'
    'l3ZWVrU3RhcnQSGQoId2Vla19lbmQYBiABKAlSB3dlZWtFbmQSFgoGc3RhdHVzGAcgASgJUgZz'
    'dGF0dXMSLAoSdG90YWxfbm9ybWFsX2hvdXJzGAggASgBUhB0b3RhbE5vcm1hbEhvdXJzEjAKFH'
    'RvdGFsX292ZXJ0aW1lX2hvdXJzGAkgASgBUhJ0b3RhbE92ZXJ0aW1lSG91cnMSOQoFbGluZXMY'
    'CiADKAsyIy5wYXlyb2xsLndvcmtmb3JjZS52MS5UaW1lc2hlZXRMaW5lUgVsaW5lcxIhCgxzdW'
    'JtaXR0ZWRfYXQYCyABKAlSC3N1Ym1pdHRlZEF0Eh8KC2FwcHJvdmVkX2F0GAwgASgJUgphcHBy'
    'b3ZlZEF0');

@$core.Deprecated('Use timesheetLineDescriptor instead')
const TimesheetLine$json = {
  '1': 'TimesheetLine',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'work_date', '3': 2, '4': 1, '5': 9, '10': 'workDate'},
    {'1': 'project_id', '3': 3, '4': 1, '5': 3, '10': 'projectId'},
    {'1': 'department_id', '3': 4, '4': 1, '5': 3, '10': 'departmentId'},
    {'1': 'branch_id', '3': 5, '4': 1, '5': 3, '10': 'branchId'},
    {'1': 'cost_centre_id', '3': 6, '4': 1, '5': 3, '10': 'costCentreId'},
    {'1': 'shift_id', '3': 7, '4': 1, '5': 3, '10': 'shiftId'},
    {'1': 'activity', '3': 8, '4': 1, '5': 9, '10': 'activity'},
    {'1': 'start_time', '3': 9, '4': 1, '5': 9, '10': 'startTime'},
    {'1': 'end_time', '3': 10, '4': 1, '5': 9, '10': 'endTime'},
    {'1': 'break_minutes', '3': 11, '4': 1, '5': 5, '10': 'breakMinutes'},
    {'1': 'normal_hours', '3': 12, '4': 1, '5': 1, '10': 'normalHours'},
    {'1': 'overtime_hours', '3': 13, '4': 1, '5': 1, '10': 'overtimeHours'},
    {'1': 'weekend_hours', '3': 14, '4': 1, '5': 1, '10': 'weekendHours'},
    {'1': 'holiday_hours', '3': 15, '4': 1, '5': 1, '10': 'holidayHours'},
    {'1': 'status', '3': 16, '4': 1, '5': 9, '10': 'status'},
  ],
};

/// Descriptor for `TimesheetLine`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timesheetLineDescriptor = $convert.base64Decode(
    'Cg1UaW1lc2hlZXRMaW5lEg4KAmlkGAEgASgDUgJpZBIbCgl3b3JrX2RhdGUYAiABKAlSCHdvcm'
    'tEYXRlEh0KCnByb2plY3RfaWQYAyABKANSCXByb2plY3RJZBIjCg1kZXBhcnRtZW50X2lkGAQg'
    'ASgDUgxkZXBhcnRtZW50SWQSGwoJYnJhbmNoX2lkGAUgASgDUghicmFuY2hJZBIkCg5jb3N0X2'
    'NlbnRyZV9pZBgGIAEoA1IMY29zdENlbnRyZUlkEhkKCHNoaWZ0X2lkGAcgASgDUgdzaGlmdElk'
    'EhoKCGFjdGl2aXR5GAggASgJUghhY3Rpdml0eRIdCgpzdGFydF90aW1lGAkgASgJUglzdGFydF'
    'RpbWUSGQoIZW5kX3RpbWUYCiABKAlSB2VuZFRpbWUSIwoNYnJlYWtfbWludXRlcxgLIAEoBVIM'
    'YnJlYWtNaW51dGVzEiEKDG5vcm1hbF9ob3VycxgMIAEoAVILbm9ybWFsSG91cnMSJQoOb3Zlcn'
    'RpbWVfaG91cnMYDSABKAFSDW92ZXJ0aW1lSG91cnMSIwoNd2Vla2VuZF9ob3VycxgOIAEoAVIM'
    'd2Vla2VuZEhvdXJzEiMKDWhvbGlkYXlfaG91cnMYDyABKAFSDGhvbGlkYXlIb3VycxIWCgZzdG'
    'F0dXMYECABKAlSBnN0YXR1cw==');

@$core.Deprecated('Use attendanceRecordDescriptor instead')
const AttendanceRecord$json = {
  '1': 'AttendanceRecord',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'attendance_date', '3': 3, '4': 1, '5': 9, '10': 'attendanceDate'},
    {'1': 'clock_in', '3': 4, '4': 1, '5': 9, '10': 'clockIn'},
    {'1': 'clock_out', '3': 5, '4': 1, '5': 9, '10': 'clockOut'},
    {'1': 'break_minutes', '3': 6, '4': 1, '5': 5, '10': 'breakMinutes'},
    {'1': 'status', '3': 7, '4': 1, '5': 9, '10': 'status'},
    {'1': 'source', '3': 8, '4': 1, '5': 9, '10': 'source'},
    {'1': 'latitude', '3': 9, '4': 1, '5': 1, '10': 'latitude'},
    {'1': 'longitude', '3': 10, '4': 1, '5': 1, '10': 'longitude'},
    {'1': 'work_mode', '3': 11, '4': 1, '5': 9, '10': 'workMode'},
  ],
};

/// Descriptor for `AttendanceRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attendanceRecordDescriptor = $convert.base64Decode(
    'ChBBdHRlbmRhbmNlUmVjb3JkEg4KAmlkGAEgASgDUgJpZBIfCgtlbXBsb3llZV9pZBgCIAEoA1'
    'IKZW1wbG95ZWVJZBInCg9hdHRlbmRhbmNlX2RhdGUYAyABKAlSDmF0dGVuZGFuY2VEYXRlEhkK'
    'CGNsb2NrX2luGAQgASgJUgdjbG9ja0luEhsKCWNsb2NrX291dBgFIAEoCVIIY2xvY2tPdXQSIw'
    'oNYnJlYWtfbWludXRlcxgGIAEoBVIMYnJlYWtNaW51dGVzEhYKBnN0YXR1cxgHIAEoCVIGc3Rh'
    'dHVzEhYKBnNvdXJjZRgIIAEoCVIGc291cmNlEhoKCGxhdGl0dWRlGAkgASgBUghsYXRpdHVkZR'
    'IcCglsb25naXR1ZGUYCiABKAFSCWxvbmdpdHVkZRIbCgl3b3JrX21vZGUYCyABKAlSCHdvcmtN'
    'b2Rl');

@$core.Deprecated('Use overtimeRecordDescriptor instead')
const OvertimeRecord$json = {
  '1': 'OvertimeRecord',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'overtime_date', '3': 3, '4': 1, '5': 9, '10': 'overtimeDate'},
    {'1': 'type', '3': 4, '4': 1, '5': 9, '10': 'type'},
    {'1': 'hours', '3': 5, '4': 1, '5': 1, '10': 'hours'},
    {'1': 'multiplier', '3': 6, '4': 1, '5': 1, '10': 'multiplier'},
    {
      '1': 'amount',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'amount'
    },
    {'1': 'status', '3': 8, '4': 1, '5': 9, '10': 'status'},
  ],
};

/// Descriptor for `OvertimeRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List overtimeRecordDescriptor = $convert.base64Decode(
    'Cg5PdmVydGltZVJlY29yZBIOCgJpZBgBIAEoA1ICaWQSHwoLZW1wbG95ZWVfaWQYAiABKANSCm'
    'VtcGxveWVlSWQSIwoNb3ZlcnRpbWVfZGF0ZRgDIAEoCVIMb3ZlcnRpbWVEYXRlEhIKBHR5cGUY'
    'BCABKAlSBHR5cGUSFAoFaG91cnMYBSABKAFSBWhvdXJzEh4KCm11bHRpcGxpZXIYBiABKAFSCm'
    '11bHRpcGxpZXISMAoGYW1vdW50GAcgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSBmFt'
    'b3VudBIWCgZzdGF0dXMYCCABKAlSBnN0YXR1cw==');

@$core.Deprecated('Use shiftDescriptor instead')
const Shift$json = {
  '1': 'Shift',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'code', '3': 3, '4': 1, '5': 9, '10': 'code'},
    {'1': 'start_time', '3': 4, '4': 1, '5': 9, '10': 'startTime'},
    {'1': 'end_time', '3': 5, '4': 1, '5': 9, '10': 'endTime'},
    {'1': 'break_minutes', '3': 6, '4': 1, '5': 5, '10': 'breakMinutes'},
    {'1': 'is_night_shift', '3': 7, '4': 1, '5': 8, '10': 'isNightShift'},
    {'1': 'days_of_week', '3': 8, '4': 3, '5': 5, '10': 'daysOfWeek'},
  ],
};

/// Descriptor for `Shift`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List shiftDescriptor = $convert.base64Decode(
    'CgVTaGlmdBIOCgJpZBgBIAEoA1ICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZRISCgRjb2RlGAMgAS'
    'gJUgRjb2RlEh0KCnN0YXJ0X3RpbWUYBCABKAlSCXN0YXJ0VGltZRIZCghlbmRfdGltZRgFIAEo'
    'CVIHZW5kVGltZRIjCg1icmVha19taW51dGVzGAYgASgFUgxicmVha01pbnV0ZXMSJAoOaXNfbm'
    'lnaHRfc2hpZnQYByABKAhSDGlzTmlnaHRTaGlmdBIgCgxkYXlzX29mX3dlZWsYCCADKAVSCmRh'
    'eXNPZldlZWs=');

@$core.Deprecated('Use leaveTypeDescriptor instead')
const LeaveType$json = {
  '1': 'LeaveType',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'code', '3': 2, '4': 1, '5': 9, '10': 'code'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'days_per_year', '3': 4, '4': 1, '5': 1, '10': 'daysPerYear'},
    {'1': 'is_paid', '3': 5, '4': 1, '5': 8, '10': 'isPaid'},
    {
      '1': 'requires_approval',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'requiresApproval'
    },
    {
      '1': 'gender_restriction',
      '3': 7,
      '4': 1,
      '5': 9,
      '10': 'genderRestriction'
    },
  ],
};

/// Descriptor for `LeaveType`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List leaveTypeDescriptor = $convert.base64Decode(
    'CglMZWF2ZVR5cGUSDgoCaWQYASABKANSAmlkEhIKBGNvZGUYAiABKAlSBGNvZGUSEgoEbmFtZR'
    'gDIAEoCVIEbmFtZRIiCg1kYXlzX3Blcl95ZWFyGAQgASgBUgtkYXlzUGVyWWVhchIXCgdpc19w'
    'YWlkGAUgASgIUgZpc1BhaWQSKwoRcmVxdWlyZXNfYXBwcm92YWwYBiABKAhSEHJlcXVpcmVzQX'
    'Bwcm92YWwSLQoSZ2VuZGVyX3Jlc3RyaWN0aW9uGAcgASgJUhFnZW5kZXJSZXN0cmljdGlvbg==');

@$core.Deprecated('Use leaveApplicationDescriptor instead')
const LeaveApplication$json = {
  '1': 'LeaveApplication',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'leave_type_id', '3': 3, '4': 1, '5': 3, '10': 'leaveTypeId'},
    {'1': 'start_date', '3': 4, '4': 1, '5': 9, '10': 'startDate'},
    {'1': 'end_date', '3': 5, '4': 1, '5': 9, '10': 'endDate'},
    {'1': 'days', '3': 6, '4': 1, '5': 1, '10': 'days'},
    {'1': 'reason', '3': 7, '4': 1, '5': 9, '10': 'reason'},
    {'1': 'status', '3': 8, '4': 1, '5': 9, '10': 'status'},
    {'1': 'applied_at', '3': 9, '4': 1, '5': 9, '10': 'appliedAt'},
    {'1': 'approved_at', '3': 10, '4': 1, '5': 9, '10': 'approvedAt'},
    {'1': 'rejection_reason', '3': 11, '4': 1, '5': 9, '10': 'rejectionReason'},
  ],
};

/// Descriptor for `LeaveApplication`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List leaveApplicationDescriptor = $convert.base64Decode(
    'ChBMZWF2ZUFwcGxpY2F0aW9uEg4KAmlkGAEgASgDUgJpZBIfCgtlbXBsb3llZV9pZBgCIAEoA1'
    'IKZW1wbG95ZWVJZBIiCg1sZWF2ZV90eXBlX2lkGAMgASgDUgtsZWF2ZVR5cGVJZBIdCgpzdGFy'
    'dF9kYXRlGAQgASgJUglzdGFydERhdGUSGQoIZW5kX2RhdGUYBSABKAlSB2VuZERhdGUSEgoEZG'
    'F5cxgGIAEoAVIEZGF5cxIWCgZyZWFzb24YByABKAlSBnJlYXNvbhIWCgZzdGF0dXMYCCABKAlS'
    'BnN0YXR1cxIdCgphcHBsaWVkX2F0GAkgASgJUglhcHBsaWVkQXQSHwoLYXBwcm92ZWRfYXQYCi'
    'ABKAlSCmFwcHJvdmVkQXQSKQoQcmVqZWN0aW9uX3JlYXNvbhgLIAEoCVIPcmVqZWN0aW9uUmVh'
    'c29u');

@$core.Deprecated('Use employeeLeaveBalanceDescriptor instead')
const EmployeeLeaveBalance$json = {
  '1': 'EmployeeLeaveBalance',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'leave_type_id', '3': 3, '4': 1, '5': 3, '10': 'leaveTypeId'},
    {'1': 'year', '3': 4, '4': 1, '5': 5, '10': 'year'},
    {'1': 'entitled_days', '3': 5, '4': 1, '5': 1, '10': 'entitledDays'},
    {'1': 'accrued_days', '3': 6, '4': 1, '5': 1, '10': 'accruedDays'},
    {'1': 'used_days', '3': 7, '4': 1, '5': 1, '10': 'usedDays'},
    {
      '1': 'carried_forward_days',
      '3': 8,
      '4': 1,
      '5': 1,
      '10': 'carriedForwardDays'
    },
    {'1': 'adjustment_days', '3': 9, '4': 1, '5': 1, '10': 'adjustmentDays'},
    {'1': 'balance_days', '3': 10, '4': 1, '5': 1, '10': 'balanceDays'},
  ],
};

/// Descriptor for `EmployeeLeaveBalance`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List employeeLeaveBalanceDescriptor = $convert.base64Decode(
    'ChRFbXBsb3llZUxlYXZlQmFsYW5jZRIOCgJpZBgBIAEoA1ICaWQSHwoLZW1wbG95ZWVfaWQYAi'
    'ABKANSCmVtcGxveWVlSWQSIgoNbGVhdmVfdHlwZV9pZBgDIAEoA1ILbGVhdmVUeXBlSWQSEgoE'
    'eWVhchgEIAEoBVIEeWVhchIjCg1lbnRpdGxlZF9kYXlzGAUgASgBUgxlbnRpdGxlZERheXMSIQ'
    'oMYWNjcnVlZF9kYXlzGAYgASgBUgthY2NydWVkRGF5cxIbCgl1c2VkX2RheXMYByABKAFSCHVz'
    'ZWREYXlzEjAKFGNhcnJpZWRfZm9yd2FyZF9kYXlzGAggASgBUhJjYXJyaWVkRm9yd2FyZERheX'
    'MSJwoPYWRqdXN0bWVudF9kYXlzGAkgASgBUg5hZGp1c3RtZW50RGF5cxIhCgxiYWxhbmNlX2Rh'
    'eXMYCiABKAFSC2JhbGFuY2VEYXlz');

@$core.Deprecated('Use employeeLoanDescriptor instead')
const EmployeeLoan$json = {
  '1': 'EmployeeLoan',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {'1': 'employee_id', '3': 2, '4': 1, '5': 3, '10': 'employeeId'},
    {'1': 'loan_number', '3': 3, '4': 1, '5': 9, '10': 'loanNumber'},
    {'1': 'type', '3': 4, '4': 1, '5': 9, '10': 'type'},
    {
      '1': 'principal',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'principal'
    },
    {'1': 'interest_rate', '3': 6, '4': 1, '5': 1, '10': 'interestRate'},
    {'1': 'term_months', '3': 7, '4': 1, '5': 5, '10': 'termMonths'},
    {
      '1': 'installment_amount',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'installmentAmount'
    },
    {
      '1': 'balance',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'balance'
    },
    {'1': 'status', '3': 10, '4': 1, '5': 9, '10': 'status'},
    {
      '1': 'repayments',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.payroll.workforce.v1.LoanRepayment',
      '10': 'repayments'
    },
  ],
};

/// Descriptor for `EmployeeLoan`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List employeeLoanDescriptor = $convert.base64Decode(
    'CgxFbXBsb3llZUxvYW4SDgoCaWQYASABKANSAmlkEh8KC2VtcGxveWVlX2lkGAIgASgDUgplbX'
    'Bsb3llZUlkEh8KC2xvYW5fbnVtYmVyGAMgASgJUgpsb2FuTnVtYmVyEhIKBHR5cGUYBCABKAlS'
    'BHR5cGUSNgoJcHJpbmNpcGFsGAUgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZXlSCXByaW'
    '5jaXBhbBIjCg1pbnRlcmVzdF9yYXRlGAYgASgBUgxpbnRlcmVzdFJhdGUSHwoLdGVybV9tb250'
    'aHMYByABKAVSCnRlcm1Nb250aHMSRwoSaW5zdGFsbG1lbnRfYW1vdW50GAggASgLMhgucGF5cm'
    '9sbC5jb21tb24udjEuTW9uZXlSEWluc3RhbGxtZW50QW1vdW50EjIKB2JhbGFuY2UYCSABKAsy'
    'GC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIHYmFsYW5jZRIWCgZzdGF0dXMYCiABKAlSBnN0YX'
    'R1cxJDCgpyZXBheW1lbnRzGAsgAygLMiMucGF5cm9sbC53b3JrZm9yY2UudjEuTG9hblJlcGF5'
    'bWVudFIKcmVwYXltZW50cw==');

@$core.Deprecated('Use loanRepaymentDescriptor instead')
const LoanRepayment$json = {
  '1': 'LoanRepayment',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 3, '10': 'id'},
    {
      '1': 'installment_number',
      '3': 2,
      '4': 1,
      '5': 5,
      '10': 'installmentNumber'
    },
    {'1': 'due_date', '3': 3, '4': 1, '5': 9, '10': 'dueDate'},
    {
      '1': 'amount',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'amount'
    },
    {
      '1': 'principal_portion',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'principalPortion'
    },
    {
      '1': 'interest_portion',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'interestPortion'
    },
    {
      '1': 'balance_after',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.payroll.common.v1.Money',
      '10': 'balanceAfter'
    },
    {'1': 'status', '3': 8, '4': 1, '5': 9, '10': 'status'},
  ],
};

/// Descriptor for `LoanRepayment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loanRepaymentDescriptor = $convert.base64Decode(
    'Cg1Mb2FuUmVwYXltZW50Eg4KAmlkGAEgASgDUgJpZBItChJpbnN0YWxsbWVudF9udW1iZXIYAi'
    'ABKAVSEWluc3RhbGxtZW50TnVtYmVyEhkKCGR1ZV9kYXRlGAMgASgJUgdkdWVEYXRlEjAKBmFt'
    'b3VudBgEIAEoCzIYLnBheXJvbGwuY29tbW9uLnYxLk1vbmV5UgZhbW91bnQSRQoRcHJpbmNpcG'
    'FsX3BvcnRpb24YBSABKAsyGC5wYXlyb2xsLmNvbW1vbi52MS5Nb25leVIQcHJpbmNpcGFsUG9y'
    'dGlvbhJDChBpbnRlcmVzdF9wb3J0aW9uGAYgASgLMhgucGF5cm9sbC5jb21tb24udjEuTW9uZX'
    'lSD2ludGVyZXN0UG9ydGlvbhI9Cg1iYWxhbmNlX2FmdGVyGAcgASgLMhgucGF5cm9sbC5jb21t'
    'b24udjEuTW9uZXlSDGJhbGFuY2VBZnRlchIWCgZzdGF0dXMYCCABKAlSBnN0YXR1cw==');
