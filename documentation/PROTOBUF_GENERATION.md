# Protobuf Models

## Purpose

`models` is the canonical definition of shared business models across Laravel, Next.js and Flutter. It is
not used for gRPC in V1; REST JSON remains the transport.

## Layout

All proto files live directly in `models/`, with **one message per file**. Each file is named after its message in
snake_case. Enums stay in the file of the message that uses them.

Examples:

```
models/
  employee.proto              # Employee + EmploymentStatus
  employee_profile.proto      # EmployeeProfile
  salary_history_entry.proto  # SalaryHistoryEntry
  money.proto                 # Money
  audit_info.proto            # AuditInfo
  payroll_run.proto           # PayrollRun + PayrollRunStatus
  payroll_tax_band_result.proto
  statutory_tax_band_result.proto
  journal.proto               # Journal
  journal_line.proto          # JournalLine
```

## Serialization conventions

- `Money` is `{ amount: string, currency: string, scale: int32 }`; amounts are decimal strings, never floats.
- Dates are ISO-8601 strings (`YYYY-MM-DD`); timestamps are RFC-3339.
- Identifiers are `int64`.
- Enumerations use stable numeric values and `*_UNSPECIFIED = 0`.
- Optional nested objects are represented by message presence.
- JSON APIs use snake_case field names matching the proto/API payloads.

## Generation

From the repository root:

```powershell
cd models
$files = Get-ChildItem -Filter *.proto | Select-Object -ExpandProperty Name

# Dart (protoc_plugin)
protoc -I . --dart_out=../frontend/flutter_payroll/lib/contracts $files

# TypeScript (ts-proto dev dependency)
protoc -I . `
  --plugin=protoc-gen-ts_proto="../frontend/nextjs_payroll/node_modules/.bin/protoc-gen-ts_proto.cmd" `
  --ts_proto_out=../frontend/nextjs_payroll/lib/contracts `
  --ts_proto_opt=esModuleInterop=true,outputServices=false,useExactTypes=false $files

# PHP (built-in protoc PHP generator)
protoc -I . --php_out=../backend/laravel_payroll/app/Contracts $files
```

Generated locations:

- `frontend/flutter_payroll/lib/contracts/**` (`*.pb.dart`, `*.pbenum.dart`, `*.pbjson.dart`)
- `frontend/nextjs_payroll/lib/contracts/**` (`*.ts`)
- `backend/laravel_payroll/app/Contracts/Payroll/Contracts/**` and `.../GPBMetadata/**`

Composer PSR-4 mappings:

```json
"Payroll\\Contracts\\": "app/Contracts/Payroll/Contracts/",
"GPBMetadata\\": "app/Contracts/GPBMetadata/"
```

## Requirements

- `protoc` (libprotoc 36+ tested)
- Dart `protoc_plugin` (`dart pub global activate protoc_plugin`)
- `ts-proto` (installed in Next.js dev dependencies)
- `google/protobuf` Composer package for PHP runtime

## Versioning

- Packages are versioned by the proto package name (`*/v1`); the source files themselves are flat in `models/`.
- Additive fields are safe; never reuse or renumber a field.
- Breaking changes create `v2` packages and a new API version.
- Money and date conventions are part of the compatibility contract.

## Regeneration checks

Generated files are committed so the web and mobile builds do not require `protoc`. CI should regenerate into a
temporary directory and fail if the checked-in output differs.
