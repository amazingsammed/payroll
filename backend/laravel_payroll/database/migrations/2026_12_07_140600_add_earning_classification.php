<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('earning_types', function (Blueprint $table) {
            $table->boolean('is_bonus')->default(false)->after('is_basic');
            $table->boolean('is_overtime')->default(false)->after('is_bonus');
            $table->boolean('is_commission')->default(false)->after('is_overtime');
            $table->boolean('is_casual')->default(false)->after('is_commission');
            $table->string('tax_treatment', 24)->default('normal')->after('is_casual');
        });

        Schema::table('payroll_run_employees', function (Blueprint $table) {
            $table->decimal('qualifying_bonus', 15, 2)->default(0)->after('ytd_bonus');
            $table->decimal('unapplied_deductions', 15, 2)->default(0)->after('net_pay');
            $table->text('calculation_hash', 64)->nullable()->after('warnings');
        });
    }

    public function down(): void
    {
        Schema::table('payroll_run_employees', function (Blueprint $table) {
            $table->dropColumn(['qualifying_bonus', 'unapplied_deductions', 'calculation_hash']);
        });
        Schema::table('earning_types', function (Blueprint $table) {
            $table->dropColumn(['is_bonus', 'is_overtime', 'is_commission', 'is_casual', 'tax_treatment']);
        });
    }
};
