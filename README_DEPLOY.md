# 光之潔牙傳說 - Netlify 部署版

這個資料夾是給 GitHub / Netlify 部署用的乾淨版本。

## 內容

- `index.html`：遊戲主檔，Netlify 會直接開這個檔案。
- `assets/`：遊戲實際引用的圖片、音樂、影片。
- `netlify.toml`：Netlify 部署設定，發布目錄是目前資料夾。

## 首次推到 GitHub

請先到 GitHub 建立一個空 repo，例如：`light-tooth-legend`。

接著在這個資料夾執行：

```powershell
cd /d "D:\00AI\數學大滿貫\光之潔牙傳說_netlify"
git remote add origin https://github.com/你的帳號/light-tooth-legend.git
git push -u origin main
```

之後每次修改後：

```powershell
git add .
git commit -m "Update game"
git push
```

GitHub 一更新，Netlify 就會自動重新部署。

## Netlify 連接方式

1. 到 Netlify 後台選 `Add new site`。
2. 選 `Import an existing project`。
3. 選 GitHub，授權並選擇這個 repo。
4. Build command 留空。
5. Publish directory 填 `.`。
6. Deploy site。

## 重要：開頭影片

`assets/intro_oral_health_2026.mp4` 超過 GitHub 一般單檔 100MB 限制，所以本資料夾已準備使用 Git LFS 追蹤影片檔。

如果 Netlify 部署後影片沒有出現，通常是 GitHub LFS / Netlify Large Media 或流量限制問題。最穩的做法是日後把影片壓到 100MB 以下，再改成一般檔案上傳。