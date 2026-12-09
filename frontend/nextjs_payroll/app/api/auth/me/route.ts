import { cookies } from "next/headers";

const BACKEND_URL = process.env.BACKEND_URL ?? "http://127.0.0.1:8000";

export async function GET() {
  const store = await cookies();
  const token = store.get("payroll_token")?.value;

  if (!token) {
    return Response.json({ success: false, message: "Not authenticated." }, { status: 401 });
  }

  const response = await fetch(`${BACKEND_URL}/api/v1/auth/me`, {
    headers: {
      Accept: "application/json",
      Authorization: `Bearer ${token}`,
      "X-Business-Id": store.get("payroll_business")?.value ?? "",
    },
    cache: "no-store",
  });

  const data = await response.json().catch(() => ({ success: false, message: "Unable to reach payroll API." }));

  return Response.json(data, { status: response.status });
}
