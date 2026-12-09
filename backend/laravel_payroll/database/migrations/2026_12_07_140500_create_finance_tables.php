<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('employee_loans', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->string('loan_number', 48);
            $table->string('code', 48)->nullable();
            $table->string('type', 32)->default('staff_loan');
            $table->decimal('principal', 15, 2);
            $table->decimal('interest_rate', 8, 4)->default(0);
            $table->string('interest_method', 24)->default('reducing_balance');
            $table->unsignedSmallInteger('term_months');
            $table->decimal('installment_amount', 15, 2)->default(0);
            $table->decimal('total_repayable', 15, 2)->default(0);
            $table->decimal('balance', 15, 2)->default(0);
            $table->date('start_date');
            $table->date('first_due_date')->nullable();
            $table->text('purpose')->nullable();
            $table->string('status', 24)->default('pending');
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('approved_at')->nullable();
            $table->timestamp('disbursed_at')->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->unique(['bus_id', 'loan_number']);
            $table->index(['bus_id', 'employee_id', 'status']);
        });

        Schema::create('loan_repayments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('employee_loan_id')->constrained()->cascadeOnDelete();
            $table->foreignId('payroll_run_employee_id')->nullable()->constrained()->nullOnDelete();
            $table->unsignedSmallInteger('installment_number');
            $table->date('due_date');
            $table->decimal('amount', 15, 2);
            $table->decimal('principal_portion', 15, 2);
            $table->decimal('interest_portion', 15, 2);
            $table->decimal('balance_after', 15, 2);
            $table->string('status', 24)->default('scheduled');
            $table->timestamp('paid_at')->nullable();
            $table->timestamps();
            $table->unique(['employee_loan_id', 'installment_number']);
        });

        Schema::create('accounts', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('parent_id')->nullable()->constrained('accounts')->nullOnDelete();
            $table->string('code', 32);
            $table->string('name');
            $table->string('type', 24);
            $table->string('normal_balance', 8)->default('debit');
            $table->string('currency', 3)->default('GHS');
            $table->boolean('is_group')->default(false);
            $table->boolean('is_active')->default(true);
            $table->text('description')->nullable();
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('journals', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('legal_entity_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('accounting_period_id')->nullable()->constrained()->nullOnDelete();
            $table->string('journal_number', 64);
            $table->string('code', 64)->nullable();
            $table->string('type', 32)->default('payroll');
            $table->string('source_type')->nullable();
            $table->unsignedBigInteger('source_id')->nullable();
            $table->date('journal_date');
            $table->string('description');
            $table->string('reference')->nullable();
            $table->string('currency', 3)->default('GHS');
            $table->decimal('total_debit', 15, 2)->default(0);
            $table->decimal('total_credit', 15, 2)->default(0);
            $table->string('status', 24)->default('draft');
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('approved_at')->nullable();
            $table->foreignId('posted_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('posted_at')->nullable();
            $table->foreignId('reversal_of_id')->nullable()->constrained('journals')->nullOnDelete();
            $table->foreignId('reversed_by_id')->nullable()->constrained('journals')->nullOnDelete();
            $table->json('metadata')->nullable();
            $table->timestamps();
            $table->unique(['bus_id', 'journal_number']);
            $table->index(['bus_id', 'status']);
            $table->index(['source_type', 'source_id']);
        });

        Schema::create('journal_lines', function (Blueprint $table) {
            $table->id();
            $table->foreignId('journal_id')->constrained()->cascadeOnDelete();
            $table->unsignedInteger('line_number');
            $table->foreignId('account_id')->constrained();
            $table->decimal('debit', 15, 2)->default(0);
            $table->decimal('credit', 15, 2)->default(0);
            $table->string('description');
            $table->foreignId('employee_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('payroll_run_employee_id')->nullable()->constrained()->nullOnDelete();
            $table->unsignedBigInteger('payroll_earning_id')->nullable()->index();
            $table->unsignedBigInteger('payroll_deduction_id')->nullable()->index();
            $table->decimal('allocation_percentage', 8, 4)->default(100);
            $table->string('allocation_group', 64)->nullable();
            $table->json('metadata')->nullable();
            $table->timestamps();
            $table->index(['account_id', 'created_at']);
        });

        Schema::create('analysis_dimensions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->unsignedTinyInteger('slot_number');
            $table->string('code', 32);
            $table->string('name');
            $table->string('dimension_type', 32)->default('custom');
            $table->boolean('is_active')->default(true);
            $table->boolean('is_required')->default(false);
            $table->unsignedSmallInteger('sort_order')->default(0);
            $table->timestamps();
            $table->unique(['bus_id', 'slot_number']);
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('analysis_dimension_values', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('analysis_dimension_id')->constrained()->cascadeOnDelete();
            $table->foreignId('parent_id')->nullable()->constrained('analysis_dimension_values')->nullOnDelete();
            $table->string('code', 64);
            $table->string('name');
            $table->boolean('is_active')->default(true);
            $table->json('metadata')->nullable();
            $table->timestamps();
            $table->unique(['analysis_dimension_id', 'code'], 'analysis_value_unique');
        });

        Schema::create('analysis_assignments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('journal_line_id')->constrained()->cascadeOnDelete();
            $table->foreignId('analysis_dimension_id')->constrained()->cascadeOnDelete();
            $table->foreignId('analysis_dimension_value_id')->constrained()->cascadeOnDelete();
            $table->timestamps();
            $table->unique(['journal_line_id', 'analysis_dimension_id'], 'analysis_assignment_unique');
            $table->index(['analysis_dimension_id', 'analysis_dimension_value_id'], 'analysis_assignment_lookup');
        });

        Schema::create('payroll_account_mappings', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->foreignId('payroll_group_id')->nullable()->constrained()->nullOnDelete();
            $table->string('employee_category', 32)->nullable();
            $table->string('component_type', 24);
            $table->unsignedBigInteger('component_id')->nullable();
            $table->foreignId('debit_account_id')->nullable()->constrained('accounts')->nullOnDelete();
            $table->foreignId('credit_account_id')->nullable()->constrained('accounts')->nullOnDelete();
            $table->unsignedSmallInteger('priority')->default(100);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->index(['bus_id', 'component_type', 'component_id'], 'payroll_mapping_lookup');
        });

        Schema::create('payroll_component_analysis_rules', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->string('component_type', 24);
            $table->unsignedBigInteger('component_id')->nullable();
            $table->foreignId('analysis_dimension_id')->constrained()->cascadeOnDelete();
            $table->foreignId('analysis_dimension_value_id')->constrained()->cascadeOnDelete();
            $table->decimal('percentage', 8, 4)->default(100);
            $table->unsignedSmallInteger('priority')->default(100);
            $table->timestamps();
            $table->index(['bus_id', 'component_type', 'component_id'], 'component_analysis_lookup');
        });

        Schema::create('employee_analysis_allocations', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->foreignId('analysis_dimension_id')->constrained()->cascadeOnDelete();
            $table->foreignId('analysis_dimension_value_id')->constrained()->cascadeOnDelete();
            $table->decimal('percentage', 8, 4);
            $table->unsignedSmallInteger('priority')->default(100);
            $table->timestamps();
            $table->index(['employee_id', 'analysis_dimension_id'], 'employee_analysis_lookup');
        });

        Schema::create('payroll_budgets', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->unsignedSmallInteger('year');
            $table->string('name');
            $table->string('code', 48)->nullable();
            $table->string('status', 24)->default('draft');
            $table->decimal('total_amount', 15, 2)->default(0);
            $table->json('scenario')->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('approved_at')->nullable();
            $table->timestamps();
            $table->unique(['bus_id', 'year', 'name']);
        });

        Schema::create('payroll_budget_lines', function (Blueprint $table) {
            $table->id();
            $table->foreignId('payroll_budget_id')->constrained()->cascadeOnDelete();
            $table->foreignId('department_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('branch_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('cost_centre_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('project_id')->nullable()->constrained()->nullOnDelete();
            $table->unsignedBigInteger('earning_type_id')->nullable()->index();
            $table->unsignedTinyInteger('month');
            $table->unsignedInteger('headcount')->nullable();
            $table->decimal('amount', 15, 2);
            $table->timestamps();
            $table->index(['payroll_budget_id', 'month']);
        });

        Schema::create('import_batches', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('type', 48);
            $table->string('code', 48)->nullable();
            $table->string('original_filename');
            $table->string('stored_path');
            $table->string('status', 24)->default('uploaded');
            $table->json('mapping')->nullable();
            $table->json('options')->nullable();
            $table->unsignedInteger('rows_total')->default(0);
            $table->unsignedInteger('rows_valid')->default(0);
            $table->unsignedInteger('rows_failed')->default(0);
            $table->unsignedInteger('rows_imported')->default(0);
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('completed_at')->nullable();
            $table->timestamps();
            $table->index(['bus_id', 'type', 'status']);
        });

        Schema::create('import_errors', function (Blueprint $table) {
            $table->id();
            $table->foreignId('import_batch_id')->constrained()->cascadeOnDelete();
            $table->unsignedInteger('row_number');
            $table->string('column_name')->nullable();
            $table->text('message');
            $table->json('row_data')->nullable();
            $table->timestamps();
            $table->index(['import_batch_id', 'row_number']);
        });

        Schema::create('import_mappings', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 48)->nullable();
            $table->string('type', 48);
            $table->json('mapping');
            $table->boolean('is_default')->default(false);
            $table->timestamps();
            $table->unique(['bus_id', 'type', 'name']);
        });

        Schema::create('export_jobs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('type', 48);
            $table->string('code', 48)->nullable();
            $table->string('format', 16)->default('csv');
            $table->json('filters')->nullable();
            $table->string('status', 24)->default('queued');
            $table->string('file_path')->nullable();
            $table->unsignedBigInteger('row_count')->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('completed_at')->nullable();
            $table->timestamps();
            $table->index(['bus_id', 'type', 'status']);
        });

        Schema::create('export_templates', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 48)->nullable();
            $table->string('type', 48);
            $table->json('columns');
            $table->json('filters')->nullable();
            $table->string('schedule', 32)->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['bus_id', 'type', 'name']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('export_templates');
        Schema::dropIfExists('export_jobs');
        Schema::dropIfExists('import_mappings');
        Schema::dropIfExists('import_errors');
        Schema::dropIfExists('import_batches');
        Schema::dropIfExists('payroll_budget_lines');
        Schema::dropIfExists('payroll_budgets');
        Schema::dropIfExists('employee_analysis_allocations');
        Schema::dropIfExists('payroll_component_analysis_rules');
        Schema::dropIfExists('payroll_account_mappings');
        Schema::dropIfExists('analysis_assignments');
        Schema::dropIfExists('analysis_dimension_values');
        Schema::dropIfExists('analysis_dimensions');
        Schema::dropIfExists('journal_lines');
        Schema::dropIfExists('journals');
        Schema::dropIfExists('accounts');
        Schema::dropIfExists('loan_repayments');
        Schema::dropIfExists('employee_loans');
    }
};
