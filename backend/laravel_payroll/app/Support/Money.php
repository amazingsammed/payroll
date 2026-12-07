<?php

namespace App\Support;

use InvalidArgumentException;

/**
 * Immutable decimal-safe money value object.
 *
 * All arithmetic is performed on integer minor units (pesewas) so that payroll
 * calculations never accumulate binary floating point error.
 */
final class Money implements \JsonSerializable, \Stringable
{
    private function __construct(public readonly int $minor) {}

    public static function zero(): self
    {
        return new self(0);
    }

    public static function from(mixed $value): self
    {
        if ($value instanceof self) {
            return $value;
        }
        if ($value === null || $value === '') {
            return new self(0);
        }

        $string = trim((string) $value);
        if (! preg_match('/^-?\d+(\.\d+)?$/', $string)) {
            throw new InvalidArgumentException("Invalid monetary value [{$value}].");
        }

        $negative = str_starts_with($string, '-');
        $string = ltrim($string, '-');
        [$whole, $fraction] = array_pad(explode('.', $string, 2), 2, '');
        $fraction = str_pad(substr($fraction, 0, 3), 3, '0');
        $minor = ((int) $whole) * 100;
        $third = (int) $fraction[2];
        $minor += (int) substr($fraction, 0, 2);
        if ($third >= 5) {
            $minor++;
        }

        return new self($negative ? -$minor : $minor);
    }

    public static function ofMinor(int $minor): self
    {
        return new self($minor);
    }

    public function add(self|int|float|string $other): self
    {
        return new self($this->minor + self::from($other)->minor);
    }

    public function subtract(self|int|float|string $other): self
    {
        return new self($this->minor - self::from($other)->minor);
    }

    public function multiply(self|int|float|string $factor): self
    {
        $scaled = (int) round($this->minor * (float) self::factorString($factor));

        return new self($scaled);
    }

    public function percentage(self|int|float|string $rate): self
    {
        return new self((int) round($this->minor * ((float) self::factorString($rate)) / 100));
    }

    public function divide(int $divisor): self
    {
        if ($divisor === 0) {
            throw new InvalidArgumentException('Cannot divide money by zero.');
        }

        return new self((int) round($this->minor / $divisor));
    }

    public function min(self $other): self
    {
        return $this->minor <= $other->minor ? $this : $other;
    }

    public function max(self $other): self
    {
        return $this->minor >= $other->minor ? $this : $other;
    }

    public function clamp(self $min, ?self $max = null): self
    {
        $value = $this->max($min);

        return $max ? $value->min($max) : $value;
    }

    public function isZero(): bool
    {
        return $this->minor === 0;
    }

    public function isNegative(): bool
    {
        return $this->minor < 0;
    }

    public function isPositive(): bool
    {
        return $this->minor > 0;
    }

    public function greaterThan(self $other): bool
    {
        return $this->minor > $other->minor;
    }

    public function greaterThanOrEqual(self $other): bool
    {
        return $this->minor >= $other->minor;
    }

    public function equals(self $other): bool
    {
        return $this->minor === $other->minor;
    }

    /**
     * Allocate an amount by weights, guaranteeing the sum equals the original.
     *
     * @param  array<int|string, int|float>  $weights
     * @return array<int|string, Money>
     */
    public function allocate(array $weights): array
    {
        $totalWeight = array_sum($weights);
        if ($totalWeight <= 0) {
            throw new InvalidArgumentException('Allocation weights must sum to a positive value.');
        }

        $allocated = 0;
        $result = [];
        $keys = array_keys($weights);
        $last = end($keys);

        foreach ($weights as $key => $weight) {
            if ($key === $last) {
                $result[$key] = new self($this->minor - $allocated);
            } else {
                $share = (int) round($this->minor * ($weight / $totalWeight));
                $result[$key] = new self($share);
                $allocated += $share;
            }
        }

        return $result;
    }

    /**
     * Split by explicit percentages. Percentages must total 100 (+/- 0.01).
     *
     * @param  array<int|string, float|int>  $percentages
     * @return array<int|string, Money>
     */
    public function allocateByPercentages(array $percentages): array
    {
        $sum = array_sum($percentages);
        if (abs($sum - 100) > 0.01) {
            throw new InvalidArgumentException("Allocation percentages must total 100; received {$sum}.");
        }

        return $this->allocate($percentages);
    }

    public function toDecimal(): string
    {
        $sign = $this->minor < 0 ? '-' : '';
        $abs = abs($this->minor);

        return $sign.intdiv($abs, 100).'.'.str_pad((string) ($abs % 100), 2, '0', STR_PAD_LEFT);
    }

    public function toFloat(): float
    {
        return $this->minor / 100;
    }

    public function jsonSerialize(): string
    {
        return $this->toDecimal();
    }

    public function __toString(): string
    {
        return $this->toDecimal();
    }

    private static function factorString(self|int|float|string $value): string
    {
        return $value instanceof self ? $value->toDecimal() : (string) $value;
    }
}
