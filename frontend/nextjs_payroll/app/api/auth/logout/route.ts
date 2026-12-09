import { cookies } from "next/headers";

const BACKEND_URL = process.env.BACKEND_URL ?? "http://127.0.0.1:8000";

export async function POST() {
  const store = await cookies();
  const token = store.get("payroll_token")?.value;

  if (token) {
    await fetch(`${BACKEND_URL}/api/v1/auth/logout`, {
      method: "POST",
      headers: { Accept: "application/json", Authorization: `Bearer ${token}` },
      cache: "no-store",
    }).catch(() => undefined);
  }

  store.delete("payroll_token");
  store.delete("payroll_business");

  return Response.json({ success: true, message: "Signed out." });
}
