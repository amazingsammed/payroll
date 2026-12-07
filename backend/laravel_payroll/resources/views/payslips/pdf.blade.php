<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <title>{{ $payslip->payslip_number }}</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: DejaVu Sans, Arial, sans-serif; color: #17202a; font-size: 11px; margin: 28px; }
        .header { display: flex; justify-content: space-between; border-bottom: 3px solid #0f766e; padding-bottom: 14px; }
        .brand h1 { margin: 0; font-size: 20px; color: #0f766e; }
        .brand p { margin: 3px 0; color: #667085; }
        .meta { text-align: right; }
        .meta h2 { margin: 0 0 4px; font-size: 16px; letter-spacing: 1px; text-transform: uppercase; color: #344054; }
        .badge { display: inline-block; background: #ecfdf5; color: #065f46; padding: 3px 8px; border-radius: 10px; font-size: 10px; }
        .grid { width: 100%; margin-top: 18px; border-collapse: collapse; }
        .grid td { padding: 4px 6px; vertical-align: top; }
        .label { color: #667085; width: 28%; }
        .value { font-weight: 600; }
        .section { margin-top: 20px; }
        .section h3 { font-size: 12px; text-transform: uppercase; color: #0f766e; border-bottom: 1px solid #d1d5db; padding-bottom: 4px; letter-spacing: .6px; }
        table.items { width: 100%; border-collapse: collapse; }
        table.items th { text-align: left; background: #f3f4f6; padding: 6px; font-size: 10px; text-transform: uppercase; color: #475467; }
        table.items td { padding: 5px 6px; border-bottom: 1px solid #eef0f3; }
        table.items td.amount, table.items th.amount { text-align: right; }
        .totals { width: 100%; border-collapse: collapse; margin-top: 6px; }
        .totals td { padding: 6px; }
        .totals .label { text-align: right; color: #475467; }
        .totals .value { text-align: right; font-weight: 600; }
        .net { background: #0f766e; color: #fff; font-size: 14px; }
        .net td { padding: 10px; }
        .two-col { display: flex; gap: 20px; }
        .two-col > div { flex: 1; }
        .footer { margin-top: 26px; font-size: 9px; color: #98a2b3; border-top: 1px solid #e5e7eb; padding-top: 8px; }
        .ytd td { padding: 4px 6px; }
    </style>
</head>
<body>
<div class="header">
    <div class="brand">
        <h1>{{ $organization?->name ?? 'Employer' }}</h1>
        <p>{{ $employee->legalEntity?->name ?? '' }}</p>
        <p>{{ $employee->legalEntity?->address ?? '' }} {{ $employee->legalEntity?->city ?? '' }}</p>
        <p>TIN: {{ $employee->legalEntity?->tin ?? '—' }} · SSNIT Employer: {{ $employee->legalEntity?->ssnit_employer_number ?? '—' }}</p>
    </div>
    <div class="meta">
        <h2>Payslip</h2>
        <p class="badge">{{ $payslip->period_code }}</p>
        <p>Payslip No: <strong>{{ $payslip->payslip_number }}</strong></p>
        <p>Payment Date: <strong>{{ \Illuminate\Support\Carbon::parse($data['period']['end'] ?? now())->toFormattedDateString() }}</strong></p>
    </div>
</div>

<table class="grid">
    <tr>
        <td class="label">Employee</td><td class="value">{{ $employee->full_name }}</td>
        <td class="label">Employee Number</td><td class="value">{{ $employee->employee_number }}</td>
    </tr>
    <tr>
        <td class="label">Department</td><td class="value">{{ $employee->department?->name ?? '—' }}</td>
        <td class="label">Branch</td><td class="value">{{ $employee->branch?->name ?? '—' }}</td>
    </tr>
    <tr>
        <td class="label">Grade / Step</td><td class="value">{{ $employee->jobGrade?->name ?? '—' }} / {{ $employee->salaryStep?->step_number ?? '—' }}</td>
        <td class="label">SSNIT Number</td><td class="value">{{ $employee->ssnit_number ?? '—' }}</td>
    </tr>
    <tr>
        <td class="label">TIN</td><td class="value">{{ $employee->tin ?? '—' }}</td>
        <td class="label">Bank Account</td><td class="value">{{ $employee->bank_name }} · {{ $employee->bank_account_number }}</td>
    </tr>
</table>

<div class="two-col">
    <div class="section">
        <h3>Earnings</h3>
        <table class="items">
            <thead><tr><th>Description</th><th class="amount">Amount (GHS)</th></tr></thead>
            <tbody>
            @foreach(($data['earnings'] ?? []) as $earning)
                <tr><td>{{ $earning['name'] }}</td><td class="amount">{{ number_format((float) $earning['amount'], 2) }}</td></tr>
            @endforeach
            </tbody>
        </table>
        <table class="totals">
            <tr><td class="label">Gross Pay</td><td class="value">{{ number_format((float) $payslip->gross_pay, 2) }}</td></tr>
        </table>
    </div>
    <div class="section">
        <h3>Deductions</h3>
        <table class="items">
            <thead><tr><th>Description</th><th class="amount">Amount (GHS)</th></tr></thead>
            <tbody>
            @foreach(($data['deductions'] ?? []) as $deduction)
                <tr><td>{{ $deduction['name'] }} @if($deduction['statutory'] ?? false)<span style="color:#0f766e">(statutory)</span>@endif</td><td class="amount">{{ number_format((float) $deduction['amount'], 2) }}</td></tr>
            @endforeach
            </tbody>
        </table>
        <table class="totals">
            <tr><td class="label">Total Deductions</td><td class="value">{{ number_format((float) $payslip->total_deductions, 2) }}</td></tr>
        </table>
    </div>
</div>

<table class="totals">
    <tr class="net"><td>NET PAY</td><td class="value">GHS {{ number_format((float) $payslip->net_pay, 2) }}</td></tr>
</table>

<div class="two-col">
    <div class="section">
        <h3>Employer Contributions</h3>
        <table class="ytd">
            <tr><td>Employer SSNIT (13%)</td><td class="value">{{ number_format((float) ($data['statutory']['employer_pension'] ?? 0), 2) }}</td></tr>
            <tr><td>Total Employer Cost</td><td class="value">{{ number_format((float) ($data['totals']['employer_cost'] ?? 0), 2) }}</td></tr>
        </table>
    </div>
    <div class="section">
        <h3>Year to Date</h3>
        <table class="ytd">
            <tr><td>Gross Earnings</td><td class="value">{{ number_format((float) ($data['ytd']['gross'] ?? 0), 2) }}</td></tr>
            <tr><td>PAYE</td><td class="value">{{ number_format((float) ($data['ytd']['paye'] ?? 0), 2) }}</td></tr>
            <tr><td>Pension</td><td class="value">{{ number_format((float) ($data['ytd']['pension'] ?? 0), 2) }}</td></tr>
        </table>
    </div>
</div>

<div class="footer">
    This payslip is computer generated and is confidential. PAYE and SSNIT figures are calculated using the statutory schedule effective for the payroll period.
    Generated on {{ now()->toDayDateTimeString() }}.
</div>
</body>
</html>
