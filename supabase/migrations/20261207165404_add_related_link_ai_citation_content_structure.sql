-- Add a related-article link to /blog/ai-search-website-structure at the end of the related articles section
-- updated_at is kept unchanged because the article body itself is not revised

UPDATE emplay_hp.blog_posts
SET content = rtrim(content, E'\n') || E'\n- [AI検索に選ばれるホームページの仕組み](/blog/ai-search-website-structure) - サイト全体の構造と点検の方法'
  || CASE WHEN right(content, 1) = E'\n' THEN E'\n' ELSE '' END
WHERE slug = 'ai-citation-content-structure'
  AND content ~ '## 関連記事[^#]*$'
  AND content NOT LIKE '%](/blog/ai-search-website-structure)%';
