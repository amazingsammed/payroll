const BACKEND_URL = process.env.BACKEND_URL ?? "http://127.0.0.1:8000";

type RouteContext = { params: Promise<{ path: string[] }> };

async function forward(request: Request, context: RouteContext, method: string) {
  const { path } = await context.params;
  const cookie = request.headers.get("cookie") ?? "";
  const token = readCookie(cookie, "payroll_token");
  const organization = readCookie(cookie, "payroll_org");

  if (!token) {
    return Response.json({ success: false, message: "Not authenticated." }, { status: 401 });
  }

  const url = new URL(request.url);
  const target = `${BACKEND_URL}/api/v1/${path.join("/")}${url.search}`;

  const headers = new Headers();
  headers.set("Accept", "application/json");
  headers.set("Authorization", `Bearer ${token}`);
  if (organization) headers.set("X-Organization-Id", organization);
  const contentType = request.headers.get("content-type");
  if (contentType) headers.set("Content-Type", contentType);

  let body: ArrayBuffer | undefined;
  if (!["GET", "HEAD"].includes(method)) {
    body = await request.arrayBuffer();
  }

  const response = await fetch(target, {
    method,
    headers,
    body,
    cache: "no-store",
  });

  const responseHeaders = new Headers();
  const responseType = response.headers.get("content-type");
  if (responseType) responseHeaders.set("Content-Type", responseType);
  responseHeaders.set("Cache-Control", "no-store");
  const disposition = response.headers.get("content-disposition");
  if (disposition) responseHeaders.set("Content-Disposition", disposition);

  return new Response(response.body, { status: response.status, headers: responseHeaders });
}

function readCookie(cookieHeader: string, name: string): string | undefined {
  const value = cookieHeader
    .split(";")
    .map((part) => part.trim())
    .find((part) => part.startsWith(`${name}=`))
    ?.slice(name.length + 1);

  if (!value) return undefined;
  try {
    return decodeURIComponent(value);
  } catch {
    return value;
  }
}

export async function GET(request: Request, context: RouteContext) {
  return forward(request, context, "GET");
}
export async function POST(request: Request, context: RouteContext) {
  return forward(request, context, "POST");
}
export async function PUT(request: Request, context: RouteContext) {
  return forward(request, context, "PUT");
}
export async function PATCH(request: Request, context: RouteContext) {
  return forward(request, context, "PATCH");
}
export async function DELETE(request: Request, context: RouteContext) {
  return forward(request, context, "DELETE");
}
