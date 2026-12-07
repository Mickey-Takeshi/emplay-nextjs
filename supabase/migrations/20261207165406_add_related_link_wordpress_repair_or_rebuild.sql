-- Add a related-article link to /blog/wordpress-php-migration-options at the end of the related articles section
-- updated_at is kept unchanged because the article body itself is not revised

UPDATE emplay_hp.blog_posts
SET content = rtrim(content, E'\n') || E'\n- [WordPress・PHPサイトの移行先の選び方](/blog/wordpress-php-migration-options)'
  || CASE WHEN right(content, 1) = E'\n' THEN E'\n' ELSE '' END
WHERE slug = 'wordpress-repair-or-rebuild'
  AND content ~ '## 関連記事[^#]*$'
  AND content NOT LIKE '%](/blog/wordpress-php-migration-options)%';
