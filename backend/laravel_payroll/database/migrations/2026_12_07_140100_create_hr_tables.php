<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('positions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('department_id')->nullable()->constrained()->nullOnDelete();
            $table->string('title');
            $table->string('code', 32);
            $table->text('description')->nullable();
            $table->unsignedInteger('approved_headcount')->nullable();
            $table->string('status', 24)->default('active');
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('job_grades', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('code', 32);
            $table->string('name');
            $table->text('description')->nullable();
            $table->decimal('min_salary', 15, 2)->default(0);
            $table->decimal('max_salary', 15, 2)->default(0);
            $table->decimal('midpoint_salary', 15, 2)->default(0);
            $table->string('currency', 3)->default('GHS');
            $table->string('salary_frequency', 16)->default('monthly');
            $table->unsignedSmallInteger('level')->nullable();
            $table->json('employee_categories')->nullable();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->string('status', 24)->default('active');
            $table->timestamps();
            $table->softDeletes();
            $table->unique(['bus_id', 'code']);
            $table->index(['bus_id', 'effective_from']);
        });

        Schema::create('salary_steps', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('job_grade_id')->constrained()->cascadeOnDelete();
            $table->string('code', 32)->nullable();
            $table->unsignedSmallInteger('step_number');
            $table->string('name')->nullable();
            $table->decimal('basic_salary', 15, 2);
            $table->string('currency', 3)->default('GHS');
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['job_grade_id', 'step_number', 'effective_from'], 'salary_step_unique');
            $table->index(['bus_id', 'job_grade_id']);
        });

        Schema::create('salary_grades', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('code', 32);
            $table->string('name');
            $table->json('steps');
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->softDeletes();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('employees', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('legal_entity_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('user_id')->nullable()->constrained()->nullOnDelete();
            $table->string('employee_number', 32);
            $table->string('code', 48)->nullable();
            $table->string('first_name');
            $table->string('middle_name')->nullable();
            $table->string('last_name');
            $table->date('date_of_birth')->nullable();
            $table->string('gender', 16)->nullable();
            $table->string('nationality', 64)->nullable();
            $table->string('ghana_card_number', 32)->nullable();
            $table->string('photo_path')->nullable();
            $table->string('marital_status', 24)->nullable();
            $table->unsignedSmallInteger('number_of_children')->nullable();
            $table->string('section', 64)->nullable();
            $table->string('rank_class', 64)->nullable();
            $table->text('residential_address')->nullable();
            $table->string('phone', 32)->nullable();
            $table->string('email')->nullable();
            $table->json('emergency_contact')->nullable();
            $table->json('next_of_kin')->nullable();

            $table->date('employment_date');
            $table->date('confirmation_date')->nullable();
            $table->string('employment_status', 24)->default('active');
            $table->string('employment_type', 24)->default('permanent');
            $table->string('contract_type', 24)->default('indefinite');
            $table->date('probation_end_date')->nullable();
            $table->date('contract_expiry_date')->nullable();
            $table->string('job_title')->nullable();
            $table->foreignId('position_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('job_grade_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('salary_step_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('salary_grade_id')->nullable()->constrained('salary_grades')->nullOnDelete();
            $table->unsignedSmallInteger('salary_step')->nullable();
            $table->foreignId('department_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('branch_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('location_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('supervisor_id')->nullable()->constrained('employees')->nullOnDelete();
            $table->foreignId('cost_centre_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('business_unit_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('payroll_group_id')->nullable()->constrained()->nullOnDelete();
            $table->string('employee_category', 32)->default('general');

            $table->string('tin', 32)->nullable();
            $table->string('ssnit_number', 32)->nullable();
            $table->string('tax_residency', 24)->default('resident');
            $table->boolean('secondary_employment')->default(false);
            $table->json('tax_relief_details')->nullable();
            $table->string('pension_scheme', 64)->nullable();
            $table->string('pension_provider', 128)->nullable();
            $table->string('tier3_provider', 128)->nullable();
            $table->decimal('tier3_monthly', 15, 2)->default(0);

            $table->string('bank_name')->nullable();
            $table->string('bank_branch')->nullable();
            $table->string('bank_account_name')->nullable();
            $table->string('bank_account_number')->nullable();
            $table->string('payment_method', 24)->default('bank');
            $table->string('mobile_money_number')->nullable();
            $table->string('mobile_money_provider', 32)->nullable();

            $table->date('exit_date')->nullable();
            $table->string('exit_reason')->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->softDeletes();
            $table->unique(['bus_id', 'employee_number']);
            $table->index(['bus_id', 'employment_status']);
            $table->index(['bus_id', 'department_id']);
            $table->index(['bus_id', 'payroll_group_id']);
            $table->index(['bus_id', 'ssnit_number']);
        });

        Schema::table('departments', function (Blueprint $table) {
            $table->foreign('manager_employee_id')->references('id')->on('employees')->nullOnDelete();
        });

        Schema::create('employee_salary_history', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->foreignId('job_grade_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('salary_step_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('salary_grade_id')->nullable()->constrained('salary_grades')->nullOnDelete();
            $table->unsignedSmallInteger('salary_step')->nullable();
            $table->decimal('basic_salary', 15, 2);
            $table->string('currency', 3)->default('GHS');
            $table->decimal('previous_salary', 15, 2)->nullable();
            $table->foreignId('previous_job_grade_id')->nullable()->constrained('job_grades')->nullOnDelete();
            $table->foreignId('previous_salary_step_id')->nullable()->constrained('salary_steps')->nullOnDelete();
            $table->decimal('adjustment_percentage', 8, 4)->nullable();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->string('reason', 64)->nullable();
            $table->text('notes')->nullable();
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->index(['employee_id', 'effective_from']);
        });

        Schema::create('employment_contracts', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->string('contract_number', 48);
            $table->string('code', 48)->nullable();
            $table->string('type', 24)->default('indefinite');
            $table->date('start_date');
            $table->date('end_date')->nullable();
            $table->date('probation_end_date')->nullable();
            $table->string('status', 24)->default('active');
            $table->text('terms')->nullable();
            $table->string('document_path')->nullable();
            $table->decimal('contracted_salary', 15, 2)->nullable();
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->index(['employee_id', 'status']);
        });

        Schema::create('employee_employment_history', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->string('event_type', 32);
            $table->date('effective_date');
            $table->json('from_values')->nullable();
            $table->json('to_values')->nullable();
            $table->text('reason')->nullable();
            $table->foreignId('approved_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
            $table->index(['employee_id', 'effective_date']);
        });

        Schema::create('employee_documents', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->string('document_type', 48);
            $table->string('name');
            $table->string('file_path');
            $table->string('mime_type', 96)->nullable();
            $table->unsignedBigInteger('size_bytes')->nullable();
            $table->date('expires_at')->nullable();
            $table->foreignId('uploaded_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('tax_reliefs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('code', 32);
            $table->string('name');
            $table->decimal('monthly_amount', 15, 2)->default(0);
            $table->string('calculation_method', 24)->default('fixed');
            $table->decimal('percentage', 8, 4)->nullable();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('employee_tax_reliefs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('employee_id')->constrained()->cascadeOnDelete();
            $table->foreignId('tax_relief_id')->constrained()->cascadeOnDelete();
            $table->string('code', 48)->nullable();
            $table->decimal('amount', 15, 2)->nullable();
            $table->date('effective_from');
            $table->date('effective_to')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('employee_tax_reliefs');
        Schema::dropIfExists('tax_reliefs');
        Schema::dropIfExists('employee_documents');
        Schema::dropIfExists('employee_employment_history');
        Schema::dropIfExists('employment_contracts');
        Schema::dropIfExists('employee_salary_history');
        Schema::table('departments', function (Blueprint $table) {
            $table->dropForeign(['manager_employee_id']);
        });
        Schema::dropIfExists('employees');
        Schema::dropIfExists('salary_grades');
        Schema::dropIfExists('salary_steps');
        Schema::dropIfExists('job_grades');
        Schema::dropIfExists('positions');
    }
};
