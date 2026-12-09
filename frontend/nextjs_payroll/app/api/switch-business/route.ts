import { cookies } from "next/headers";

export async function POST(request: Request) {
  const { bus_id } = await request.json();
  const store = await cookies();
  store.set("payroll_business", String(bus_id), {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production" && process.env.COOKIE_SECURE !== "false",
    path: "/",
    maxAge: 60 * 60 * 12,
  });

  return Response.json({ success: true });
}
