import { cookies } from "next/headers";

export async function POST(request: Request) {
  const { organization_id } = await request.json();
  const store = await cookies();
  store.set("payroll_org", String(organization_id), {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production" && process.env.COOKIE_SECURE !== "false",
    path: "/",
    maxAge: 60 * 60 * 12,
  });

  return Response.json({ success: true });
}
