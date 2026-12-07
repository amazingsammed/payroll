<?php

namespace App\Models;

class PaymentBatchItem extends BaseModel
{
    protected function casts(): array
    {
        return ['paid_at' => 'datetime'];
    }

    public function employee()
    {
        return $this->belongsTo(Employee::class);
    }
}
