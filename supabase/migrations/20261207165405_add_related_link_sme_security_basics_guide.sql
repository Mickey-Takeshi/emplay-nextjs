-- Add a related-article link to /blog/website-security-measures at the end of the related articles section
-- updated_at is kept unchanged because the article body itself is not revised

UPDATE emplay_hp.blog_posts
SET content = rtrim(content, E'\n') || E'\n- [ホームページのセキュリティ対策](/blog/website-security-measures) - 自社ホームページの守り方と運用'
  || CASE WHEN right(content, 1) = E'\n' THEN E'\n' ELSE '' END
WHERE slug = 'sme-security-basics-guide'
  AND content ~ '## 関連記事[^#]*$'
  AND content NOT LIKE '%](/blog/website-security-measures)%';
