<?php

namespace App\Support;

use App\Models\Organization;

class StatutoryPeriod
{
    public function __construct(
        public readonly string $periodStart,
        public readonly string $periodEnd,
        public readonly string $paymentDate,
    ) {}

    public static function fromDates(string $start, string $end, ?string $paymentDate = null): self
    {
        return new self($start, $end, $paymentDate ?? $end);
    }
}
