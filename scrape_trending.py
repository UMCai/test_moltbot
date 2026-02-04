#!/usr/bin/env python3
"""
Scrape GitHub Trending page and save top 5 repositories to trending.json

This version avoids external dependencies and uses urllib + simple HTML slicing.
"""
import urllib.request
import re
import json

URL = "https://github.com/trending"

def fetch_trending():
    req = urllib.request.Request(URL, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=20) as resp:
        html = resp.read().decode('utf-8', errors='replace')
    # Split by article elements used for each repo (class Box-row)
    parts = re.split(r'<article[^>]*class="[^"]*Box-row[^"]*"[^>]*>', html)
    repos = []
    for part in parts[1:6]:  # first split item before first article is ignored
        # Extract repo path from <h2> ... <a href="/owner/repo">
        m = re.search(r'<h2[^>]*>.*?<a[^>]*href="(?P<href>/[^"]+)"', part, re.S)
        if not m:
            continue
        repo_path = m.group('href').strip()
        full_name = repo_path.strip('/')
        # Description: first <p> inside article
        mdesc = re.search(r'<p[^>]*>(?P<desc>.*?)</p>', part, re.S)
        description = re.sub(r'<[^>]+>', '', mdesc.group('desc')).strip() if mdesc else None
        # Language: itemprop programmingLanguage
        mlang = re.search(r'itemprop="programmingLanguage">\s*([^<]+)', part)
        language = mlang.group(1).strip() if mlang else None
        # Stars today: look for "stars today" text
        mstars = re.search(r'([\d,]+)\s+stars?\s+today', part)
        stars_today = mstars.group(1) if mstars else None
        repos.append({
            "name": full_name,
            "url": f"https://github.com{repo_path}",
            "description": description,
            "language": language,
            "stars_today": stars_today,
        })
    return repos

if __name__ == '__main__':
    repos = fetch_trending()
    with open('trending.json', 'w', encoding='utf-8') as f:
        json.dump(repos, f, ensure_ascii=False, indent=2)
    print('Wrote trending.json with', len(repos), 'items')
