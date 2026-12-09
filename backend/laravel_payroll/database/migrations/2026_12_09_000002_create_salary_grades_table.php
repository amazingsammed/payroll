<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('salary_grades', function (Blueprint $table) {
            $table->id();
            $table->foreignId('organization_id')->constrained()->cascadeOnDelete();
            $table->string('code', 32);
            $table->string('name');
            $table->json('steps');
            $table->boolean('is_active')->default(true);
            $table->timestamps();
            $table->softDeletes();
            $table->unique(['organization_id', 'code']);
        });

        Schema::table('employees', function (Blueprint $table) {
            $table->unsignedBigInteger('salary_grade_id')->nullable();
            $table->unsignedSmallInteger('salary_step')->nullable();
        });

        Schema::table('employee_salary_history', function (Blueprint $table) {
            $table->unsignedBigInteger('salary_grade_id')->nullable();
            $table->unsignedSmallInteger('salary_step')->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('employee_salary_history', function (Blueprint $table) {
            $table->dropColumn(['salary_grade_id', 'salary_step']);
        });

        Schema::table('employees', function (Blueprint $table) {
            $table->dropColumn(['salary_grade_id', 'salary_step']);
        });

        Schema::dropIfExists('salary_grades');
    }
};
