export type Project = {
  id: number;
  title: string;
  description: string;
  links?: Record<string, string | undefined>;
  image: string;
  stack: string[];
  tags: string[];
};
