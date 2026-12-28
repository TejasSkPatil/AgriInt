import en from "@/locales/en/common.json";
import mr from "@/locales/mr/common.json";
import hi from "@/locales/hi/common.json";

export type Locale = "en" | "mr" | "hi";

const dictionaries = { en, mr, hi } as const;

export function getDictionary(locale: Locale = "en") {
  return dictionaries[locale] ?? dictionaries.en;
}
