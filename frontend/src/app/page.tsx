import { getDictionary } from "@/lib/i18n";
import { env } from "@/config/env";

export default function HomePage() {
  const t = getDictionary(env.defaultLocale);

  return (
    <main className="mx-auto flex min-h-screen max-w-4xl flex-col justify-center px-6 py-12">
      <h1 className="text-3xl font-bold tracking-tight text-emerald-800">{t.appTitle}</h1>
      <p className="mt-2 text-slate-600">{t.tagline}</p>
      <p className="mt-6 text-sm text-slate-500">
        {t.apiStatus}: <code className="rounded bg-slate-200 px-2 py-0.5">{env.apiBaseUrl}</code>
      </p>
    </main>
  );
}
