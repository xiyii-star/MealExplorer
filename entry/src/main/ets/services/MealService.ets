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

interface RawListItem {
  idMeal: string;
  strMeal: string;
  strMealThumb: string;
}

interface ListApiResponse {
  meals: RawListItem[] | null;
}

interface RawDetailItem {
  idMeal: string;
  strMeal: string;
  strCategory: string;
  strArea: string;
  strInstructions: string;
  strMealThumb: string;
  strYoutube: string;
  strIngredient1: string; strMeasure1: string;
  strIngredient2: string; strMeasure2: string;
  strIngredient3: string; strMeasure3: string;
  strIngredient4: string; strMeasure4: string;
  strIngredient5: string; strMeasure5: string;
  strIngredient6: string; strMeasure6: string;
  strIngredient7: string; strMeasure7: string;
  strIngredient8: string; strMeasure8: string;
  strIngredient9: string; strMeasure9: string;
  strIngredient10: string; strMeasure10: string;
  strIngredient11: string; strMeasure11: string;
  strIngredient12: string; strMeasure12: string;
  strIngredient13: string; strMeasure13: string;
  strIngredient14: string; strMeasure14: string;
  strIngredient15: string; strMeasure15: string;
  strIngredient16: string; strMeasure16: string;
  strIngredient17: string; strMeasure17: string;
  strIngredient18: string; strMeasure18: string;
  strIngredient19: string; strMeasure19: string;
  strIngredient20: string; strMeasure20: string;
}

interface DetailApiResponse {
  meals: RawDetailItem[] | null;
}

interface IngredientPair {
  name: string;
  measure: string;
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

export function areaNameCN(area: string): string {
  if (area === 'Chinese') return '中国';
  if (area === 'Japanese') return '日本';
  if (area === 'Korean') return '韩国';
  if (area === 'Indian') return '印度';
  if (area === 'Thai') return '泰国';
  if (area === 'Vietnamese') return '越南';
  if (area === 'American') return '美国';
  if (area === 'Italian') return '意大利';
  if (area === 'British') return '英国';
  if (area === 'French') return '法国';
  if (area === 'Mexican') return '墨西哥';
  if (area === 'Spanish') return '西班牙';
  if (area === 'Greek') return '希腊';
  if (area === 'Moroccan') return '摩洛哥';
  if (area === 'Turkish') return '土耳其';
  if (area === 'Russian') return '俄罗斯';
  if (area === 'Canadian') return '加拿大';
  if (area === 'Croatian') return '克罗地亚';
  if (area === 'Dutch') return '荷兰';
  if (area === 'Egyptian') return '埃及';
  if (area === 'Filipino') return '菲律宾';
  if (area === 'Irish') return '爱尔兰';
  if (area === 'Jamaican') return '牙买加';
  if (area === 'Malaysian') return '马来西亚';
  if (area === 'Polish') return '波兰';
  if (area === 'Portuguese') return '葡萄牙';
  return area;
}

export function categoryNameCN(category: string): string {
  if (category === 'Beef') return '牛肉';
  if (category === 'Chicken') return '鸡肉';
  if (category === 'Dessert') return '甜点';
  if (category === 'Lamb') return '羊肉';
  if (category === 'Pasta') return '意面';
  if (category === 'Seafood') return '海鲜';
  if (category === 'Vegetarian') return '素食';
  if (category === 'Vegan') return '纯素';
  if (category === 'Side') return '配菜';
  if (category === 'Starter') return '开胃菜';
  if (category === 'Pork') return '猪肉';
  if (category === 'Breakfast') return '早餐';
  if (category === 'Goat') return '山羊';
  if (category === 'Miscellaneous') return '其他';
  return category;
}

export function areaEmojiChar(area: string): string {
  if (area === 'Chinese') return '🥢';
  if (area === 'Japanese') return '🍱';
  if (area === 'Korean') return '🍜';
  if (area === 'Indian') return '🍛';
  if (area === 'Thai') return '🌶';
  if (area === 'Vietnamese') return '🫕';
  if (area === 'American') return '🍔';
  if (area === 'Italian') return '🍕';
  if (area === 'British') return '🫖';
  if (area === 'French') return '🥐';
  if (area === 'Mexican') return '🌮';
  if (area === 'Spanish') return '🥘';
  if (area === 'Greek') return '🫒';
  if (area === 'Moroccan') return '🫙';
  if (area === 'Turkish') return '🥙';
  return '🍽';
}

function toSummary(m: RawListItem, category: string): MealSummary {
  const s: MealSummary = {
    id: m.idMeal,
    name: m.strMeal,
    thumb: m.strMealThumb,
    category: category
  };
  return s;
}

export async function fetchMealsByCategory(category: string): Promise<MealSummary[]> {
  const json = await get(`${BASE_URL}/filter.php?c=${encodeURIComponent(category)}`);
  const data = JSON.parse(json) as ListApiResponse;
  return (data.meals ?? []).map((m: RawListItem) => toSummary(m, category));
}

export async function fetchMealsByArea(area: string): Promise<MealSummary[]> {
  const json = await get(`${BASE_URL}/filter.php?a=${encodeURIComponent(area)}`);
  const data = JSON.parse(json) as ListApiResponse;
  return (data.meals ?? []).map((m: RawListItem) => toSummary(m, area));
}

export async function fetchRandomMeal(): Promise<MealDetail | null> {
  const json = await get(`${BASE_URL}/random.php`);
  const data = JSON.parse(json) as DetailApiResponse;
  const m = data.meals?.[0];
  return m ? parseMealDetail(m) : null;
}

export async function fetchMealById(id: string): Promise<MealDetail | null> {
  const json = await get(`${BASE_URL}/lookup.php?i=${id}`);
  const data = JSON.parse(json) as DetailApiResponse;
  const m = data.meals?.[0];
  return m ? parseMealDetail(m) : null;
}

export async function fetchCategoryMealCounts(categories: string[]): Promise<Map<string, number>> {
  const promises = categories.map((cat: string) =>
    fetchMealsByCategory(cat).catch((): MealSummary[] => [])
  );
  const results = await Promise.all(promises);
  const counts = new Map<string, number>();
  categories.forEach((cat: string, i: number) => counts.set(cat, results[i].length));
  return counts;
}

function parseMealDetail(m: RawDetailItem): MealDetail {
  const pairs: IngredientPair[] = [
    { name: m.strIngredient1 ?? '', measure: m.strMeasure1 ?? '' },
    { name: m.strIngredient2 ?? '', measure: m.strMeasure2 ?? '' },
    { name: m.strIngredient3 ?? '', measure: m.strMeasure3 ?? '' },
    { name: m.strIngredient4 ?? '', measure: m.strMeasure4 ?? '' },
    { name: m.strIngredient5 ?? '', measure: m.strMeasure5 ?? '' },
    { name: m.strIngredient6 ?? '', measure: m.strMeasure6 ?? '' },
    { name: m.strIngredient7 ?? '', measure: m.strMeasure7 ?? '' },
    { name: m.strIngredient8 ?? '', measure: m.strMeasure8 ?? '' },
    { name: m.strIngredient9 ?? '', measure: m.strMeasure9 ?? '' },
    { name: m.strIngredient10 ?? '', measure: m.strMeasure10 ?? '' },
    { name: m.strIngredient11 ?? '', measure: m.strMeasure11 ?? '' },
    { name: m.strIngredient12 ?? '', measure: m.strMeasure12 ?? '' },
    { name: m.strIngredient13 ?? '', measure: m.strMeasure13 ?? '' },
    { name: m.strIngredient14 ?? '', measure: m.strMeasure14 ?? '' },
    { name: m.strIngredient15 ?? '', measure: m.strMeasure15 ?? '' },
    { name: m.strIngredient16 ?? '', measure: m.strMeasure16 ?? '' },
    { name: m.strIngredient17 ?? '', measure: m.strMeasure17 ?? '' },
    { name: m.strIngredient18 ?? '', measure: m.strMeasure18 ?? '' },
    { name: m.strIngredient19 ?? '', measure: m.strMeasure19 ?? '' },
    { name: m.strIngredient20 ?? '', measure: m.strMeasure20 ?? '' },
  ];
  const ingredients: Ingredient[] = pairs
    .filter((p: IngredientPair) => p.name.trim() !== '')
    .map((p: IngredientPair) => {
      const ing: Ingredient = { name: p.name.trim(), measure: p.measure.trim() };
      return ing;
    });
  const detail: MealDetail = {
    id: m.idMeal,
    name: m.strMeal,
    category: m.strCategory ?? '',
    area: m.strArea ?? '',
    instructions: m.strInstructions ?? '',
    thumb: m.strMealThumb ?? '',
    ingredients,
    youtubeUrl: m.strYoutube ?? ''
  };
  return detail;
}
