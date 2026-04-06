This is a [Next.js](https://nextjs.org) starter boilerplate with auth, db helpers, UI setup, and app routing.

## Use As Template (Single Command)

You can create a new project from this repo with one command.

1. Add `create-from-template.sh` to this repository (already included).
2. Push this repository to GitHub.
3. Run:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/josephT273/next-template/main/create-from-template.sh) josephT273/next-template <new-project-name>
```

Example:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/josephT273/next-template/main/create-from-template.sh) josephT273/next-template my-saas
```

What it does:
- clones the template
- renames `package.json` project name
- creates `.env` from `.env.example` (if needed)
- installs dependencies
- re-initializes git so your new project starts clean

### degit Alternative

If process substitution (`bash <(curl ...)`) is not available in your shell, use `degit`:

```bash
npx degit josephT273/next-template my-saas && cd my-saas && cp .env.example .env && pnpm install
```

Then update `package.json` name manually (or run your own rename script).

## Postgres (Docker)

This boilerplate includes a minimal PostgreSQL container in `docker-compose.yml`.

- image: `postgres:16-alpine`
- host port: `54321` (mapped to container `5432`)
- database: `app_db`
- user: `app_user`
- password: `app_password`

Run Postgres:

```bash
docker compose up -d
```

Stop Postgres:

```bash
docker compose down
```

The default `.env.example` now uses:

```env
DATABASE_URL="postgresql://app_user:app_password@localhost:54321/app_db"
```

## Getting Started

First, run the development server:

```bash
npm run dev
# or
yarn dev
# or
pnpm dev
# or
bun dev
```

Open [http://localhost:3000](http://localhost:3000) with your browser to see the result.

You can start editing the page by modifying `app/page.tsx`. The page auto-updates as you edit the file.

This project uses [`next/font`](https://nextjs.org/docs/app/building-your-application/optimizing/fonts) to automatically optimize and load [Geist](https://vercel.com/font), a new font family for Vercel.

## Learn More

To learn more about Next.js, take a look at the following resources:

- [Next.js Documentation](https://nextjs.org/docs) - learn about Next.js features and API.
- [Learn Next.js](https://nextjs.org/learn) - an interactive Next.js tutorial.

You can check out [the Next.js GitHub repository](https://github.com/vercel/next.js) - your feedback and contributions are welcome!

## Deploy on Vercel

The easiest way to deploy your Next.js app is to use the [Vercel Platform](https://vercel.com/new?utm_medium=default-template&filter=next.js&utm_source=create-next-app&utm_campaign=create-next-app-readme) from the creators of Next.js.

Check out our [Next.js deployment documentation](https://nextjs.org/docs/app/building-your-application/deploying) for more details.
