export type StatutoryBracket = {
  id: number;
  sequence: number;
  lower_bound: string;
  upper_bound?: string | null;
  rate: string;
  employee_category: string;
  description?: string | null;
};

export type StatutoryPension = {
  id: number;
  employee_rate: string;
  employer_rate: string;
  tier1_rate: string;
  tier2_rate: string;
  tier3_max_rate?: string | null;
  insurable_earnings_min: string;
  insurable_earnings_max?: string | null;
  employee_tier1_rate?: string | null;
  employee_tier2_rate?: string | null;
};

export type StatutoryBonus = {
  qualifying_percent_of_annual_basic: string;
  bonus_tax_rate: string;
  excess_treatment?: string | null;
};

export type StatutoryOvertime = {
  id: number;
  category: string;
  name: string;
  multiplier: string;
  tax_treatment: string;
  special_tax_rate?: string | null;
  income_threshold?: string | null;
};

export type StatutoryCasual = {
  name: string;
  withholding_rate: string;
  daily_threshold?: string | null;
  is_final_tax?: boolean;
};

export type StatutoryRuleSet = {
  id: number;
  code: string;
  name: string;
  description?: string | null;
  effective_from: string;
  effective_to?: string | null;
  status: string;
  is_default: boolean;
  tax_brackets: StatutoryBracket[];
  pension_rules: StatutoryPension[];
  bonus_rule?: StatutoryBonus | null;
  overtime_rules?: StatutoryOvertime[];
  casual_worker_rule?: StatutoryCasual | null;
};

export type BracketForm = {
  sequence: string;
  lower_bound: string;
  upper_bound: string;
  rate: string;
  employee_category: string;
  description: string;
};

export type PensionForm = {
  employee_rate: string;
  employer_rate: string;
  tier1_rate: string;
  tier2_rate: string;
  tier3_max_rate: string;
  insurable_earnings_min: string;
  insurable_earnings_max: string;
  employee_tier1_rate: string;
  employee_tier2_rate: string;
};

export type BonusForm = {
  qualifying_percent_of_annual_basic: string;
  bonus_tax_rate: string;
  excess_treatment: string;
};

export type OvertimeForm = {
  category: string;
  name: string;
  multiplier: string;
  tax_treatment: string;
  special_tax_rate: string;
  income_threshold: string;
};

export type CasualForm = {
  name: string;
  withholding_rate: string;
  daily_threshold: string;
  is_final_tax: boolean;
};

export type RuleFormValues = {
  code: string;
  name: string;
  effective_from: string;
  effective_to: string;
  description: string;
  brackets: BracketForm[];
  pension: PensionForm;
  bonus: BonusForm;
  overtime: OvertimeForm[];
  casual: CasualForm;
};

const today = () => new Date().toISOString().slice(0, 10);

const defaultBrackets = (): BracketForm[] => [
  { sequence: "1", lower_bound: "0", upper_bound: "588", rate: "0", employee_category: "all", description: "First 588" },
  { sequence: "2", lower_bound: "588", upper_bound: "668", rate: "5", employee_category: "all", description: "Next 80" },
  { sequence: "3", lower_bound: "668", upper_bound: "768", rate: "10", employee_category: "all", description: "Next 100" },
  { sequence: "4", lower_bound: "768", upper_bound: "3668", rate: "17.5", employee_category: "all", description: "Next 2,900" },
  { sequence: "5", lower_bound: "3668", upper_bound: "19668", rate: "25", employee_category: "all", description: "Next 16,000" },
  { sequence: "6", lower_bound: "19668", upper_bound: "50000", rate: "30", employee_category: "all", description: "Next 30,332" },
  { sequence: "7", lower_bound: "50000", upper_bound: "", rate: "35", employee_category: "all", description: "Above 50,000" },
];

const defaultOvertime = (): OvertimeForm[] => [
  {
    category: "all",
    name: "Default overtime treatment",
    multiplier: "1.5",
    tax_treatment: "marginal",
    special_tax_rate: "",
    income_threshold: "",
  },
];

export function emptyRuleForm(): RuleFormValues {
  return {
    code: "",
    name: "",
    effective_from: today(),
    effective_to: "",
    description: "",
    brackets: defaultBrackets(),
    pension: {
      employee_rate: "5.5",
      employer_rate: "13",
      tier1_rate: "13.5",
      tier2_rate: "5",
      tier3_max_rate: "16.5",
      insurable_earnings_min: "587.80",
      insurable_earnings_max: "69000",
      employee_tier1_rate: "0.5",
      employee_tier2_rate: "5",
    },
    bonus: {
      qualifying_percent_of_annual_basic: "15",
      bonus_tax_rate: "5",
      excess_treatment: "marginal",
    },
    overtime: defaultOvertime(),
    casual: {
      name: "Casual worker withholding",
      withholding_rate: "5",
      daily_threshold: "",
      is_final_tax: true,
    },
  };
}

export function ruleFormFromRuleSet(ruleSet: StatutoryRuleSet | null): RuleFormValues {
  if (!ruleSet) return emptyRuleForm();

  const base = emptyRuleForm();
  const pension = ruleSet.pension_rules[0];
  const bonus = ruleSet.bonus_rule;
  const casual = ruleSet.casual_worker_rule;

  return {
    ...base,
    code: ruleSet.code,
    name: ruleSet.name,
    effective_from: ruleSet.effective_from?.slice(0, 10) || base.effective_from,
    effective_to: ruleSet.effective_to?.slice(0, 10) ?? "",
    description: ruleSet.description ?? "",
    brackets: ruleSet.tax_brackets.length
      ? ruleSet.tax_brackets.map((bracket) => ({
          sequence: String(bracket.sequence),
          lower_bound: String(bracket.lower_bound),
          upper_bound: bracket.upper_bound ? String(bracket.upper_bound) : "",
          rate: String(bracket.rate),
          employee_category: bracket.employee_category || "all",
          description: bracket.description ?? "",
        }))
      : base.brackets,
    pension: pension
      ? {
          employee_rate: String(pension.employee_rate),
          employer_rate: String(pension.employer_rate),
          tier1_rate: String(pension.tier1_rate),
          tier2_rate: String(pension.tier2_rate),
          tier3_max_rate: pension.tier3_max_rate ? String(pension.tier3_max_rate) : "",
          insurable_earnings_min: String(pension.insurable_earnings_min),
          insurable_earnings_max: pension.insurable_earnings_max ? String(pension.insurable_earnings_max) : "",
          employee_tier1_rate: pension.employee_tier1_rate ? String(pension.employee_tier1_rate) : "",
          employee_tier2_rate: pension.employee_tier2_rate ? String(pension.employee_tier2_rate) : "",
        }
      : base.pension,
    bonus: bonus
      ? {
          qualifying_percent_of_annual_basic: String(bonus.qualifying_percent_of_annual_basic),
          bonus_tax_rate: String(bonus.bonus_tax_rate),
          excess_treatment: bonus.excess_treatment ?? "marginal",
        }
      : base.bonus,
    overtime: ruleSet.overtime_rules?.length
      ? ruleSet.overtime_rules.map((rule) => ({
          category: rule.category,
          name: rule.name,
          multiplier: String(rule.multiplier),
          tax_treatment: rule.tax_treatment,
          special_tax_rate: rule.special_tax_rate ? String(rule.special_tax_rate) : "",
          income_threshold: rule.income_threshold ? String(rule.income_threshold) : "",
        }))
      : base.overtime,
    casual: casual
      ? {
          name: casual.name,
          withholding_rate: String(casual.withholding_rate),
          daily_threshold: casual.daily_threshold ? String(casual.daily_threshold) : "",
          is_final_tax: casual.is_final_tax ?? true,
        }
      : base.casual,
  };
}

export function rulePayload(form: RuleFormValues): Record<string, unknown> {
  return {
    code: form.code,
    name: form.name,
    effective_from: form.effective_from,
    effective_to: form.effective_to || null,
    description: form.description || null,
    brackets: form.brackets.map((bracket) => ({
      sequence: Number(bracket.sequence),
      lower_bound: Number(bracket.lower_bound),
      upper_bound: bracket.upper_bound ? Number(bracket.upper_bound) : null,
      rate: Number(bracket.rate),
      employee_category: bracket.employee_category || "all",
      description: bracket.description || null,
    })),
    pension: {
      employee_rate: Number(form.pension.employee_rate),
      employer_rate: Number(form.pension.employer_rate),
      tier1_rate: form.pension.tier1_rate ? Number(form.pension.tier1_rate) : null,
      tier2_rate: form.pension.tier2_rate ? Number(form.pension.tier2_rate) : null,
      tier3_max_rate: form.pension.tier3_max_rate ? Number(form.pension.tier3_max_rate) : null,
      insurable_earnings_min: Number(form.pension.insurable_earnings_min),
      insurable_earnings_max: form.pension.insurable_earnings_max ? Number(form.pension.insurable_earnings_max) : null,
      employee_tier1_rate: form.pension.employee_tier1_rate ? Number(form.pension.employee_tier1_rate) : null,
      employee_tier2_rate: form.pension.employee_tier2_rate ? Number(form.pension.employee_tier2_rate) : null,
    },
    bonus: {
      qualifying_percent_of_annual_basic: Number(form.bonus.qualifying_percent_of_annual_basic),
      bonus_tax_rate: Number(form.bonus.bonus_tax_rate),
      excess_treatment: form.bonus.excess_treatment || "marginal",
    },
    overtime: form.overtime.map((rule) => ({
      category: rule.category,
      name: rule.name,
      multiplier: Number(rule.multiplier),
      tax_treatment: rule.tax_treatment,
      special_tax_rate: rule.special_tax_rate ? Number(rule.special_tax_rate) : null,
      income_threshold: rule.income_threshold ? Number(rule.income_threshold) : null,
    })),
    casual: {
      name: form.casual.name,
      withholding_rate: Number(form.casual.withholding_rate),
      daily_threshold: form.casual.daily_threshold ? Number(form.casual.daily_threshold) : null,
      is_final_tax: form.casual.is_final_tax,
    },
  };
}
