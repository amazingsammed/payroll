<?php

namespace App\Services\Accounting;

use App\Models\AccountingPeriod;
use App\Models\Journal;
use App\Models\JournalLine;
use App\Support\Money;
use Illuminate\Support\Facades\DB;
use RuntimeException;

class JournalService
{
    public function post(Journal $journal): Journal
    {
        if ($journal->status === 'posted') {
            throw new RuntimeException('This journal is already posted.');
        }
        if ($journal->status === 'reversed') {
            throw new RuntimeException('A reversed journal cannot be posted.');
        }

        $journal->loadMissing('lines');

        $debit = Money::zero();
        $credit = Money::zero();
        foreach ($journal->lines as $line) {
            $debit = $debit->add($line->debit);
            $credit = $credit->add($line->credit);
        }

        if (! $debit->equals($credit)) {
            throw new RuntimeException("Journal does not balance: debits {$debit} vs credits {$credit}.");
        }

        if ($journal->accounting_period_id) {
            $period = AccountingPeriod::find($journal->accounting_period_id);
            if ($period?->is_locked || $period?->status === 'closed') {
                throw new RuntimeException('The accounting period is closed and cannot receive postings.');
            }
        }

        $journal->forceFill([
            'status' => 'posted',
            'posted_by' => auth()->id(),
            'posted_at' => now(),
        ])->save();

        return $journal->fresh(['lines']);
    }

    public function approve(Journal $journal): Journal
    {
        if (! in_array($journal->status, ['draft'], true)) {
            throw new RuntimeException("Journal in status [{$journal->status}] cannot be approved.");
        }

        $journal->forceFill([
            'status' => 'approved',
            'approved_by' => auth()->id(),
            'approved_at' => now(),
        ])->save();

        return $journal;
    }

    public function reverse(Journal $journal, string $reason): Journal
    {
        if ($journal->status !== 'posted') {
            throw new RuntimeException('Only posted journals can be reversed.');
        }

        $journal->loadMissing('lines.analysisAssignments');

        return DB::transaction(function () use ($journal, $reason) {
            $reversal = Journal::query()->create([
                'organization_id' => $journal->organization_id,
                'legal_entity_id' => $journal->legal_entity_id,
                'accounting_period_id' => $journal->accounting_period_id,
                'journal_number' => 'REV-'.$journal->journal_number,
                'type' => 'reversal',
                'source_type' => $journal->source_type,
                'source_id' => $journal->source_id,
                'journal_date' => now()->toDateString(),
                'description' => 'Reversal of '.$journal->journal_number.': '.$reason,
                'reference' => $journal->reference,
                'currency' => $journal->currency,
                'total_debit' => $journal->total_credit,
                'total_credit' => $journal->total_debit,
                'status' => 'posted',
                'created_by' => auth()->id(),
                'posted_by' => auth()->id(),
                'posted_at' => now(),
                'reversal_of_id' => $journal->id,
                'metadata' => ['reason' => $reason, 'reversed_journal_id' => $journal->id],
            ]);

            foreach ($journal->lines as $line) {
                $reversalLine = JournalLine::query()->create([
                    'journal_id' => $reversal->id,
                    'line_number' => $line->line_number,
                    'account_id' => $line->account_id,
                    'debit' => $line->credit,
                    'credit' => $line->debit,
                    'description' => 'Reversal: '.$line->description,
                    'employee_id' => $line->employee_id,
                    'payroll_run_employee_id' => $line->payroll_run_employee_id,
                    'payroll_earning_id' => $line->payroll_earning_id,
                    'payroll_deduction_id' => $line->payroll_deduction_id,
                    'allocation_percentage' => $line->allocation_percentage,
                    'allocation_group' => $line->allocation_group,
                    'metadata' => array_merge($line->metadata ?? [], ['reversal' => true]),
                ]);

                foreach ($line->analysisAssignments as $assignment) {
                    $reversalLine->analysisAssignments()->create([
                        'analysis_dimension_id' => $assignment->analysis_dimension_id,
                        'analysis_dimension_value_id' => $assignment->analysis_dimension_value_id,
                    ]);
                }
            }

            $journal->forceFill([
                'status' => 'reversed',
                'reversed_by_id' => $reversal->id,
            ])->save();

            return $reversal->fresh(['lines']);
        });
    }

    /**
     * Trial balance for an organization, optionally restricted to an accounting period.
     *
     * @return array<int, array<string, mixed>>
     */
    public function trialBalance(int $organizationId, ?int $accountingPeriodId = null): array
    {
        $query = DB::table('journal_lines')
            ->join('journals', 'journals.id', '=', 'journal_lines.journal_id')
            ->join('accounts', 'accounts.id', '=', 'journal_lines.account_id')
            ->where('journals.organization_id', $organizationId)
            ->where('journals.status', 'posted');

        if ($accountingPeriodId) {
            $query->where('journals.accounting_period_id', $accountingPeriodId);
        }

        $rows = $query
            ->groupBy('accounts.id', 'accounts.code', 'accounts.name', 'accounts.type')
            ->selectRaw('accounts.id, accounts.code, accounts.name, accounts.type')
            ->selectRaw('COALESCE(SUM(journal_lines.debit),0) as debit')
            ->selectRaw('COALESCE(SUM(journal_lines.credit),0) as credit')
            ->orderBy('accounts.code')
            ->get();

        return $rows->map(function ($row) {
            $debit = Money::from($row->debit);
            $credit = Money::from($row->credit);
            $balance = $debit->subtract($credit);

            return [
                'account_id' => $row->id,
                'code' => $row->code,
                'name' => $row->name,
                'type' => $row->type,
                'debit' => $debit->toDecimal(),
                'credit' => $credit->toDecimal(),
                'balance' => $balance->toDecimal(),
                'balance_side' => $balance->isNegative() ? 'credit' : 'debit',
            ];
        })->all();
    }
}
