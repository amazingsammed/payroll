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
                $table->unsignedBigInteger('account_id')->nullable()->after('credit_account_id')->index();
            });
        }
    }

    public function down(): void
    {
        foreach (['earning_types', 'deduction_types', 'contribution_types'] as $tableName) {
            Schema::table($tableName, function (Blueprint $table) {
                $table->dropColumn('account_id');
            });
        }
    }
};
