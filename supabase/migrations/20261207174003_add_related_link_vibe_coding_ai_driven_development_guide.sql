-- Add a related-article link to /blog/vibe-coding-security-checklist at the end of the related articles section
-- updated_at is kept unchanged because the article body itself is not revised

UPDATE emplay_hp.blog_posts
SET content = rtrim(content, E'\n') || E'\n- [AIで作ったサイトのセキュリティ課題｜バイブコーディングで公開前に確かめること](/blog/vibe-coding-security-checklist) - バイブコーディングで作ったサイトを公開する前に確かめること'
  || CASE WHEN right(content, 1) = E'\n' THEN E'\n' ELSE '' END
WHERE slug = 'vibe-coding-ai-driven-development-guide'
  AND content ~ '## 関連記事[^#]*$'
  AND content NOT LIKE '%](/blog/vibe-coding-security-checklist)%';
