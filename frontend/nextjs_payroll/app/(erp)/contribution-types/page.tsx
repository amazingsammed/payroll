"use client";

import { PayComponentPage } from "@/components/pay-component-page";

export default function ContributionTypesPage() {
  return (
    <PayComponentPage
      type="contribution-types"
      eyebrow="Payroll configuration"
      title="Contributions"
      description="Contribution items such as provident funds and welfare contributions assigned to employees."
    />
  );
}
