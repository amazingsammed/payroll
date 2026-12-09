<?php

namespace App\Support;

class TenantContext
{
    private ?int $businessId = null;

    public function set(?int $businessId): void
    {
        $this->businessId = $businessId;
    }

    public function id(): ?int
    {
        return $this->businessId;
    }

    public function has(): bool
    {
        return $this->businessId !== null;
    }

    public function requireId(): int
    {
        if ($this->businessId === null) {
            throw new \RuntimeException('No business context has been resolved for this request.');
        }

        return $this->businessId;
    }
}
