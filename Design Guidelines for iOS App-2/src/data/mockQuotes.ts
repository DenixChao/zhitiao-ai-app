export interface Quote {
  id: string;
  author: string;
  dynasty: string;
  quote: string;
  difficulty: string;
  theme: string;
  category: string;
}

export const mockQuotes: Quote[] = [
  {
    id: '1',
    author: '李白',
    dynasty: '唐代',
    quote: '天生我材必有用，千金散尽还复来。',
    difficulty: '初中',
    theme: '励志',
    category: '励志',
  },
  {
    id: '2',
    author: '杜甫',
    dynasty: '唐代',
    quote: '会当凌绝顶，一览众山小。',
    difficulty: '初中',
    theme: '理想抱负',
    category: '励志',
  },
  {
    id: '3',
    author: '苏轼',
    dynasty: '宋代',
    quote: '人有悲欢离合，月有阴晴圆缺，此事古难全。',
    difficulty: '高中',
    theme: '人生哲理',
    category: '哲理',
  },
  {
    id: '4',
    author: '王维',
    dynasty: '唐代',
    quote: '行到水穷处，坐看云起时。',
    difficulty: '高中',
    theme: '淡泊宁静',
    category: '哲理',
  },
  {
    id: '5',
    author: '辛弃疾',
    dynasty: '宋代',
    quote: '青山遮不住，毕竟东流去。',
    difficulty: '高中',
    theme: '坚持不懈',
    category: '励志',
  },
  {
    id: '6',
    author: '陶渊明',
    dynasty: '东晋',
    quote: '采菊东篱下，悠然见南山。',
    difficulty: '初中',
    theme: '自然',
    category: '自然',
  },
  {
    id: '7',
    author: '李清照',
    dynasty: '宋代',
    quote: '生当作人杰，死亦为鬼雄。',
    difficulty: '初中',
    theme: '英雄气概',
    category: '励志',
  },
  {
    id: '8',
    author: '屈原',
    dynasty: '战国',
    quote: '路漫漫其修远兮，吾将上下而求索。',
    difficulty: '高中',
    theme: '探索真理',
    category: '励志',
  },
  {
    id: '9',
    author: '白居易',
    dynasty: '唐代',
    quote: '离离原上草，一岁一枯荣。',
    difficulty: '小学',
    theme: '自然循环',
    category: '自然',
  },
  {
    id: '10',
    author: '王勃',
    dynasty: '唐代',
    quote: '海内存知己，天涯若比邻。',
    difficulty: '初中',
    theme: '友情',
    category: '情感',
  },
];

export const categories = ['全部', '励志', '哲理', '自然', '情感'];

export const difficulties = ['全部', '小学', '初中', '高中'];
