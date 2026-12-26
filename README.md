# 清大格狀地圖路徑搜尋

以 C 實作的終端機程式，可載入或編輯格狀地圖，並比較貪婪、Dijkstra、全圖掃描與隨機地圖模式。

## 編譯與執行

準備 Clang 與 Make，在儲存庫根目錄執行。若使用 GCC，可改用 `make CC=gcc`。

```bash
make
./shortest_path
```

可直接指定地圖與模式。例如用模式 2 對範例地圖執行 Dijkstra：

```bash
./shortest_path map/target/mission_input1.txt 2
```

模式 1、2 使用 [目標地圖](map/target/)，模式 3 使用 [掃描地圖](map/scan/)，模式 4 會產生隨機地圖。編輯時用 `W/A/S/D` 移動游標（輸入小寫），`0` 代表牆、`1` 代表通道、`2` 代表起點、`3` 代表目標。按 `p` 儲存，按 `q` 離開編輯。地圖每行是一列數字。

## 專案結構

| 位置 | 內容 |
| --- | --- |
| [src/main.c](src/main.c) | 命令列入口、模式選擇與執行流程。 |
| [src/](src/) 和 [include/](include/) | 地圖讀寫、路徑搜尋、車體移動、編輯及終端顯示。 |
| [map/](map/) | 目標搜尋與全圖掃描的範例地圖。 |
| [legacy/](legacy/) | 早期單檔原型，供對照程式演進。 |

執行 `make clean` 可清理編譯產物。

執行 `make test` 可測試最短路徑、封閉目標與車體寬度。測試直接檢查搜尋結果，不需操作終端機編輯器。
