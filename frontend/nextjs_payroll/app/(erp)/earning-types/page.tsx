"use client";

import { PayComponentPage } from "@/components/pay-component-page";

export default function EarningTypesPage() {
  return (
    <PayComponentPage
      type="earning-types"
      eyebrow="Payroll configuration"
      title="Earnings"
      description="Earning items that can be assigned to employees and included in payroll."
    />
  );
}
