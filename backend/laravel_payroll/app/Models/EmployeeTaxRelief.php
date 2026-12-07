<?php

namespace App\Models;

class EmployeeTaxRelief extends BaseModel
{
    protected $table = 'employee_tax_reliefs';

    protected function casts(): array
    {
        return ['effective_from' => 'date', 'effective_to' => 'date'];
    }

    public function taxRelief()
    {
        return $this->belongsTo(TaxRelief::class);
    }
}
