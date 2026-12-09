<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('payroll_runs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('payroll_group_id')->constrained()->cascadeOnDelete();
            $table->foreignId('payroll_period_id')->constrained()->cascadeOnDelete();
            $table->unsignedBigInteger('statutory_rule_set_id')->nullable()->index();
            $table->string('run_number', 48);
            $table->string('code', 48)->nullable();
            $table->string('type', 32)->default('regular');
            $table->string('status', 32)->default('draft');
            $table->unsignedInteger('employee_count')->default(0);
            $table->decimal('total_gross', 15, 2)->default(0);
            $table->decimal('total_earnings', 15, 2)->default(0);
            $table->decimal('total_deductions', 15, 2)->default(0);
            $table->decimal('total_paye', 15, 2)->default(0);
            $table->decimal('total_employee_pension', 15, 2)->default(0);
            $table->decimal('total_employer_pension', 15, 2)->default(0);
            $table->decimal('total_net_pay', 15, 2)->default(0);
            $table->decimal('total_employer_cost', 15, 2)->default(0);
            $table->unsignedInteger('exception_count')->default(0);
            $table->json('exceptions')->nullable();
            $table->text('notes')->nullable();
            $table->foreignId('calculated_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('calculated_at')->nullable();
            $table->foreignId('reviewed_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('reviewed_at')->nullable();
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('approved_at')->nullable();
            $table->foreignId('posted_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('posted_at')->nullable();
            $table->timestamp('locked_at')->nullable();
            $table->foreignId('reversal_of_id')->nullable()->constrained('payroll_runs')->nullOnDelete();
            $table->foreignId('reversed_by_id')->nullable()->constrained('payroll_runs')->nullOnDelete();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->unique(['bus_id', 'payroll_group_id', 'payroll_period_id', 'run_number'], 'payroll_run_unique');
            $table->index(['bus_id', 'status']);
        });

        Schema::create('payroll_run_employees', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('payroll_run_id')->constrained()->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->decimal('basic_salary', 15, 2)->default(0);
            $table->decimal('prorated_basic', 15, 2)->default(0);
            $table->decimal('payable_days', 10, 2)->default(0);
            $table->decimal('period_days', 10, 2)->default(0);
            $table->decimal('unpaid_leave_days', 10, 2)->default(0);
            $table->decimal('gross_earnings', 15, 2)->default(0);
            $table->decimal('taxable_earnings', 15, 2)->default(0);
            $table->decimal('pensionable_earnings', 15, 2)->default(0);
            $table->decimal('employee_pension', 15, 2)->default(0);
            $table->decimal('employer_pension', 15, 2)->default(0);
            $table->decimal('tier1_employee', 15, 2)->default(0);
            $table->decimal('tier2_employee', 15, 2)->default(0);
            $table->decimal('tier3_employee', 15, 2)->default(0);
            $table->decimal('tier1_employer', 15, 2)->default(0);
            $table->decimal('tier2_employer', 15, 2)->default(0);
            $table->decimal('paye', 15, 2)->default(0);
            $table->decimal('bonus_tax', 15, 2)->default(0);
            $table->decimal('overtime_tax', 15, 2)->default(0);
            $table->decimal('bonus_earnings', 15, 2)->default(0);
            $table->decimal('total_deductions', 15, 2)->default(0);
            $table->decimal('net_pay', 15, 2)->default(0);
            $table->decimal('unapplied_deductions', 15, 2)->default(0);
            $table->decimal('employer_cost', 15, 2)->default(0);
            $table->decimal('ytd_gross', 15, 2)->default(0);
            $table->decimal('ytd_taxable', 15, 2)->default(0);
            $table->decimal('ytd_paye', 15, 2)->default(0);
            $table->decimal('ytd_pension', 15, 2)->default(0);
            $table->decimal('ytd_bonus', 15, 2)->default(0);
            $table->decimal('qualifying_bonus', 15, 2)->default(0);
            $table->string('status', 24)->default('calculated');
            $table->json('breakdown')->nullable();
            $table->json('warnings')->nullable();
            $table->string('calculation_hash', 64)->nullable();
            $table->timestamps();
            $table->unique(['payroll_run_id', 'employee_id']);
            $table->index(['bus_id', 'employee_id']);
        });

        Schema::create('payroll_earnings', function (Blueprint $table) {
            $table->id();
            $table->foreignId('payroll_run_employee_id')->constrained()->cascadeOnDelete();
            $table->unsignedBigInteger('earning_type_id')->nullable()->index();
            $table->string('code', 32);
            $table->string('name');
            $table->decimal('amount', 15, 2);
            $table->decimal('quantity', 12, 2)->nullable();
            $table->decimal('rate', 15, 4)->nullable();
            $table->decimal('percentage', 8, 4)->nullable();
            $table->boolean('is_taxable')->default(true);
            $table->boolean('is_pensionable')->default(false);
            $table->string('source', 24)->default('setup');
            $table->timestamps();
            $table->index('payroll_run_employee_id');
        });

        Schema::create('payroll_deductions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('payroll_run_employee_id')->constrained()->cascadeOnDelete();
            $table->unsignedBigInteger('deduction_type_id')->nullable()->index();
            $table->unsignedBigInteger('contribution_type_id')->nullable()->index();
            $table->unsignedBigInteger('loan_id')->nullable()->index();
            $table->string('code', 32);
            $table->string('name');
            $table->decimal('amount', 15, 2);
            $table->boolean('is_statutory')->default(false);
            $table->boolean('is_loan_repayment')->default(false);
            $table->unsignedSmallInteger('priority')->default(100);
            $table->string('source', 24)->default('setup');
            $table->timestamps();
            $table->index('payroll_run_employee_id');
        });

        Schema::create('payroll_tax_details', function (Blueprint $table) {
            $table->id();
            $table->foreignId('payroll_run_employee_id')->constrained()->cascadeOnDelete();
            $table->unsignedSmallInteger('sequence');
            $table->decimal('bracket_from', 15, 2);
            $table->decimal('bracket_to', 15, 2)->nullable();
            $table->decimal('rate', 8, 4);
            $table->decimal('taxable_amount', 15, 2);
            $table->decimal('tax_amount', 15, 2);
            $table->timestamps();
        });

        Schema::create('payroll_pension_details', function (Blueprint $table) {
            $table->id();
            $table->foreignId('payroll_run_employee_id')->constrained()->cascadeOnDelete();
            $table->string('scheme', 48);
            $table->string('tier', 16);
            $table->decimal('base_amount', 15, 2);
            $table->decimal('employee_amount', 15, 2)->default(0);
            $table->decimal('employer_amount', 15, 2)->default(0);
            $table->string('provider')->nullable();
            $table->timestamps();
        });

        Schema::create('payslips', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('payroll_run_employee_id')->constrained()->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->string('payslip_number', 64);
            $table->string('code', 64)->nullable();
            $table->string('period_code', 48);
            $table->decimal('gross_pay', 15, 2);
            $table->decimal('total_deductions', 15, 2);
            $table->decimal('net_pay', 15, 2);
            $table->string('pdf_path')->nullable();
            $table->timestamp('published_at')->nullable();
            $table->json('snapshot');
            $table->timestamps();
            $table->unique(['payroll_run_employee_id']);
            $table->index(['bus_id', 'employee_id']);
        });

        Schema::create('payroll_adjustments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->foreignId('payroll_period_id')->constrained()->cascadeOnDelete();
            $table->foreignId('payroll_run_id')->nullable()->constrained()->nullOnDelete();
            $table->string('code', 48)->nullable();
            $table->string('type', 24);
            $table->decimal('amount', 15, 2);
            $table->string('reason');
            $table->string('status', 24)->default('pending');
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('applied_at')->nullable();
            $table->timestamps();
        });

        Schema::create('payment_batches', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('payroll_run_id')->constrained()->cascadeOnDelete();
            $table->string('reference', 64);
            $table->string('code', 64)->nullable();
            $table->string('method', 24)->default('bank_transfer');
            $table->string('status', 24)->default('draft');
            $table->decimal('total_amount', 15, 2)->default(0);
            $table->unsignedInteger('item_count')->default(0);
            $table->string('file_path')->nullable();
            $table->string('bank_format', 32)->default('ghipss_csv');
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('exported_at')->nullable();
            $table->timestamp('confirmed_at')->nullable();
            $table->timestamps();
            $table->unique(['bus_id', 'reference']);
        });

        Schema::create('payment_batch_items', function (Blueprint $table) {
            $table->id();
            $table->foreignId('payment_batch_id')->constrained()->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->decimal('amount', 15, 2);
            $table->string('bank_name')->nullable();
            $table->string('bank_account_name')->nullable();
            $table->string('bank_account_number')->nullable();
            $table->string('status', 24)->default('pending');
            $table->string('failure_reason')->nullable();
            $table->timestamp('paid_at')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('payment_batch_items');
        Schema::dropIfExists('payment_batches');
        Schema::dropIfExists('payroll_adjustments');
        Schema::dropIfExists('payslips');
        Schema::dropIfExists('payroll_pension_details');
        Schema::dropIfExists('payroll_tax_details');
        Schema::dropIfExists('payroll_deductions');
        Schema::dropIfExists('payroll_earnings');
        Schema::dropIfExists('payroll_run_employees');
        Schema::dropIfExists('payroll_runs');
    }
};
