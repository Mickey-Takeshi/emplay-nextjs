update emplay_hp.blog_posts
set content = replace(
  content,
  '](https://hnavi.co.jp/knowledge/blog/customer-management-system-cost/)',
  '](https://hnavi.co.jp/knowledge/blog/customer-management-system-cost/ "follow")'
)
where slug = 'crm-implementation-cost-guide'
  and position('customer-management-system-cost/ "follow")' in content) = 0;
