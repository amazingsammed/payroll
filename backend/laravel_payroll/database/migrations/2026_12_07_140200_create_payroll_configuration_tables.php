<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('payroll_periods', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('payroll_group_id')->constrained()->cascadeOnDelete();
            $table->foreignId('accounting_period_id')->nullable()->constrained()->nullOnDelete();
            $table->unsignedBigInteger('statutory_rule_set_id')->nullable()->index();
            $table->string('code', 48);
            $table->string('name')->nullable();
            $table->date('start_date');
            $table->date('end_date');
            $table->date('payment_date');
            $table->string('status', 24)->default('open');
            $table->unsignedSmallInteger('working_days')->default(0);
            $table->json('settings')->nullable();
            $table->timestamps();
            $table->unique(['bus_id', 'payroll_group_id', 'code']);
            $table->index(['bus_id', 'start_date', 'end_date']);
        });

        Schema::create('earning_types', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('code', 32);
            $table->string('name');
            $table->text('description')->nullable();
            $table->string('calculation_method', 32)->default('fixed');
            $table->decimal('amount', 15, 2)->default(0);
            $table->decimal('percentage', 8, 4)->nullable();
            $table->unsignedBigInteger('base_earning_type_id')->nullable()->index();
            $table->text('formula')->nullable();
            $table->string('frequency', 24)->default('monthly');
            $table->boolean('is_taxable')->default(true);
            $table->boolean('is_pensionable')->default(false);
            $table->boolean('is_tier3_pensionable')->default(false);
            $table->boolean('include_in_gross')->default(true);
            $table->boolean('include_in_leave')->default(false);
            $table->boolean('include_in_overtime')->default(false);
            $table->boolean('is_basic')->default(false);
            $table->boolean('is_bonus')->default(false);
            $table->boolean('is_overtime')->default(false);
            $table->boolean('is_commission')->default(false);
            $table->boolean('is_casual')->default(false);
            $table->string('tax_treatment', 24)->default('normal');
            $table->boolean('requires_approval')->default(false);
            $table->foreignId('debit_account_id')->nullable()->index();
            $table->foreignId('credit_account_id')->nullable()->index();
            $table->unsignedBigInteger('account_id')->nullable()->index();
            $table->json('employee_categories')->nullable();
            $table->json('employment_types')->nullable();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->boolean('is_infinite')->default(false);
            $table->boolean('is_active')->default(true);
            $table->unsignedSmallInteger('sort_order')->default(0);
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('deduction_types', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('code', 32);
            $table->string('name');
            $table->text('description')->nullable();
            $table->string('calculation_method', 32)->default('fixed');
            $table->decimal('amount', 15, 2)->default(0);
            $table->decimal('percentage', 8, 4)->nullable();
            $table->text('formula')->nullable();
            $table->decimal('max_amount', 15, 2)->nullable();
            $table->decimal('min_amount', 15, 2)->nullable();
            $table->date('start_date')->nullable();
            $table->date('end_date')->nullable();
            $table->unsignedSmallInteger('priority')->default(100);
            $table->boolean('is_taxable')->default(false);
            $table->boolean('is_pensionable')->default(false);
            $table->boolean('is_statutory')->default(false);
            $table->boolean('is_recurring')->default(true);
            $table->boolean('affects_net_pay')->default(true);
            $table->foreignId('debit_account_id')->nullable()->index();
            $table->foreignId('credit_account_id')->nullable()->index();
            $table->unsignedBigInteger('account_id')->nullable()->index();
            $table->json('employee_categories')->nullable();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->boolean('is_infinite')->default(false);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('contribution_types', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('code', 32);
            $table->string('name');
            $table->text('description')->nullable();
            $table->string('calculation_method', 32)->default('fixed');
            $table->decimal('amount', 15, 2)->default(0);
            $table->decimal('percentage', 8, 4)->nullable();
            $table->string('frequency', 24)->default('monthly');
            $table->boolean('is_statutory')->default(false);
            $table->boolean('is_pensionable')->default(false);
            $table->unsignedSmallInteger('priority')->default(50);
            $table->foreignId('debit_account_id')->nullable()->index();
            $table->foreignId('credit_account_id')->nullable()->index();
            $table->unsignedBigInteger('account_id')->nullable()->index();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->boolean('is_infinite')->default(false);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('employee_earnings', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->foreignId('earning_type_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->decimal('amount', 15, 2)->nullable();
            $table->decimal('percentage', 8, 4)->nullable();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->boolean('is_active')->default(true);
            $table->string('status', 24)->default('approved');
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->index(['employee_id', 'is_active']);
        });

        Schema::create('employee_deductions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->foreignId('deduction_type_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->decimal('amount', 15, 2)->nullable();
            $table->decimal('percentage', 8, 4)->nullable();
            $table->decimal('balance', 15, 2)->nullable();
            $table->decimal('remaining_balance', 15, 2)->nullable();
            $table->date('start_date');
            $table->date('end_date')->nullable();
            $table->boolean('is_active')->default(true);
            $table->string('status', 24)->default('approved');
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->index(['employee_id', 'is_active']);
        });

        Schema::create('employee_contributions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->foreignId('contribution_type_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->decimal('amount', 15, 2)->nullable();
            $table->decimal('percentage', 8, 4)->nullable();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->boolean('is_active')->default(true);
            $table->string('status', 24)->default('approved');
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->index(['employee_id', 'is_active']);
        });

        Schema::create('payroll_inputs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('payroll_period_id')->constrained()->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->string('component_type', 16);
            $table->unsignedBigInteger('component_id');
            $table->decimal('amount', 15, 2)->default(0);
            $table->decimal('quantity', 12, 2)->nullable();
            $table->decimal('rate', 15, 4)->nullable();
            $table->string('description')->nullable();
            $table->string('source', 24)->default('manual');
            $table->string('status', 24)->default('approved');
            $table->foreignId('submitted_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->index(['payroll_period_id', 'employee_id']);
            $table->index(['component_type', 'component_id']);
        });

        Schema::create('statutory_rule_sets', function (Blueprint $table) {
            $table->id();
            $table->string('country_code', 2)->default('GH');
            $table->string('name');
            $table->string('code', 48)->unique();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->string('status', 24)->default('active');
            $table->boolean('is_default')->default(false);
            $table->text('description')->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('activated_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('activated_at')->nullable();
            $table->timestamps();
            $table->softDeletes();
            $table->index(['country_code', 'effective_from']);
        });

        Schema::create('tax_brackets', function (Blueprint $table) {
            $table->id();
            $table->foreignId('statutory_rule_set_id')->constrained()->cascadeOnDelete();
            $table->unsignedSmallInteger('sequence');
            $table->string('code', 48)->nullable();
            $table->decimal('lower_bound', 15, 2);
            $table->decimal('upper_bound', 15, 2)->nullable();
            $table->decimal('rate', 8, 4);
            $table->string('description')->nullable();
            $table->string('employee_category', 32)->default('all');
            $table->timestamps();
            $table->unique(['statutory_rule_set_id', 'sequence', 'employee_category'], 'tax_bracket_unique');
        });

        Schema::create('pension_rules', function (Blueprint $table) {
            $table->id();
            $table->foreignId('statutory_rule_set_id')->constrained()->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 48)->nullable();
            $table->string('scheme_code', 32)->default('SSNIT');
            $table->decimal('employee_rate', 8, 4);
            $table->decimal('employer_rate', 8, 4);
            $table->decimal('tier1_rate', 8, 4)->default(13.5);
            $table->decimal('tier2_rate', 8, 4)->default(5);
            $table->decimal('tier3_max_rate', 8, 4)->nullable();
            $table->decimal('insurable_earnings_min', 15, 2)->default(0);
            $table->decimal('insurable_earnings_max', 15, 2)->nullable();
            $table->decimal('employee_tier1_rate', 8, 4)->default(5.5);
            $table->decimal('employee_tier2_rate', 8, 4)->default(0);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        Schema::create('bonus_rules', function (Blueprint $table) {
            $table->id();
            $table->foreignId('statutory_rule_set_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->decimal('qualifying_percent_of_annual_basic', 8, 4)->default(15);
            $table->decimal('bonus_tax_rate', 8, 4)->default(5);
            $table->string('excess_treatment', 24)->default('marginal');
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        Schema::create('overtime_rules', function (Blueprint $table) {
            $table->id();
            $table->foreignId('statutory_rule_set_id')->constrained()->cascadeOnDelete();
            $table->string('category', 32);
            $table->string('code', 48)->nullable();
            $table->string('name');
            $table->decimal('multiplier', 8, 4)->default(1.5);
            $table->string('tax_treatment', 24)->default('special');
            $table->decimal('special_tax_rate', 8, 4)->nullable();
            $table->decimal('income_threshold', 15, 2)->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['statutory_rule_set_id', 'category']);
        });

        Schema::create('casual_worker_rules', function (Blueprint $table) {
            $table->id();
            $table->foreignId('statutory_rule_set_id')->constrained()->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 48)->nullable();
            $table->decimal('withholding_rate', 8, 4);
            $table->decimal('daily_threshold', 15, 2)->nullable();
            $table->boolean('is_final_tax')->default(true);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        Schema::create('statutory_setting_audits', function (Blueprint $table) {
            $table->id();
            $table->foreignId('statutory_rule_set_id')->constrained()->cascadeOnDelete();
            $table->foreignId('user_id')->nullable()->constrained()->nullOnDelete();
            $table->string('action', 32);
            $table->json('old_values')->nullable();
            $table->json('new_values')->nullable();
            $table->text('reason')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('statutory_setting_audits');
        Schema::dropIfExists('casual_worker_rules');
        Schema::dropIfExists('overtime_rules');
        Schema::dropIfExists('bonus_rules');
        Schema::dropIfExists('pension_rules');
        Schema::dropIfExists('tax_brackets');
        Schema::dropIfExists('statutory_rule_sets');
        Schema::dropIfExists('payroll_inputs');
        Schema::dropIfExists('employee_contributions');
        Schema::dropIfExists('contribution_types');
        Schema::dropIfExists('employee_deductions');
        Schema::dropIfExists('employee_earnings');
        Schema::dropIfExists('deduction_types');
        Schema::dropIfExists('earning_types');
        Schema::dropIfExists('payroll_periods');
    }
};
