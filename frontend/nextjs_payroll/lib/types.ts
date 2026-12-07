export type User = {
  id: number;
  name: string;
  email: string;
  phone?: string;
  organization_id: number;
  employee_id?: number | null;
  roles: { id: number; name: string; slug: string }[];
  permissions: string[];
  organizations: number[];
};

export type Paginated<T> = {
  data: T[];
  current_page: number;
  last_page: number;
  per_page: number;
  total: number;
  links?: { url: string | null; label: string; active: boolean }[];
};

export type Employee = {
  id: number;
  employee_number: string;
  first_name: string;
  middle_name?: string;
  last_name: string;
  full_name: string;
  email?: string;
  phone?: string;
  employment: {
    date: string;
    status: string;
    type: string;
    job_title?: string;
    department?: { id: number; name: string } | null;
    branch?: { id: number; name: string } | null;
    grade?: { id: number; name: string; code: string } | null;
    step?: { id: number; step_number: number } | null;
    position?: { id: number; title: string } | null;
    payroll_group?: { id: number; name: string; code: string } | null;
    employee_category: string;
  };
  current_salary?: { basic_salary: string; currency: string; effective_from: string } | null;
  statutory?: {
    tin?: string;
    ssnit_number?: string;
    tax_residency: string;
    pension_provider?: string;
    tier3_monthly?: string;
  } | null;
  banking?: {
    bank_name?: string;
    bank_account_number?: string;
    bank_account_name?: string;
    payment_method: string;
  } | null;
};

export type PayrollRun = {
  id: number;
  run_number: string;
  type: string;
  status: string;
  employee_count: number;
  exception_count: number;
  exceptions?: unknown;
  totals: {
    gross: string;
    earnings: string;
    deductions: string;
    paye: string;
    employee_pension: string;
    employer_pension: string;
    net_pay: string;
    employer_cost: string;
  };
  period?: { id: number; code: string; start_date: string; end_date: string; payment_date: string };
  payroll_group?: { id: number; name: string; currency: string };
  statutory_rule_set?: { id: number; code: string; name: string } | null;
  workflow: Record<string, string | null>;
  journal?: { id: number; journal_number: string; status: string } | null;
};

export type Journal = {
  id: number;
  journal_number: string;
  type: string;
  status: string;
  journal_date: string;
  description: string;
  total_debit: string;
  total_credit: string;
  balanced: boolean;
  lines?: JournalLine[];
};

export type JournalLine = {
  id: number;
  line_number: number;
  account: { code: string; name: string; type: string };
  debit: string;
  credit: string;
  description: string;
  employee_id?: number;
  allocation_percentage: number;
  analysis: { slot: number; dimension: string; code: string; value: string }[];
};

export type ReportRow = Record<string, string | number | null>;
