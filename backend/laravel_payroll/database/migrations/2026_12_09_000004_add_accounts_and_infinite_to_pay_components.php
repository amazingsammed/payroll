<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        foreach (['earning_types', 'deduction_types', 'contribution_types'] as $tableName) {
            Schema::table($tableName, function (Blueprint $table) {
                $table->boolean('is_infinite')->default(false)->after('effective_to');
            });
        }

        Schema::table('payroll_deductions', function (Blueprint $table) {
            $table->unsignedBigInteger('contribution_type_id')->nullable()->after('deduction_type_id')->index();
        });
    }

    public function down(): void
    {
        Schema::table('payroll_deductions', function (Blueprint $table) {
            $table->dropColumn('contribution_type_id');
        });

        foreach (['earning_types', 'deduction_types', 'contribution_types'] as $tableName) {
            Schema::table($tableName, function (Blueprint $table) {
                $table->dropColumn('is_infinite');
            });
        }
    }
};
