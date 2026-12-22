<p align="center">
  <img src="assets/logo.svg" alt="FollowUpPolite AI logo" width="640">
</p>

<h1 align="center">FollowUpPolite AI</h1>
<p align="center"><strong>Every call, followed up politely. On time.</strong></p>
<p align="center">
  <img alt="Status" src="https://img.shields.io/badge/status-prototype%20wave%202-1D4ED8">
  <img alt="Founder" src="https://img.shields.io/badge/founder-Abdulloh%20Hafidz-111827">
</p>

## Status

**Prototype in development — Wave 2.** Parser catatan/transkrip call sedang dibangun dan di-QA. Transkripsi rekaman asli belum terhubung; belum ada user atau penjualan.

Kode prototipe ada di `index.html` — satu file mandiri, buka langsung di browser, tanpa backend dan tanpa API key.

## Masalah

Freelancers and small agencies lose deals because follow-ups after calls arrive late or never. Call notes are messy, and writing a polite, specific follow-up takes time they do not have.

## Untuk siapa

Freelancers and small agencies worldwide who run client calls every week.

## Flow MVP

1. Paste a call transcript or notes (recording transcription is on the roadmap).
2. Get a summary of decisions and discussion points.
3. Action items extracted with owners and deadlines.
4. A polite follow-up email draft, ready to edit and send.

## Fitur & arah produk

- Decision summary, not just a transcript dump.
- Action items with owners, extracted from the conversation.
- Follow-up drafts that sound human, specific, and polite.

## Roadmap

- [ ] Prototype parser for transcripts/notes with clickable examples.
- [ ] Recording upload with speech-to-text (voice-core).
- [ ] Templates per call type: discovery, proposal, check-in.

## Catatan stack produk ini

Prototype: client-side parser for transcripts/notes. Target: speech-to-text pipeline shared with SuaraJadiOrder, summary/action extraction, email drafts.

## Tech Stack & Architecture

> Status jujur: bagian ini adalah **arsitektur target / rencana integrasi**. Kode di repo ini belum tentu sudah memakai stack di bawah — lihat bagian Status untuk kondisi sebenarnya. Tidak ada klaim integrasi yang belum terjadi.

| Lapisan | Pilihan target | Catatan |
|---|---|---|
| Frontend | Next.js + TypeScript | App Router, server components bila cocok |
| UI | shadcn/ui + Tailwind CSS | Komponen dimiliki sendiri di repo, bukan black box |
| Autentikasi | Better Auth (pilihan utama) | Clerk dicatat sebagai alternatif bila kebutuhan berubah |
| Backend & data | Supabase (Postgres + Storage) | Row Level Security wajib aktif di semua tabel user |
| Deploy | Vercel dan/atau Cloudflare | Dipilih per produk berdasarkan kebutuhan edge/storage |
| Email transaksional | Resend (rencana) | Hanya setelah domain pengirim terverifikasi |

Kode integrasi Supabase sudah ada di repo ini dan siap dihubungkan nanti: `src/lib/supabase/client.ts` (browser client, anon key, aman mode demo tanpa env), `src/lib/supabase/server.ts` (server client, service role hanya di server), `src/lib/env.ts` (validasi env: demo vs production), dan `supabase/migrations/0001_init.sql` (tabel inti produk ini + `owner_id` + RLS default-deny + policy owner-only). Langkah menghubungkan project ada di [docs/SUPABASE.md](docs/SUPABASE.md). **Belum ada project Supabase live yang terhubung ke repo ini.**

Prinsip: rahasia hanya lewat environment variables (lihat `.env.example`, tanpa nilai), tidak ada secret di repo, dan setiap tabel Supabase yang menyimpan data user wajib RLS sebelum dipakai produksi.

## Brand

| Elemen | Detail |
|---|---|
| Nama | FollowUpPolite AI (working title — menunggu cek brand/trademark final sebelum peluncuran komersial) |
| Tagline | Every call, followed up politely. On time. |
| Logo | `assets/logo.svg` — mark geometris original + wordmark, terbaca di ukuran kecil |
| Warna utama | `#1D4ED8` |
| Warna aksen | `#34D399` |
| Warna latar lembut | `#EFF6FF` |
| Tipografi | Headline: Inter tebal. Body: Inter. Email draft preview memakai serif ringan agar terasa seperti surat. |
| Voice/tone | English-first, warm and professional. Polite is the product: specific, grateful, never pushy. |

## Founder

Dibangun oleh **Abdulloh Hafidz** (Hafidz Dev) — full-stack developer & SEO dari Indonesia.
Portfolio: [abdullohhafidz.web.id](https://abdullohhafidz.web.id)

Produk ini bagian dari portofolio 10 produk yang dibangun bertahap dengan prinsip:
produk benar-benar dipakai user nyata dulu, baru fitur dan credit menyusul.
Angka user/penjualan hanya dilaporkan apa adanya — nol disebut nol.

## Lisensi

All rights reserved — prototype, not open source. Kode dan brand di repo ini milik Abdulloh Hafidz; repo publik untuk transparansi build-in-public, bukan lisensi penggunaan.
