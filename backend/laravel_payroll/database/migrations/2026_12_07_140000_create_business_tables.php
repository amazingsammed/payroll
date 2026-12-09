<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('businesses', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('code', 32)->unique();
            $table->string('slug', 64)->unique();
            $table->string('country_code', 2)->default('GH');
            $table->string('base_currency', 3)->default('GHS');
            $table->string('timezone', 64)->default('Africa/Accra');
            $table->string('logo_path')->nullable();
            $table->string('status', 24)->default('active');
            $table->json('settings')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });

        Schema::create('currencies', function (Blueprint $table) {
            $table->id();
            $table->string('code', 3)->unique();
            $table->string('name');
            $table->string('symbol', 8)->nullable();
            $table->unsignedTinyInteger('decimal_places')->default(2);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        Schema::create('legal_entities', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 32);
            $table->string('tin', 32)->nullable();
            $table->string('ssnit_employer_number', 32)->nullable();
            $table->text('address')->nullable();
            $table->string('city')->nullable();
            $table->string('phone')->nullable();
            $table->string('email')->nullable();
            $table->string('currency', 3)->default('GHS');
            $table->unsignedTinyInteger('fiscal_year_start_month')->default(1);
            $table->string('status', 24)->default('active');
            $table->timestamps();
            $table->softDeletes();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('branches', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('legal_entity_id')->nullable()->constrained()->nullOnDelete();
            $table->string('name');
            $table->string('code', 32);
            $table->string('city')->nullable();
            $table->string('region')->nullable();
            $table->text('address')->nullable();
            $table->string('phone')->nullable();
            $table->boolean('is_head_office')->default(false);
            $table->string('status', 24)->default('active');
            $table->timestamps();
            $table->softDeletes();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('locations', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('branch_id')->nullable()->constrained()->nullOnDelete();
            $table->string('name');
            $table->string('code', 32);
            $table->text('address')->nullable();
            $table->string('country_code', 2)->default('GH');
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('business_units', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 32);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('analysis_codes', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('code', 48);
            $table->string('name');
            $table->text('description')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('analysis_code_dimensions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('analysis_code_id')->constrained()->cascadeOnDelete();
            $table->string('code', 64);
            $table->string('name');
            $table->unsignedSmallInteger('sort_order')->default(0);
            $table->boolean('is_active')->default(true);
            $table->json('metadata')->nullable();
            $table->timestamps();
            $table->unique(['analysis_code_id', 'code'], 'analysis_code_dimension_unique');
            $table->index(['bus_id', 'analysis_code_id']);
        });

        Schema::create('departments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('branch_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('parent_id')->nullable()->constrained('departments')->nullOnDelete();
            $table->unsignedBigInteger('manager_employee_id')->nullable()->index();
            $table->string('name');
            $table->string('code', 32);
            $table->string('status', 24)->default('active');
            $table->timestamps();
            $table->softDeletes();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('cost_centres', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('branch_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('department_id')->nullable()->constrained()->nullOnDelete();
            $table->string('name');
            $table->string('code', 32);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('projects', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('branch_id')->nullable()->constrained()->nullOnDelete();
            $table->string('name');
            $table->string('code', 32);
            $table->date('start_date')->nullable();
            $table->date('end_date')->nullable();
            $table->string('status', 24)->default('active');
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('accounting_periods', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('legal_entity_id')->nullable()->constrained()->nullOnDelete();
            $table->string('name');
            $table->string('code', 16);
            $table->date('start_date');
            $table->date('end_date');
            $table->string('status', 24)->default('open');
            $table->boolean('is_locked')->default(false);
            $table->timestamps();
            $table->unique(['bus_id', 'code']);
            $table->index(['bus_id', 'start_date', 'end_date']);
        });

        Schema::create('payroll_groups', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('legal_entity_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('branch_id')->nullable()->constrained()->nullOnDelete();
            $table->string('name');
            $table->string('code', 32);
            $table->string('frequency', 16)->default('monthly');
            $table->string('currency', 3)->default('GHS');
            $table->unsignedTinyInteger('payment_day')->default(28);
            $table->string('employee_selection_rule', 24)->default('all');
            $table->json('selection_filters')->nullable();
            $table->string('status', 24)->default('active');
            $table->timestamps();
            $table->softDeletes();
            $table->unique(['bus_id', 'code']);
        });

        Schema::create('business_user', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('user_id')->constrained()->cascadeOnDelete();
            $table->boolean('is_default')->default(false);
            $table->string('status', 24)->default('active');
            $table->timestamps();
            $table->unique(['bus_id', 'user_id']);
        });

        Schema::create('roles', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->nullable()->constrained('businesses')->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 64)->nullable();
            $table->string('slug', 64);
            $table->text('description')->nullable();
            $table->boolean('is_system')->default(false);
            $table->timestamps();
            $table->unique(['bus_id', 'slug']);
        });

        Schema::create('permissions', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('code', 96)->nullable();
            $table->string('slug', 96)->unique();
            $table->string('module', 48)->index();
            $table->text('description')->nullable();
            $table->timestamps();
        });

        Schema::create('permission_role', function (Blueprint $table) {
            $table->foreignId('role_id')->constrained()->cascadeOnDelete();
            $table->foreignId('permission_id')->constrained()->cascadeOnDelete();
            $table->primary(['role_id', 'permission_id']);
        });

        Schema::create('role_user', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('user_id')->constrained()->cascadeOnDelete();
            $table->foreignId('role_id')->constrained()->cascadeOnDelete();
            $table->timestamps();
            $table->unique(['bus_id', 'user_id', 'role_id']);
        });

        Schema::create('login_histories', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->nullable()->constrained()->nullOnDelete();
            $table->string('email')->nullable();
            $table->string('ip_address', 45)->nullable();
            $table->string('user_agent')->nullable();
            $table->boolean('successful')->default(false);
            $table->timestamp('logged_in_at')->nullable();
            $table->timestamps();
            $table->index(['user_id', 'created_at']);
        });

        Schema::create('approval_workflows', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->string('name');
            $table->string('code', 48)->nullable();
            $table->string('type', 48);
            $table->json('levels');
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        Schema::create('approval_requests', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->constrained('businesses')->cascadeOnDelete();
            $table->foreignId('approval_workflow_id')->nullable()->constrained()->nullOnDelete();
            $table->string('approvable_type');
            $table->unsignedBigInteger('approvable_id');
            $table->string('status', 24)->default('pending');
            $table->unsignedTinyInteger('current_level')->default(1);
            $table->foreignId('requested_by')->nullable()->constrained('users')->nullOnDelete();
            $table->json('metadata')->nullable();
            $table->timestamps();
            $table->index(['approvable_type', 'approvable_id']);
        });

        Schema::create('approval_actions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('approval_request_id')->constrained()->cascadeOnDelete();
            $table->unsignedTinyInteger('level');
            $table->foreignId('actor_id')->nullable()->constrained('users')->nullOnDelete();
            $table->string('action', 24);
            $table->text('comments')->nullable();
            $table->timestamp('acted_at')->nullable();
            $table->timestamps();
        });

        Schema::create('audit_logs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('bus_id')->nullable()->constrained('businesses')->nullOnDelete();
            $table->foreignId('user_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('employee_id')->nullable()->index();
            $table->string('module', 48)->index();
            $table->string('action', 48);
            $table->string('auditable_type')->nullable();
            $table->unsignedBigInteger('auditable_id')->nullable();
            $table->json('old_values')->nullable();
            $table->json('new_values')->nullable();
            $table->string('ip_address', 45)->nullable();
            $table->string('user_agent')->nullable();
            $table->string('source', 32)->default('web');
            $table->timestamps();
            $table->index(['bus_id', 'module', 'created_at']);
            $table->index(['auditable_type', 'auditable_id']);
        });

        Schema::table('users', function (Blueprint $table) {
            $table->unsignedBigInteger('bus_id')->nullable()->index();
            $table->string('phone', 32)->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamp('last_login_at')->nullable();
            $table->string('locale', 8)->default('en');
        });
    }

    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn(['bus_id', 'phone', 'is_active', 'last_login_at', 'locale']);
        });
        Schema::dropIfExists('audit_logs');
        Schema::dropIfExists('approval_actions');
        Schema::dropIfExists('approval_requests');
        Schema::dropIfExists('approval_workflows');
        Schema::dropIfExists('login_histories');
        Schema::dropIfExists('role_user');
        Schema::dropIfExists('permission_role');
        Schema::dropIfExists('permissions');
        Schema::dropIfExists('roles');
        Schema::dropIfExists('business_user');
        Schema::dropIfExists('payroll_groups');
        Schema::dropIfExists('accounting_periods');
        Schema::dropIfExists('projects');
        Schema::dropIfExists('cost_centres');
        Schema::dropIfExists('departments');
        Schema::dropIfExists('analysis_code_dimensions');
        Schema::dropIfExists('analysis_codes');
        Schema::dropIfExists('business_units');
        Schema::dropIfExists('locations');
        Schema::dropIfExists('branches');
        Schema::dropIfExists('legal_entities');
        Schema::dropIfExists('currencies');
        Schema::dropIfExists('businesses');
    }
};
