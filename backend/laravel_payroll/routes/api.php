<?php

use App\Http\Controllers\Api\V1\AccountingController;
use App\Http\Controllers\Api\V1\AnalysisCodeController;
use App\Http\Controllers\Api\V1\AuditController;
use App\Http\Controllers\Api\V1\AuthController;
use App\Http\Controllers\Api\V1\BudgetController;
use App\Http\Controllers\Api\V1\BusinessController;
use App\Http\Controllers\Api\V1\CompensationAssignmentController;
use App\Http\Controllers\Api\V1\EmployeeCategoryController;
use App\Http\Controllers\Api\V1\EmployeeController;
use App\Http\Controllers\Api\V1\EssController;
use App\Http\Controllers\Api\V1\ExportController;
use App\Http\Controllers\Api\V1\ImportController;
use App\Http\Controllers\Api\V1\JobGradeController;
use App\Http\Controllers\Api\V1\LeaveController;
use App\Http\Controllers\Api\V1\LoanController;
use App\Http\Controllers\Api\V1\PayComponentController;
use App\Http\Controllers\Api\V1\PayrollController;
use App\Http\Controllers\Api\V1\PayrollPeriodController;
use App\Http\Controllers\Api\V1\PayslipController;
use App\Http\Controllers\Api\V1\ReportController;
use App\Http\Controllers\Api\V1\SalaryGradeController;
use App\Http\Controllers\Api\V1\StatutoryController;
use App\Http\Controllers\Api\V1\UserController;
use App\Http\Controllers\Api\V1\WorkforceController;
use Illuminate\Support\Facades\Route;

Route::prefix('v1')->group(function () {
    Route::post('auth/login', [AuthController::class, 'login'])->middleware('throttle:10,1');

    Route::middleware(['auth:sanctum', 'tenant'])->group(function () {
        // Session and identity
        Route::get('auth/me', [AuthController::class, 'me']);
        Route::post('auth/logout', [AuthController::class, 'logout']);
        Route::get('auth/businesses', [AuthController::class, 'businesses']);
        Route::post('auth/switch-business', [AuthController::class, 'switchBusiness']);
        Route::patch('auth/profile', [AuthController::class, 'updateProfile']);

        // Business structure and configuration
        Route::get('business/meta', [BusinessController::class, 'meta']);
        Route::get('business', [BusinessController::class, 'show']);
        Route::put('business', [BusinessController::class, 'update'])->middleware('permission:business.manage');
        Route::get('business/{type}', [BusinessController::class, 'index']);
        Route::post('business/{type}', [BusinessController::class, 'store'])->middleware('permission:business.manage');
        Route::put('business/{type}/{id}', [BusinessController::class, 'updateRecord'])->middleware('permission:business.manage');
        Route::delete('business/{type}/{id}', [BusinessController::class, 'destroy'])->middleware('permission:business.manage');

        // Analysis lookup codes/dimensions and salary grades
        Route::get('analysis-codes', [AnalysisCodeController::class, 'index']);
        Route::post('analysis-codes', [AnalysisCodeController::class, 'store'])->middleware('permission:analysis.configure');
        Route::put('analysis-codes/{analysisCode}', [AnalysisCodeController::class, 'update'])->middleware('permission:analysis.configure');
        Route::delete('analysis-codes/{analysisCode}', [AnalysisCodeController::class, 'destroy'])->middleware('permission:analysis.configure');
        Route::post('analysis-codes/{analysisCode}/dimensions', [AnalysisCodeController::class, 'storeDimension'])->middleware('permission:analysis.configure');
        Route::put('analysis-code-dimensions/{dimension}', [AnalysisCodeController::class, 'updateDimension'])->middleware('permission:analysis.configure');
        Route::delete('analysis-code-dimensions/{dimension}', [AnalysisCodeController::class, 'destroyDimension'])->middleware('permission:analysis.configure');

        Route::get('employee-categories', [EmployeeCategoryController::class, 'index'])->middleware('permission:payroll.view');
        Route::post('employee-categories', [EmployeeCategoryController::class, 'store'])->middleware('permission:payroll.configure');
        Route::put('employee-categories/{employeeCategory}', [EmployeeCategoryController::class, 'update'])->middleware('permission:payroll.configure');
        Route::delete('employee-categories/{employeeCategory}', [EmployeeCategoryController::class, 'destroy'])->middleware('permission:payroll.configure');

        Route::get('salary-grades', [SalaryGradeController::class, 'index']);
        Route::post('salary-grades', [SalaryGradeController::class, 'store'])->middleware('permission:payroll.configure');
        Route::get('salary-grades/{salaryGrade}', [SalaryGradeController::class, 'show']);
        Route::put('salary-grades/{salaryGrade}', [SalaryGradeController::class, 'update'])->middleware('permission:payroll.configure');
        Route::delete('salary-grades/{salaryGrade}', [SalaryGradeController::class, 'destroy'])->middleware('permission:payroll.configure');

        Route::get('payroll-periods', [PayrollPeriodController::class, 'index']);
        Route::post('payroll-periods', [PayrollPeriodController::class, 'store'])->middleware('permission:payroll.configure');
        Route::put('payroll-periods/{payrollPeriod}', [PayrollPeriodController::class, 'update'])->middleware('permission:payroll.configure');
        Route::delete('payroll-periods/{payrollPeriod}', [PayrollPeriodController::class, 'destroy'])->middleware('permission:payroll.configure');

        // Employees and lifecycle
        Route::get('employees', [EmployeeController::class, 'index'])->middleware('permission:employee.view');
        Route::post('employees', [EmployeeController::class, 'store'])->middleware('permission:employee.create');
        Route::get('employees/{employee}', [EmployeeController::class, 'show']);
        Route::put('employees/{employee}', [EmployeeController::class, 'update']);
        Route::delete('employees/{employee}', [EmployeeController::class, 'destroy'])->middleware('permission:employee.delete');
        Route::get('employees/{employee}/salary-history', [EmployeeController::class, 'salaryHistory'])->middleware('permission:employee.salary.view');
        Route::post('employees/{employee}/salary', [EmployeeController::class, 'adjustSalary'])->middleware('permission:employee.salary.update');
        Route::get('employees/{employee}/contracts', [EmployeeController::class, 'contracts']);
        Route::post('employees/{employee}/contracts', [EmployeeController::class, 'storeContract'])->middleware('permission:contract.manage');
        Route::post('employees/{employee}/lifecycle', [EmployeeController::class, 'lifecycle'])->middleware('permission:employee.update');
        Route::get('employees/{employee}/employment-history', [EmployeeController::class, 'employmentHistory']);
        Route::get('employees/{employee}/documents', [EmployeeController::class, 'documents']);
        Route::post('employees/{employee}/documents', [EmployeeController::class, 'storeDocument']);
        Route::get('employees/{employee}/documents/{document}/download', [EmployeeController::class, 'downloadDocument'])->name('api.employee-documents.download');
        Route::get('employees/{employee}/allocations', [AccountingController::class, 'employeeAllocations']);
        Route::post('employees/{employee}/allocations', [AccountingController::class, 'storeEmployeeAllocation'])->middleware('permission:analysis.configure');

        // Compensation configuration
        Route::get('job-grades', [JobGradeController::class, 'index']);
        Route::post('job-grades', [JobGradeController::class, 'store'])->middleware('permission:payroll.configure');
        Route::get('job-grades/{jobGrade}', [JobGradeController::class, 'show']);
        Route::put('job-grades/{jobGrade}', [JobGradeController::class, 'update'])->middleware('permission:payroll.configure');
        Route::delete('job-grades/{jobGrade}', [JobGradeController::class, 'destroy'])->middleware('permission:payroll.configure');
        Route::post('job-grades/{jobGrade}/steps', [JobGradeController::class, 'storeStep'])->middleware('permission:payroll.configure');
        Route::put('job-grades/{jobGrade}/steps/{step}', [JobGradeController::class, 'updateStep'])->middleware('permission:payroll.configure');
        Route::delete('job-grades/{jobGrade}/steps/{step}', [JobGradeController::class, 'destroyStep'])->middleware('permission:payroll.configure');

        Route::get('{componentType}', [PayComponentController::class, 'index'])->whereIn('componentType', ['earning-types', 'deduction-types', 'contribution-types']);
        Route::post('{componentType}', [PayComponentController::class, 'store'])->whereIn('componentType', ['earning-types', 'deduction-types', 'contribution-types'])->middleware('permission:payroll.configure');
        Route::put('{componentType}/{id}', [PayComponentController::class, 'update'])->whereIn('componentType', ['earning-types', 'deduction-types', 'contribution-types'])->middleware('permission:payroll.configure');
        Route::delete('{componentType}/{id}', [PayComponentController::class, 'destroy'])->whereIn('componentType', ['earning-types', 'deduction-types', 'contribution-types'])->middleware('permission:payroll.configure');

        Route::get('employees/{employee}/earnings', [CompensationAssignmentController::class, 'employeeEarnings']);
        Route::post('employees/{employee}/earnings', [CompensationAssignmentController::class, 'storeEmployeeEarning'])->middleware('permission:employee.salary.update');
        Route::delete('employees/{employee}/earnings/{earning}', [CompensationAssignmentController::class, 'destroyEmployeeEarning'])->middleware('permission:employee.salary.update');
        Route::get('employees/{employee}/deductions', [CompensationAssignmentController::class, 'employeeDeductions']);
        Route::post('employees/{employee}/deductions', [CompensationAssignmentController::class, 'storeEmployeeDeduction'])->middleware('permission:employee.salary.update');
        Route::delete('employees/{employee}/deductions/{deduction}', [CompensationAssignmentController::class, 'destroyEmployeeDeduction'])->middleware('permission:employee.salary.update');
        Route::get('employees/{employee}/contributions', [CompensationAssignmentController::class, 'employeeContributions']);
        Route::post('employees/{employee}/contributions', [CompensationAssignmentController::class, 'storeEmployeeContribution'])->middleware('permission:employee.salary.update');
        Route::delete('employees/{employee}/contributions/{contribution}', [CompensationAssignmentController::class, 'destroyEmployeeContribution'])->middleware('permission:employee.salary.update');
        Route::get('payroll-inputs', [CompensationAssignmentController::class, 'payrollInputs']);
        Route::post('payroll-inputs', [CompensationAssignmentController::class, 'storePayrollInput']);
        Route::post('payroll-inputs/{input}/approve', [CompensationAssignmentController::class, 'approvePayrollInput'])->middleware('permission:payroll.approve');
        Route::delete('payroll-inputs/{input}', [CompensationAssignmentController::class, 'destroyPayrollInput']);
        Route::get('tax-reliefs', [CompensationAssignmentController::class, 'taxReliefs']);
        Route::post('tax-reliefs', [CompensationAssignmentController::class, 'storeTaxRelief'])->middleware('permission:payroll.configure');

        // Statutory configuration
        Route::get('statutory/rule-sets', [StatutoryController::class, 'index'])->middleware('permission:payroll.view');
        Route::post('statutory/rule-sets', [StatutoryController::class, 'store'])->middleware('permission:statutory.configure');
        Route::get('statutory/rule-sets/{ruleSet}', [StatutoryController::class, 'show'])->middleware('permission:payroll.view');
        Route::put('statutory/rule-sets/{ruleSet}', [StatutoryController::class, 'update'])->middleware('permission:statutory.configure');
        Route::post('statutory/rule-sets/{ruleSet}/validate', [StatutoryController::class, 'validateRuleSet'])->middleware('permission:statutory.configure');
        Route::post('statutory/rule-sets/{ruleSet}/activate', [StatutoryController::class, 'activate'])->middleware('permission:statutory.configure');
        Route::post('statutory/rule-sets/{ruleSet}/duplicate', [StatutoryController::class, 'duplicate'])->middleware('permission:statutory.configure');
        Route::get('statutory/rule-sets/{ruleSet}/audits', [StatutoryController::class, 'audits'])->middleware('permission:statutory.configure');
        Route::post('statutory/test', [StatutoryController::class, 'test'])->middleware('permission:payroll.view');
        Route::get('statutory/coverage', [StatutoryController::class, 'coverage'])->middleware('permission:payroll.view');

        // Payroll processing
        Route::get('payroll-runs', [PayrollController::class, 'index'])->middleware('permission:payroll.view');
        Route::post('payroll-runs', [PayrollController::class, 'store'])->middleware('permission:payroll.calculate');
        Route::get('payroll-runs/dashboard', [PayrollController::class, 'dashboard'])->middleware('permission:payroll.view');
        Route::get('payroll-runs/{run}', [PayrollController::class, 'show'])->middleware('permission:payroll.view');
        Route::get('payroll-runs/{run}/results', [PayrollController::class, 'results'])->middleware('permission:payroll.view');
        Route::get('payroll-runs/{run}/results/{result}', [PayrollController::class, 'result'])->middleware('permission:payroll.view');
        Route::post('payroll-runs/{run}/calculate', [PayrollController::class, 'calculate'])->middleware('permission:payroll.calculate');
        Route::post('payroll-runs/{run}/validate', [PayrollController::class, 'validateRun'])->middleware('permission:payroll.review');
        Route::post('payroll-runs/{run}/submit', [PayrollController::class, 'submit'])->middleware('permission:payroll.review');
        Route::post('payroll-runs/{run}/approve', [PayrollController::class, 'approve'])->middleware('permission:payroll.approve');
        Route::post('payroll-runs/{run}/post', [PayrollController::class, 'post'])->middleware('permission:payroll.post');
        Route::post('payroll-runs/{run}/reverse', [PayrollController::class, 'reverse'])->middleware('permission:payroll.reverse');
        Route::post('payroll-runs/{run}/reopen', [PayrollController::class, 'reopen'])->middleware('permission:payroll.approve');
        Route::get('payroll-runs/{run}/journal-preview', [PayrollController::class, 'previewJournal'])->middleware('permission:payroll.view');
        Route::post('payroll-runs/{run}/journal', [PayrollController::class, 'buildJournal'])->middleware('permission:payroll.post');
        Route::post('payroll-runs/{run}/payment-batch', [PayrollController::class, 'createPaymentBatch'])->middleware('permission:payment.manage');
        Route::get('payment-batches/{batch}/download', [PayrollController::class, 'downloadPaymentBatch'])->name('api.payment-batches.download')->middleware('permission:payment.manage');
        Route::post('payment-batches/{batch}/export', [PayrollController::class, 'exportPaymentBatch'])->middleware('permission:payment.manage');
        Route::post('payment-batches/{batch}/confirm', [PayrollController::class, 'confirmPaymentBatch'])->middleware('permission:payment.manage');

        // Payslips
        Route::get('payslips', [PayslipController::class, 'index']);
        Route::get('payslips/{payslip}', [PayslipController::class, 'show']);
        Route::get('payslips/{payslip}/pdf', [PayslipController::class, 'pdf']);
        Route::post('payslips/{payslip}/publish', [PayslipController::class, 'publish'])->middleware('permission:payslip.publish');
        Route::post('payroll-runs/{run}/publish-payslips', [PayslipController::class, 'publishRun'])->middleware('permission:payslip.publish');

        // Timesheets, attendance, overtime and shifts
        Route::get('timesheets', [WorkforceController::class, 'timesheets']);
        Route::post('timesheets', [WorkforceController::class, 'storeTimesheet']);
        Route::get('timesheets/template', [WorkforceController::class, 'timesheetTemplate']);
        Route::post('timesheets/import', [WorkforceController::class, 'importTimesheets']);
        Route::get('timesheets/{timesheet}', [WorkforceController::class, 'showTimesheet']);
        Route::put('timesheets/{timesheet}', [WorkforceController::class, 'updateTimesheet']);
        Route::post('timesheets/{timesheet}/submit', [WorkforceController::class, 'submitTimesheet']);
        Route::post('timesheets/{timesheet}/approve', [WorkforceController::class, 'approveTimesheet'])->middleware('permission:timesheet.approve');
        Route::post('timesheets/{timesheet}/reject', [WorkforceController::class, 'rejectTimesheet'])->middleware('permission:timesheet.approve');
        Route::get('attendance', [WorkforceController::class, 'attendance']);
        Route::post('attendance', [WorkforceController::class, 'storeAttendance'])->middleware('permission:attendance.manage');
        Route::post('attendance/clock-in', [WorkforceController::class, 'clockIn']);
        Route::post('attendance/clock-out', [WorkforceController::class, 'clockOut']);
        Route::get('overtime', [WorkforceController::class, 'overtime']);
        Route::post('overtime', [WorkforceController::class, 'storeOvertime']);
        Route::post('overtime/{overtime}/approve', [WorkforceController::class, 'approveOvertime'])->middleware('permission:overtime.approve');
        Route::post('overtime/{overtime}/reject', [WorkforceController::class, 'rejectOvertime'])->middleware('permission:overtime.approve');
        Route::get('shifts', [WorkforceController::class, 'shifts']);
        Route::post('shifts', [WorkforceController::class, 'storeShift'])->middleware('permission:attendance.manage');
        Route::get('attendance-devices', [WorkforceController::class, 'devices'])->middleware('permission:attendance.manage');
        Route::post('attendance-devices', [WorkforceController::class, 'storeDevice'])->middleware('permission:attendance.manage');
        Route::post('attendance-devices/{device}/sync', [WorkforceController::class, 'syncDevice'])->middleware('permission:attendance.manage');
        Route::get('payroll-adjustments', [PayrollController::class, 'adjustments'])->middleware('permission:payroll.view');
        Route::post('payroll-adjustments', [PayrollController::class, 'storeAdjustment'])->middleware('permission:payroll.review');
        Route::post('payroll-adjustments/{adjustment}/approve', [PayrollController::class, 'approveAdjustment'])->middleware('permission:payroll.approve');

        // Leave
        Route::get('leave/types', [LeaveController::class, 'types']);
        Route::post('leave/types', [LeaveController::class, 'storeType'])->middleware('permission:leave.approve');
        Route::get('leave/balances', [LeaveController::class, 'balances']);
        Route::get('leave/applications', [LeaveController::class, 'applications']);
        Route::post('leave/applications', [LeaveController::class, 'storeApplication']);
        Route::post('leave/applications/{application}/approve', [LeaveController::class, 'approve'])->middleware('permission:leave.approve');
        Route::post('leave/applications/{application}/reject', [LeaveController::class, 'reject'])->middleware('permission:leave.approve');
        Route::post('leave/applications/{application}/cancel', [LeaveController::class, 'cancel']);
        Route::post('leave/adjustments', [LeaveController::class, 'adjust'])->middleware('permission:leave.approve');

        // Loans
        Route::get('loans', [LoanController::class, 'index']);
        Route::post('loans', [LoanController::class, 'store']);
        Route::get('loans/{loan}/schedule', [LoanController::class, 'schedule']);
        Route::post('loans/{loan}/approve', [LoanController::class, 'approve'])->middleware('permission:loan.manage');
        Route::post('loans/{loan}/disburse', [LoanController::class, 'disburse'])->middleware('permission:loan.manage');
        Route::post('loans/{loan}/early-settlement', [LoanController::class, 'earlySettlement'])->middleware('permission:loan.manage');
        Route::post('loans/{loan}/write-off', [LoanController::class, 'writeOff'])->middleware('permission:loan.manage');

        // Accounting and analytics
        Route::get('accounts', [AccountingController::class, 'accounts'])->middleware('permission:accounting.report.view');
        Route::post('accounts', [AccountingController::class, 'storeAccount'])->middleware('permission:accounting.journal.post');
        Route::put('accounts/{account}', [AccountingController::class, 'updateAccount'])->middleware('permission:accounting.journal.post');
        Route::delete('accounts/{account}', [AccountingController::class, 'destroyAccount'])->middleware('permission:accounting.journal.post');
        Route::get('journals', [AccountingController::class, 'journals'])->middleware('permission:accounting.report.view');
        Route::post('journals', [AccountingController::class, 'storeJournal'])->middleware('permission:accounting.journal.post');
        Route::get('journals/{journal}', [AccountingController::class, 'showJournal'])->middleware('permission:accounting.report.view');
        Route::post('journals/{journal}/approve', [AccountingController::class, 'approveJournal'])->middleware('permission:accounting.journal.post');
        Route::post('journals/{journal}/post', [AccountingController::class, 'postJournal'])->middleware('permission:accounting.journal.post');
        Route::post('journals/{journal}/reverse', [AccountingController::class, 'reverseJournal'])->middleware('permission:accounting.journal.reverse');
        Route::get('accounting/trial-balance', [AccountingController::class, 'trialBalance'])->middleware('permission:accounting.report.view');
        Route::get('accounting/ledger', [AccountingController::class, 'ledger'])->middleware('permission:accounting.report.view');
        Route::get('analysis-dimensions', [AccountingController::class, 'analysisDimensions']);
        Route::post('analysis-dimensions', [AccountingController::class, 'storeAnalysisDimension'])->middleware('permission:analysis.configure');
        Route::put('analysis-dimensions/{dimension}', [AccountingController::class, 'updateAnalysisDimension'])->middleware('permission:analysis.configure');
        Route::post('analysis-dimensions/{dimension}/values', [AccountingController::class, 'storeAnalysisValue'])->middleware('permission:analysis.configure');
        Route::put('analysis-values/{value}', [AccountingController::class, 'updateAnalysisValue'])->middleware('permission:analysis.configure');
        Route::get('account-mappings', [AccountingController::class, 'mappings'])->middleware('permission:accounting.report.view');
        Route::post('account-mappings', [AccountingController::class, 'storeMapping'])->middleware('permission:analysis.configure');
        Route::put('account-mappings/{mapping}', [AccountingController::class, 'updateMapping'])->middleware('permission:analysis.configure');
        Route::delete('account-mappings/{mapping}', [AccountingController::class, 'destroyMapping'])->middleware('permission:analysis.configure');
        Route::get('component-analysis-rules', [AccountingController::class, 'componentAnalysisRules'])->middleware('permission:analysis.configure');
        Route::post('component-analysis-rules', [AccountingController::class, 'storeComponentAnalysisRule'])->middleware('permission:analysis.configure');

        // Budgeting
        Route::get('budgets', [BudgetController::class, 'index'])->middleware('permission:budget.manage');
        Route::post('budgets', [BudgetController::class, 'store'])->middleware('permission:budget.manage');
        Route::get('budgets/{budget}', [BudgetController::class, 'show'])->middleware('permission:budget.manage');
        Route::post('budgets/{budget}/approve', [BudgetController::class, 'approve'])->middleware('permission:budget.manage');
        Route::post('budgets/scenario', [BudgetController::class, 'scenario'])->middleware('permission:budget.manage');
        Route::post('budgets/compare', [BudgetController::class, 'compare'])->middleware('permission:budget.manage');

        // Reports
        Route::middleware('permission:report.view')->prefix('reports')->group(function () {
            Route::get('payroll-register', [ReportController::class, 'payrollRegister']);
            Route::get('payroll-summary', [ReportController::class, 'payrollSummary']);
            Route::get('paye-schedule', [ReportController::class, 'payeSchedule']);
            Route::get('ssnit-schedule', [ReportController::class, 'ssnitSchedule']);
            Route::get('cost-by-dimension', [ReportController::class, 'costByDimension']);
            Route::get('headcount', [ReportController::class, 'headcount']);
            Route::get('turnover', [ReportController::class, 'turnover']);
            Route::get('leave-balances', [ReportController::class, 'leaveBalances']);
            Route::get('overtime', [ReportController::class, 'overtime']);
            Route::get('loan-balances', [ReportController::class, 'loanBalances']);
            Route::get('budget-variance', [ReportController::class, 'budgetVariance']);
            Route::get('payroll-history', [ReportController::class, 'payrollHistory']);
            Route::get('exceptions', [ReportController::class, 'exceptions']);
            Route::get('drilldown', [ReportController::class, 'drilldown']);
        });

        // Import / export
        Route::get('imports/types', [ImportController::class, 'types'])->middleware('permission:import.manage');
        Route::get('imports/templates/{type}', [ImportController::class, 'template'])->name('api.imports.template')->middleware('permission:import.manage');
        Route::get('imports', [ImportController::class, 'index'])->middleware('permission:import.manage');
        Route::post('imports', [ImportController::class, 'upload'])->middleware('permission:import.manage');
        Route::get('imports/{batch}', [ImportController::class, 'show'])->middleware('permission:import.manage');
        Route::post('imports/{batch}/commit', [ImportController::class, 'commit'])->middleware('permission:import.manage');
        Route::get('imports/{batch}/download', [ImportController::class, 'downloadOriginal'])->name('api.imports.download')->middleware('permission:import.manage');
        Route::get('exports/types', [ExportController::class, 'types'])->middleware('permission:export.manage');
        Route::get('exports', [ExportController::class, 'index'])->middleware('permission:export.manage');
        Route::post('exports', [ExportController::class, 'store'])->middleware('permission:export.manage');
        Route::get('exports/{job}/download', [ExportController::class, 'download'])->name('api.exports.download')->middleware('permission:export.manage');
        Route::get('export-templates', [ExportController::class, 'templates'])->middleware('permission:export.manage');
        Route::post('export-templates', [ExportController::class, 'storeTemplate'])->middleware('permission:export.manage');

        // Audit, users and roles
        Route::get('audit-logs', [AuditController::class, 'index'])->middleware('permission:audit.view');
        Route::get('audit-logs/{auditLog}', [AuditController::class, 'show'])->middleware('permission:audit.view');
        Route::get('audit-modules', [AuditController::class, 'modules'])->middleware('permission:audit.view');
        Route::get('users', [UserController::class, 'index'])->middleware('permission:user.manage');
        Route::post('users', [UserController::class, 'store'])->middleware('permission:user.manage');
        Route::put('users/{user}', [UserController::class, 'update'])->middleware('permission:user.manage');
        Route::get('users/{user}/login-history', [UserController::class, 'loginHistory'])->middleware('permission:user.manage');
        Route::post('users/{user}/revoke-sessions', [UserController::class, 'revokeSessions'])->middleware('permission:user.manage');
        Route::get('roles', [UserController::class, 'roles'])->middleware('permission:user.manage');
        Route::post('roles', [UserController::class, 'storeRole'])->middleware('permission:user.manage');
        Route::get('permissions', [UserController::class, 'permissions'])->middleware('permission:user.manage');

        // Employee self-service
        Route::get('me/employee', [EmployeeController::class, 'me']);
        Route::get('me/dashboard', [EssController::class, 'dashboard']);
        Route::get('me/notifications', [EssController::class, 'notifications']);
        Route::post('me/notifications/{notification}/read', [EssController::class, 'markRead']);
    });
});

Route::fallback(fn () => response()->json(['success' => false, 'message' => 'API endpoint not found.'], 404));
