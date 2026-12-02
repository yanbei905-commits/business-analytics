# SQL + Python 从基础到进阶 | Bilingual Interactive Studio

**中文**  
这是我的交互式 SQL × Python 学习工作室（从零基础到进阶，24 课）。

完整 `sql-python-zero-to-mastery.html` 约 150KB。我这边的上传接口一次传不完整文件，所以需要你从本地把**清理后的完整 HTML** 推进本目录。

**English**  
My interactive SQL × Python studio (24 lessons). The full HTML is ~150KB and must be pushed from local into this folder.

## 清理内容 | What was cleaned

- 去掉浏览器保存带来的 `file://` 本地路径  
- 字体改为 Google Fonts CDN  
- 保留完整 24 课、沙箱、中英双语、深色模式等功能

## 推送完整文件 | Push the full file

```bash
cd /path/to/business-analytics
mkdir -p 01-learning/sql-python-academy
# 将清理后的 sql-python-zero-to-mastery.html 放到上面目录
git add 01-learning/sql-python-academy/sql-python-zero-to-mastery.html
git commit -m "Add full SQL+Python interactive studio"
git push origin main
```

然后用浏览器打开该 HTML 即可学习（进度保存在本地）。
