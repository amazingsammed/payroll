"use client";

import { PayComponentPage } from "@/components/pay-component-page";

export default function DeductionTypesPage() {
  return (
    <PayComponentPage
      type="deduction-types"
      eyebrow="Payroll configuration"
      title="Deductions"
      description="Deduction items that can be assigned to employees and applied during payroll."
    />
  );
}
