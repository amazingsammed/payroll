<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasColumn('employees', 'number_of_children')) {
            Schema::table('employees', function (Blueprint $table) {
                $table->unsignedSmallInteger('number_of_children')->nullable()->after('marital_status');
            });
        }

        if (! Schema::hasColumn('employees', 'section')) {
            Schema::table('employees', function (Blueprint $table) {
                $table->string('section', 64)->nullable()->after('number_of_children');
            });
        }

        if (! Schema::hasColumn('employees', 'rank_class')) {
            Schema::table('employees', function (Blueprint $table) {
                $table->string('rank_class', 64)->nullable()->after('section');
            });
        }
    }

    public function down(): void
    {
        // These columns are part of the base hr tables migration on fresh installs.
    }
};
