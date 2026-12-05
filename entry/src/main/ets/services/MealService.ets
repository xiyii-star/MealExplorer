import { http } from '@kit.NetworkKit';

const BASE_URL = 'https://www.themealdb.com/api/json/v1/1';

export interface MealSummary {
  id: string;
  name: string;
  thumb: string;
  category: string;
}

export interface Ingredient {
  name: string;
  measure: string;
}

export interface MealDetail {
  id: string;
  name: string;
  category: string;
  area: string;
  instructions: string;
  thumb: string;
  ingredients: Ingredient[];
  youtubeUrl: string;
}

async function get(url: string): Promise<string> {
  const req = http.createHttp();
  try {
    const res = await req.request(url, {
      method: http.RequestMethod.GET,
      connectTimeout: 15000,
      readTimeout: 15000,
    });
    return res.result as string;
  } finally {
    req.destroy();
  }
}

export async function fetchMealsByCategory(category: string): Promise<MealSummary[]> {
  const json = await get(`${BASE_URL}/filter.php?c=${encodeURIComponent(category)}`);
  const data = JSON.parse(json) as { meals: Array<Record<string, string>> | null };
  return (data.meals ?? []).map(m => ({
    id: m['idMeal'],
    name: m['strMeal'],
    thumb: m['strMealThumb'],
    category: category
  }));
}

export async function fetchMealsByArea(area: string): Promise<MealSummary[]> {
  const json = await get(`${BASE_URL}/filter.php?a=${encodeURIComponent(area)}`);
  const data = JSON.parse(json) as { meals: Array<Record<string, string>> | null };
  return (data.meals ?? []).map(m => ({
    id: m['idMeal'],
    name: m['strMeal'],
    thumb: m['strMealThumb'],
    category: area
  }));
}

export async function fetchRandomMeal(): Promise<MealDetail | null> {
  const json = await get(`${BASE_URL}/random.php`);
  const data = JSON.parse(json) as { meals: Array<Record<string, string>> | null };
  return parseMealDetail(data.meals?.[0]);
}

export async function fetchMealById(id: string): Promise<MealDetail | null> {
  const json = await get(`${BASE_URL}/lookup.php?i=${id}`);
  const data = JSON.parse(json) as { meals: Array<Record<string, string>> | null };
  return parseMealDetail(data.meals?.[0]);
}

export async function fetchCategoryMealCounts(categories: string[]): Promise<Map<string, number>> {
  const promises = categories.map(cat =>
    fetchMealsByCategory(cat).catch(() => [] as MealSummary[])
  );
  const results = await Promise.all(promises);
  const counts = new Map<string, number>();
  categories.forEach((cat, i) => counts.set(cat, results[i].length));
  return counts;
}

function parseMealDetail(m: Record<string, string> | undefined): MealDetail | null {
  if (!m) {
    return null;
  }
  const ingredients: Ingredient[] = [];
  for (let i = 1; i <= 20; i++) {
    const name = (m[`strIngredient${i}`] ?? '').trim();
    const measure = (m[`strMeasure${i}`] ?? '').trim();
    if (name) {
      ingredients.push({ name, measure });
    }
  }
  return {
    id: m['idMeal'],
    name: m['strMeal'],
    category: m['strCategory'] ?? '',
    area: m['strArea'] ?? '',
    instructions: m['strInstructions'] ?? '',
    thumb: m['strMealThumb'] ?? '',
    ingredients,
    youtubeUrl: m['strYoutube'] ?? ''
  };
}
