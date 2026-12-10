<?php

namespace App\Services\Workforce;

use App\Models\Employee;
use App\Models\Timesheet;
use Carbon\Carbon;
use Illuminate\Support\Facades\DB;
use PhpOffice\PhpSpreadsheet\IOFactory;
use PhpOffice\PhpSpreadsheet\Shared\Date;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Style\Fill;
use PhpOffice\PhpSpreadsheet\Worksheet\Worksheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use RuntimeException;

class TimesheetImportService
{
    public const COLUMNS = [
        'employee_number',
        'date',
        'entry_time',
        'exit_time',
        'break_minutes',
        'type',
        'normal_hours',
        'overtime_hours',
        'activity',
        'remarks',
    ];

    private const STANDARD_HOURS_PER_DAY = 8;

    /** @var array<string, string> */
    private const HEADER_ALIASES = [
        'employee_number' => 'employee_number',
        'employee_code' => 'employee_number',
        'employee_id' => 'employee_number',
        'employee_no' => 'employee_number',
        'employee' => 'employee_number',
        'staff_id' => 'employee_number',
        'staff_number' => 'employee_number',
        'date' => 'date',
        'work_date' => 'date',
        'attendance_date' => 'date',
        'day' => 'date',
        'entry_time' => 'entry_time',
        'entrytime' => 'entry_time',
        'time_in' => 'entry_time',
        'timein' => 'entry_time',
        'clock_in' => 'entry_time',
        'clockin' => 'entry_time',
        'start_time' => 'entry_time',
        'starttime' => 'entry_time',
        'exit_time' => 'exit_time',
        'exittime' => 'exit_time',
        'time_out' => 'exit_time',
        'timeout' => 'exit_time',
        'clock_out' => 'exit_time',
        'clockout' => 'exit_time',
        'end_time' => 'exit_time',
        'endtime' => 'exit_time',
        'break_minutes' => 'break_minutes',
        'break_min' => 'break_minutes',
        'break' => 'break_minutes',
        'lunch_minutes' => 'break_minutes',
        'type' => 'type',
        'day_type' => 'type',
        'daytype' => 'type',
        'leave_type' => 'type',
        'normal_hours' => 'normal_hours',
        'regular_hours' => 'normal_hours',
        'hours' => 'normal_hours',
        'worked_hours' => 'normal_hours',
        'normal' => 'normal_hours',
        'overtime_hours' => 'overtime_hours',
        'overtime' => 'overtime_hours',
        'ot' => 'overtime_hours',
        'ot_hours' => 'overtime_hours',
        'activity' => 'activity',
        'description' => 'activity',
        'task' => 'activity',
        'remarks' => 'remarks',
        'notes' => 'remarks',
        'comment' => 'remarks',
    ];

    public function template(): Spreadsheet
    {
        $spreadsheet = new Spreadsheet;
        $sheet = $spreadsheet->getActiveSheet();
        $sheet->setTitle('Timesheets');

        foreach (self::COLUMNS as $index => $column) {
            $sheet->setCellValue([$index + 1, 1], $column);
        }

        $sheet->getStyle([1, 1, count(self::COLUMNS), 1])->getFont()->setBold(true);
        $sheet->getStyle([1, 1, count(self::COLUMNS), 1])->getFill()->setFillType(Fill::FILL_SOLID)->getStartColor()->setARGB('FFE2E8F0');

        $examples = [
            ['EMP001', '2026-12-01', '08:00', '17:00', 60, 'worked', '', '', 'General', ''],
            ['EMP001', '2026-12-02', '', '', 0, 'paid_leave', '', '', 'Annual leave', ''],
            ['EMP002', '2026-12-01', '08:00', '19:00', 60, 'worked', '', '', 'Project work', 'One hour overtime'],
        ];

        foreach ($examples as $rowIndex => $row) {
            foreach ($row as $columnIndex => $value) {
                $sheet->setCellValue([$columnIndex + 1, $rowIndex + 2], $value);
            }
        }

        foreach (range(1, count(self::COLUMNS)) as $column) {
            $sheet->getColumnDimensionByColumn($column)->setAutoSize(true);
        }

        $instructions = new Worksheet($spreadsheet, 'Instructions');
        $spreadsheet->addSheet($instructions);

        $instructions->fromArray([
            ['Timesheet import template'],
            ['Allowed type values', 'worked, paid_leave, unpaid_leave'],
            ['Worked days', 'Provide entry_time and exit_time. Break minutes are deducted. Hours above 8 are treated as overtime.'],
            ['Leave days', 'Use paid_leave or unpaid_leave and leave the time and hour columns blank.'],
            ['Hours only', 'If you do not have clock times, enter normal_hours and overtime_hours directly.'],
            ['Employee', 'Use the employee number exactly as it appears in the employee register.'],
            ['Dates', 'Use YYYY-MM-DD. Rows are grouped into Monday-Sunday weeks automatically.'],
        ], null, 'A1');

        $instructions->getStyle('A1')->getFont()->setBold(true)->setSize(14);
        $instructions->getColumnDimension('A')->setWidth(24);
        $instructions->getColumnDimension('B')->setWidth(100);

        $spreadsheet->setActiveSheetIndex(0);

        return $spreadsheet;
    }

    public function templateDownloadName(): string
    {
        return 'timesheet-import-template.xlsx';
    }

    public function writeTemplate(Spreadsheet $spreadsheet): string
    {
        $title = $this->templateDownloadName();
        $writer = new Xlsx($spreadsheet);
        ob_start();
        $writer->save('php://output');

        return (string) ob_get_clean();
    }

    /**
     * Normalise a manual API line to the database line shape.
     *
     * @param  array<string, mixed>  $line
     * @return array<string, mixed>
     */
    public function normaliseLine(array $line): array
    {
        $date = $this->parseDate($line['work_date'] ?? $line['date'] ?? null);
        $type = $this->parseType($line['type'] ?? $line['day_type'] ?? 'worked');
        $entry = $this->parseTimeMinutes($line['entry_time'] ?? $line['start_time'] ?? null);
        $exit = $this->parseTimeMinutes($line['exit_time'] ?? $line['end_time'] ?? null);
        $break = max(0, (int) ($line['break_minutes'] ?? 0));

        [$normal, $overtime] = $this->hoursFromLine($type, $entry, $exit, $break, $line);

        return [
            'work_date' => $date->toDateString(),
            'day_type' => $type,
            'start_time' => $entry === null ? null : sprintf('%02d:%02d', intdiv($entry, 60), $entry % 60),
            'end_time' => $exit === null ? null : sprintf('%02d:%02d', intdiv($exit, 60), $exit % 60),
            'break_minutes' => $break,
            'normal_hours' => round($normal, 2),
            'overtime_hours' => round($overtime, 2),
            'project_id' => $line['project_id'] ?? null,
            'department_id' => $line['department_id'] ?? null,
            'branch_id' => $line['branch_id'] ?? null,
            'cost_centre_id' => $line['cost_centre_id'] ?? null,
            'shift_id' => $line['shift_id'] ?? null,
            'activity' => $line['activity'] ?? null,
            'remarks' => $line['remarks'] ?? null,
        ];
    }

    /**
     * @return array{imported: int, rows: int, failed: int, errors: list<string>}
     */
    public function importFile(string $path, int $busId, int $userId, ?int $restrictEmployeeId = null): array
    {
        $rows = $this->readFile($path);
        $errors = [];
        $groups = [];
        $validRows = 0;

        foreach ($rows as $index => $row) {
            $rowNumber = $index + 2;

            try {
                $employeeNumber = trim((string) ($row['employee_number'] ?? ''));
                if ($employeeNumber === '') {
                    throw new RuntimeException('employee_number is required.');
                }

                $employee = Employee::query()
                    ->where('bus_id', $busId)
                    ->where('employee_number', $employeeNumber)
                    ->first();

                if (! $employee) {
                    throw new RuntimeException("Unknown employee number [{$employeeNumber}].");
                }
                if ($restrictEmployeeId !== null && $employee->id !== $restrictEmployeeId) {
                    throw new RuntimeException('You may only import your own timesheet.');
                }

                $line = $this->normaliseLine($row);
                $weekStart = Carbon::parse($line['work_date'])->startOfWeek(Carbon::MONDAY)->toDateString();
                $key = $employee->id.'|'.$weekStart;

                $groups[$key] ??= [
                    'employee' => $employee,
                    'week_start' => $weekStart,
                    'lines' => [],
                ];
                $groups[$key]['lines'][] = $line;
                $validRows++;
            } catch (\Throwable $exception) {
                $errors[] = "Row {$rowNumber}: ".$exception->getMessage();
            }
        }

        $imported = 0;

        foreach ($groups as $group) {
            try {
                DB::transaction(function () use ($group, $busId, $userId) {
                    /** @var Employee $employee */
                    $employee = $group['employee'];
                    $weekStart = $group['week_start'];

                    $timesheet = Timesheet::query()
                        ->where('bus_id', $busId)
                        ->where('employee_id', $employee->id)
                        ->where('week_start', $weekStart)
                        ->first();

                    if ($timesheet && $timesheet->status === 'approved') {
                        throw new RuntimeException('An approved timesheet already exists for this week.');
                    }

                    $timesheet ??= new Timesheet;
                    $timesheet->fill([
                        'bus_id' => $busId,
                        'employee_id' => $employee->id,
                        'week_start' => $weekStart,
                        'week_end' => Carbon::parse($weekStart)->endOfWeek(Carbon::SUNDAY)->toDateString(),
                        'status' => 'draft',
                        'remarks' => 'Imported from Excel template',
                        'created_by' => $timesheet->created_by ?? $userId,
                    ]);
                    $timesheet->save();

                    $timesheet->lines()->delete();

                    foreach ($group['lines'] as $line) {
                        $timesheet->lines()->create(array_merge($line, ['status' => 'draft']));
                    }

                    $timesheet->forceFill([
                        'total_normal_hours' => collect($group['lines'])->sum('normal_hours'),
                        'total_overtime_hours' => collect($group['lines'])->sum('overtime_hours'),
                    ])->save();
                });
                $imported++;
            } catch (\Throwable $exception) {
                $errors[] = $exception->getMessage();
            }
        }

        return [
            'imported' => $imported,
            'rows' => $validRows,
            'failed' => count($errors),
            'errors' => $errors,
        ];
    }

    /**
     * @return list<array<string, mixed>>
     */
    private function readFile(string $path): array
    {
        $spreadsheet = IOFactory::load($path);
        $sheet = $spreadsheet->getSheetByName('Timesheets') ?? $spreadsheet->getSheet(0);
        $raw = $sheet->toArray(null, true, true, false);

        if ($raw === [] || ! isset($raw[0])) {
            return [];
        }

        $headers = [];
        foreach ($raw[0] as $index => $header) {
            $canonical = $this->canonicalHeader((string) $header);
            if ($canonical) {
                $headers[$index] = $canonical;
            }
        }

        $rows = [];
        foreach (array_slice($raw, 1) as $rawRow) {
            $row = [];
            foreach ($headers as $index => $canonical) {
                $row[$canonical] = $rawRow[$index] ?? null;
            }

            if (array_filter($row, fn ($value) => $value !== null && trim((string) $value) !== '') !== []) {
                $rows[] = $row;
            }
        }

        return $rows;
    }

    private function canonicalHeader(string $header): ?string
    {
        $normalised = strtolower(trim($header));
        $normalised = preg_replace('/[^a-z0-9]+/', '_', $normalised) ?? $normalised;
        $normalised = trim($normalised, '_');

        return self::HEADER_ALIASES[$normalised] ?? null;
    }

    private function parseDate(mixed $value): Carbon
    {
        if ($value instanceof \DateTimeInterface) {
            return Carbon::instance($value)->startOfDay();
        }

        if (is_numeric($value)) {
            return Carbon::instance(Date::excelToDateTimeObject((float) $value))->startOfDay();
        }

        $string = trim((string) $value);
        if ($string === '') {
            throw new RuntimeException('date is required.');
        }

        foreach (['Y-m-d', 'd/m/Y', 'm/d/Y', 'd-m-Y', 'm-d-Y', 'Y/m/d', 'd M Y', 'M d Y'] as $format) {
            $parsed = \DateTime::createFromFormat($format, $string);
            if ($parsed instanceof \DateTime) {
                return Carbon::instance($parsed)->startOfDay();
            }
        }

        try {
            return Carbon::parse($string)->startOfDay();
        } catch (\Throwable) {
            throw new RuntimeException("Invalid date [{$string}].");
        }
    }

    private function parseType(mixed $value): string
    {
        $type = strtolower(trim((string) $value));
        $type = str_replace([' ', '-'], '_', $type);

        return match ($type) {
            '', 'worked', 'work', 'normal', 'present' => 'worked',
            'paid_leave', 'paidleave', 'paid', 'leave', 'annual_leave', 'pto', 'vacation' => 'paid_leave',
            'unpaid_leave', 'unpaidleave', 'unpaid', 'absent', 'absence' => 'unpaid_leave',
            default => throw new RuntimeException("Unknown timesheet type [{$value}]."),
        };
    }

    private function parseTimeMinutes(mixed $value): ?int
    {
        if ($value === null || $value === '') {
            return null;
        }

        if (is_numeric($value)) {
            $fraction = (float) $value;
            if ($fraction >= 1) {
                return null;
            }

            return (int) round($fraction * 24 * 60) % 1440;
        }

        $string = trim((string) $value);
        foreach (['H:i:s', 'H:i', 'g:i A', 'g:i a', 'G:i'] as $format) {
            $parsed = \DateTime::createFromFormat($format, $string);
            if ($parsed instanceof \DateTime) {
                return ((int) $parsed->format('H') * 60) + (int) $parsed->format('i');
            }
        }

        try {
            $parsed = Carbon::parse($string);

            return ($parsed->hour * 60) + $parsed->minute;
        } catch (\Throwable) {
            throw new RuntimeException("Invalid time [{$string}].");
        }
    }

    /**
     * @param  array<string, mixed>  $line
     * @return array{0: float, 1: float}
     */
    private function hoursFromLine(string $type, ?int $entry, ?int $exit, int $break, array $line): array
    {
        if ($type !== 'worked') {
            return [0.0, 0.0];
        }

        if ($entry !== null && $exit !== null) {
            $minutes = $exit - $entry;
            if ($minutes < 0) {
                $minutes += 24 * 60;
            }
            $minutes = max(0, $minutes - $break);
            $standard = self::STANDARD_HOURS_PER_DAY * 60;
            $normal = min($minutes, $standard) / 60;
            $overtime = max(0, $minutes - $standard) / 60;

            return [$normal, $overtime];
        }

        $normal = (float) ($line['normal_hours'] ?? 0);
        $overtime = (float) ($line['overtime_hours'] ?? 0);

        if ($normal < 0 || $overtime < 0) {
            throw new RuntimeException('Hours must not be negative.');
        }
        if ($normal + $overtime <= 0) {
            throw new RuntimeException('Provide entry/exit times or normal/overtime hours.');
        }
        if ($normal + $overtime > 24) {
            throw new RuntimeException('A single day cannot contain more than 24 hours.');
        }

        return [$normal, $overtime];
    }
}
