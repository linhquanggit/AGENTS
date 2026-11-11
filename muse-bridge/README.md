# Muse Bridge

Web app local điều phối vòng **Claude Code ↔ Muse ↔ Unity**. Chỉ dùng Python chuẩn, chỉ nghe `127.0.0.1`.

## Vòng chạy

```
Plan (plans/<id>.md, mỗi task một mục "## Tn — …")
      → [Chạy plan] mở Claude Code trong terminal của app, theo skill muse-collab
      → Claude giao việc cho Muse bằng bin/muse-ask, chờ reply "[DONE|BLOCKED|ASK-CLAUDE-<id>]"
      → Claude verify, ghi trạng thái: muse-ask --plan <id> --task Tn --status doing|done|blocked
      → terminal im lặng khi còn task dở → app báo "Claude đang chờ anh"
      → hàng đợi: plan đang chạy xong thì tự chạy plan kế
```

## Cài đặt một lần (Terminal trên Mac)

1. muse-cli (pin version đã kiểm tra):
   ```
   uv tool install muse-cli==0.3.2      # hoặc: pipx install muse-cli==0.3.2
   npm i -g agent-browser
   ```
2. Chrome: mở `chrome://inspect/#remote-debugging` → bật remote debugging → mở https://muse.ai, đăng nhập, để tab mở → `muse-cli auth export` → `muse-cli status`.
3. Claude Code phải dùng được Unity MCP **trong thư mục Unity repo**: `cd <repo> && claude mcp list` phải thấy server Unity. Tên server khác `unityMCP` thì sửa `plan_allowed_tools` trong `config.json` (vd `mcp__<tên>`).
4. Chạy app: mở `Musude.app` (cửa sổ riêng), hoặc nhấp đúp `start.command` / `python3 server.py` → mở http://127.0.0.1:8765.
5. Trong app → **Cài đặt**: Kiểm tra status → Tạo side chat mới (hoặc dán thread ID) → điền project mặc định → Lưu.
6. Bấm **PING** → side chat phải hiện `[DONE-PING] PONG`.

## Lịch sử
Mặc định ở `<repo>/.agent/`:
`events.jsonl` (tab Hoạt động), `waiting/`, `shots/`, `queue.json`.
Muốn commit làm audit trail thì giữ trong repo; không muốn thì thêm `.agent/` vào `.gitignore`.

## Lưu ý
- Phiên chạy plan chỉ tự cho phép tool trong `plan_allowed_tools`; lệnh Bash đi qua hook `bin/plan-guard` (tự cho phép lệnh đọc, chặn lệnh nguy hiểm).
- muse-cli là tool không chính thức; cookie hết hạn thì chạy lại `muse-cli auth export`.
- Mọi tin gửi đi hiện trong side chat Muse dưới tên Linh.
- `config.json` được tạo cạnh `server.py` sau lần chạy đầu.
