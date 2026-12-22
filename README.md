# EMBA 論文寫作平台 — Docker 單機版安裝說明書

**版本 v1.6.11** · by STEVE IOT WORKSHOP · © 2026 STEVE IOT WORKSHOP. All rights reserved.

不用申請雲端帳號、不用懂伺服器、不用打指令。你的 Windows 電腦裝好 Docker Desktop，
下載幾個檔案、雙擊 `start.bat`，平台就跑在你自己電腦上，論文資料也存在自己電腦裡。

---

## 一、平台簡介

這是為 EMBA 同學設計的論文寫作平台，功能包括：

- **章節寫作**：章節樹狀目錄、草稿編輯與狀態追蹤
- **文獻管理**：DOI / BibTeX / RIS 匯入、標籤搜尋、引用標記、APA 等格式參考文獻表自動產生
- **Word 匯出／匯入**：整篇論文匯出成 Word，或把現有 .docx 草稿匯入平台
- **AI 輔助（自備金鑰）**：潤飾、審閱、續寫大綱；每人填自己的 AI 金鑰，平台不提供
- **AI 使用紀錄**：每次 AI 輔助自動記錄，可確認採納、手動補登、產生揭露聲明
- **原創性自我檢查**：與自己文獻庫比對、引用完整性、重複段落檢查（重要提醒見第九節）
- **帳號管理**：註冊審核、停用／刪除帳號、AI 配額（管理員功能）

單機版與雲端版功能完全相同，差別只在資料存在你自己的電腦。

---

## 二、系統需求

- Windows 10（22H2 以上）或 Windows 11，64 位元
- 記憶體 8 GB 以上建議；硬碟預留約 5 GB（含 Docker 與平台 image）
- 網路：安裝 Docker Desktop 與下載檔案時需要；之後日常使用可離線（AI 輔助與 DOI 查詢需要網路）

---

## 三、步驟 1：安裝 Docker Desktop（只需一次）

1. 到 Docker 官網下載 Windows 版：<https://www.docker.com/products/docker-desktop/>
   點 **Download for Windows**，下載安裝檔。
2. 執行安裝檔，**保持預設選項**（Use WSL 2 instead of Hyper-V 打勾），一路 Next 完成。
3. 若安裝過程提示需要啟用 **WSL 2** 或下載 WSL 更新，依畫面指示完成，必要時重新開機後再繼續。
   - 若出現「WSL 2 installation is incomplete」之類訊息：以系統管理員身分開 PowerShell，執行 `wsl --update`，完成後重新開啟 Docker Desktop。
4. 開啟 Docker Desktop，第一次會要求同意條款，同意後等左下角顯示綠色 **Engine running**，就表示 Docker 就緒。
   之後不用再管它，`start.bat` 會自動幫你開啟。

> Docker Desktop 個人使用免費。安裝時若被問到登入帳號，可以略過（Skip），不登入也能用。

---

## 四、步驟 2：下載平台檔案

在這個 GitHub 頁面下載兩部分檔案，**全部放在同一個資料夾**（例如桌面建立 `emba` 資料夾）：

### 4.1 從 repo 下載（小檔案）

點頁面上綠色 **Code** 按鈕 → **Download ZIP**，解壓縮後把裡面的檔案放進你的資料夾：

| 檔案 | 用途 |
|---|---|
| `start.bat` | 一鍵啟動平台（日常使用雙擊這個） |
| `stop.bat` | 停止平台（資料保留） |
| `backup.bat` | 一鍵備份全部資料 |
| `docker-compose.yml` | 平台啟動設定（不用改，除非 8000 埠被占用，見第十節） |
| `README.md` | 本說明書 |

### 4.2 從 Releases 下載（平台本體，大檔案）

點 GitHub 頁面右側（或上方）的 **Releases**，下載最新版 **v1.6.11** 的（直達連結：<https://github.com/oink3388-IoT/Embat/releases/tag/v1.6.11>）：

> ⚠️ 請勿下載舊版 v1.4.0：舊版有「開啟原文沒反應」與「中文檔名 PDF 下載失敗」兩個問題，v1.4.4 起已修復。已安裝舊版的同學：先雙擊 `backup.bat` 備份，再下載新 tar 匯入並更新 docker-compose.yml 版本號，資料不受影響。
>
> **v1.6.11 新增**（自 v1.4.9 以來）：論文檢查頁（研究問題對照、圖表清單、引用品質）、文獻批次配對 PDF（選資料夾掃描、內容配對）、封存完整性（封存/清空/還原涵蓋全部記錄）、管理員儲存空間管理（檔案清單與引用狀態、勾選刪除）、設定頁自行修改密碼、文獻排序中文在前且越新越前；v1.6.9 再加 Word 母版補掛（舊封存還原遺失母版時只補母版不動內容）、還原／匯出缺母版警告、匯入附加合併防呆提醒；v1.6.11 再加 Word 匯入「取代章節、保留文獻」模式（外部改完圖／表／內文匯回來，章節與母版更新、文獻庫與 PDF 連結保留）與匯入警告框排版修復。

```
emba-thesis-platform-1.6.11.tar
```

把這個 tar 檔也放進同一個資料夾。tar 檔是平台本體（幾百 MB），因為 GitHub 一般檔案有 100 MB 上限，所以放在 Releases 區下載，不在 repo 本體裡。

下載完成後，你的資料夾應該有：`start.bat`、`stop.bat`、`backup.bat`、`docker-compose.yml`、`emba-thesis-platform-1.6.11.tar`（和 README.md）。

---

## 五、步驟 3：一鍵安裝與啟動

**直接雙擊 `start.bat`**，不用打任何指令。它會自動完成：

1. 檢查 Docker，沒開就幫你開啟 Docker Desktop 並等引擎就緒（第一次可能等 1–2 分鐘）
2. 第一次自動匯入 `emba-thesis-platform-1.6.11.tar`（約需數分鐘，請耐心等，不要關閉視窗）
3. 啟動平台
4. 等網站回應後，自動開啟瀏覽器到 <http://localhost:8000>

畫面顯示 `Done!` 就完成了。之後每天使用一樣雙擊 `start.bat`，已匯入過會直接啟動，很快。

> Windows 可能跳出「Windows 已保護您的電腦」藍色視窗（因為 bat 檔從網路下載）：
> 點 **其他資訊** → **仍要執行** 即可。這三支 bat 只做啟動／停止／備份，內容可用記事本打開檢查。

<details>
<summary>進階：手動指令（start.bat 無法使用時）</summary>

在該資料夾按 Shift＋滑鼠右鍵 →「在終端機中開啟」（或開 PowerShell 後 `cd` 到該資料夾），執行：

```powershell
docker load -i emba-thesis-platform-1.6.11.tar
docker compose up -d
```

看到 `Container emba-thesis Started` 後，瀏覽器開 <http://localhost:8000>。

</details>

---

## 六、步驟 4：首次登入並變更管理者密碼

1. 瀏覽器開 <http://localhost:8000>
2. 首次登入帳號 **`admin`**、密碼 **`admin`**
3. 系統會**強制要求變更密碼**：輸入目前密碼 `admin` 與你自己的新密碼（至少 6 碼，建議用好記又不易猜的組合），完成後進入平台。
4. 之後請用新密碼登入；`admin/admin` 只在第一次有效，改完就失效。
5. **請把新密碼記好**（建議存進密碼管理器）。忘記管理者密碼的處理見第十節。

你就是這台平台的管理員，左側會多出「管理」分頁。

---

## 七、註冊與管理員審核

- 同學（或你自己想用一般帳號）可在登入頁點「註冊」建立帳號，註冊後帳號是**待審核**狀態，還不能登入使用。
- 管理員登入後到「管理」分頁，可以**核准／拒絕**新註冊帳號、停用／啟用帳號、調整 AI 每日配額、重設密碼（臨時密碼只顯示一次）、刪除帳號（刪除前系統會自動備份該帳號資料）。
- 每個帳號的論文與文獻互相隔離，別人看不到你的內容。

> 單機版預設只有你這台電腦連得到（localhost）。若要讓同學從其他電腦連進來，需要另外設定網路，建議直接請同學各自安裝單機版，資料各自保管最單純。

---

## 八、日常使用、停止與備份

| 想做的事 | 做法 |
|---|---|
| 開啟平台 | 雙擊 `start.bat`（或直接開 <http://localhost:8000>，平台通常已在背景執行） |
| 停止平台 | 雙擊 `stop.bat`（資料不會消失） |
| 備份資料 | 雙擊 `backup.bat` |
| 電腦重開機後 | Docker Desktop 啟動後平台會自動跟著啟動；沒起來的話雙擊 `start.bat` |

### 備份（重要）

所有資料（論文、文獻、帳號、AI 紀錄）存在 Docker 的資料區（volume `emba-data`）裡。

- **備份**：雙擊 `backup.bat`，會在同資料夾產生 `emba-backup-日期時間.tar.gz`。請再複製一份到雲端硬碟（Google Drive、OneDrive 等），建議每週或寫作有大進展時備份一次。
- **還原**（換電腦或資料損壞時）：先把備份檔放進平台資料夾，開 PowerShell `cd` 到該資料夾，依序執行（把檔名換成你的備份檔名）：

```powershell
docker compose down
docker run --rm -v emba-data:/data -v ${PWD}:/backup alpine sh -c "cd /data && tar xzf /backup/emba-backup-20261215-1600.tar.gz"
docker compose up -d
```

- **千萬不要**執行 `docker compose down -v`，也不要在 Docker Desktop 裡刪除 `emba-data` volume，那會把全部資料一併刪掉且無法復原（除非你有備份檔）。

### 更新到新版

1. 先雙擊 `backup.bat` 備份。
2. 到 Releases 下載新版 tar，放進平台資料夾。
3. 把 `docker-compose.yml` 裡的 `image: emba-thesis-platform:1.6.11` 版本號改成新版本。
4. 雙擊 `start.bat`（會自動匯入新版 tar 並啟動）。

資料在 volume 裡，不受更新影響，帳號密碼也不會變。

---

## 九、重要提醒：原創性檢查不等同 Turnitin

平台的「原創性自我檢查」是**送審前的自我檢查工具**，它只比對你自己的草稿與自己文獻庫，抓疑似直接抄錄未引用、引用缺漏、重複段落等問題。

它**沒有 Turnitin 的外部論文／期刊／網路資料庫**，檢查結果**不等同 Turnitin 相似度或 AI 比例**，**不能取代學校正式比對**；沒被標記也不代表沒有問題。正式送審前請依學校規定完成 Turnitin 檢查，並善用平台的 AI 使用紀錄與揭露聲明功能，誠實揭露 AI 使用情形。

---

## 十、常見問題

**Q：雙擊 start.bat 後等很久沒反應？**
第一次要啟動 Docker 引擎＋匯入 tar，可能需要數分鐘，視窗會顯示進度，不要關閉。若超過 5 分鐘沒進展，先確認 Docker Desktop 左下角是綠色 Engine running，再重新雙擊 `start.bat`。

**Q：localhost:8000 打不開？**
確認 Docker Desktop 是綠色 running；重新雙擊 `start.bat`；第一次啟動等約 10 秒再重新整理頁面。還是不行，開 PowerShell 執行 `docker ps`，看有沒有 `emba-thesis` 在跑；沒有的話執行 `docker compose up -d`（要在平台資料夾內）看錯誤訊息。

**Q：8000 埠被占用（port is already allocated）？**
表示你電腦已有其他程式用 8000 埠。用記事本開 `docker-compose.yml`，把 `"8000:8000"` 改成 `"8080:8000"`，存檔後重新雙擊 `start.bat`，改開 <http://localhost:8080>。（start.bat 自動開的仍是 8000，請手動改網址。）

**Q：Docker 沒開／start.bat 說找不到 Docker？**
先確認 Docker Desktop 已安裝（步驟 1）。若已安裝但沒啟動，start.bat 會自動幫你開；若自動開啟失敗，手動點桌面 Docker Desktop 圖示，等 Engine running 後再雙擊 `start.bat`。

**Q：忘記管理者密碼？**
沒有自助重設功能。處理方式二選一：
1. 有備份檔：依第八節還原到記得密碼時的備份（注意還原會回到備份當時的資料狀態）。
2. 沒有備份：需要操作資料庫重置，請聯絡平台提供者協助；或刪除資料重新開始（`docker compose down -v` 後重新雙擊 `start.bat`，回到 admin/admin，但**全部資料會消失**，請先備份再考慮）。

所以再次提醒：改完管理者密碼請存進密碼管理器，並定期備份。

**Q：我的資料存在哪裡？會不會被別人看到？**
資料存在你自己電腦的 Docker volume `emba-data`，平台只在本機 localhost 運行，不會上傳到任何雲端（AI 輔助時，你送出的文字會依你填的金鑰送到該 AI 服務商；DOI 查詢會連到 Crossref）。換電腦時用備份檔搬移即可。

**Q：可以刪掉 tar 檔嗎？**
第一次匯入成功後，tar 檔可以移到別處保存（例如雲端硬碟）當安裝備份；但建議保留，換電腦重裝時會用到。資料夾裡的 `start.bat`、`stop.bat`、`backup.bat`、`docker-compose.yml` 請保留，不要改名。

**Q：防毒軟體或防火牆跳出警告？**
Docker Desktop 第一次啟動可能要求防火牆許可，選「允許存取」即可；平台只用本機 8000 埠。

---

## 十一、版本資訊

- 目前版本：**v1.6.11**（2026-12-22）
- v1.6.11 更新內容（自 v1.4.9 以來）：
  - 論文檢查頁：研究問題對照、圖表清單與目錄核對、引用品質與章節字數平衡
  - 文獻批次配對 PDF：選資料夾掃描、讀 PDF 內容（DOI／標題／作者）配對、衝突自動處理
  - 封存完整性：封存／清空／還原涵蓋全部論文記錄，不留殘留
  - 管理員儲存空間管理：全部檔案清單、引用狀態（現行／封存／孤兒）、勾選確認才刪
  - 設定頁自行修改帳戶密碼
  - 文獻排序：中文在前、英文在後，組內越新的排越前面
  - 文獻 PDF 上傳目錄改存資料 volume（/data/uploads），更新 image 不遺失
  - v1.6.9：Word 母版補掛、還原／匯出缺母版警告、匯入防呆提醒
  - v1.6.11：Word 匯入「取代章節、保留文獻」模式、匯入警告框排版修復
- 平台本體 tar 檔請至本 repo 的 **Releases** 下載；repo 本體只放啟動腳本、設定檔與本說明書。
- 問題回報：請聯絡平台提供者(Steve Wang : calbluez@gmail.com)，並附上 start.bat 視窗畫面截圖，方便判斷問題。
