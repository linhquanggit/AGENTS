# Reports Index

Bộ nhớ báo cáo dùng chung cho mọi project, nằm ngoài SCM của từng project (xem [AGENTS.md](../AGENTS.md#reports-folder-all-profiles)). Tổ chức theo `<tên-project>/`, mỗi report là 1 file `<YYYY-MM-DD>-<slug>.md`.

Entry line format: `- [title](<tên-project>/file.md) — hook (project)`

<!-- entries below, one per report, newest first -->
- [IapProductRewards.Grant() test Play mode (Events)](Events/2026-10-23-iap-grant-playmode-test.md) — 130 product theo TestGroup; 2 lỗi map `_origin` (supplypack_origin, powerboostoffer5_origin), supplypack không guard, 7day cần UIManager (Events)
- [Mail trả quà bằng IAP pack — tiến trình 2026-09-23](Events/2026-09-23-iap-mail-grant-progress.md) — Phase 1 hoàn tất 78/87 + 3 bug fix (UI-popup-side-effect x2, IAP_PRODUCT crash) + FlowCaptureLogger; Phase 2 đang audit, phát hiện Sweep Basic/Advance đã ngừng bán (Events)
- [Merge main→Mail capture (Events)](Events/2026-10-21-merge-main-to-mail-capture/SUMMARY.md) — 5 conflict + phần GrantFromMail cần giữ
- [Merge main → WorldBoss: việc cần wire lại](WB/2026-10-28-merge-main-rewire.md) — 3 conflict (DirectionShotE/Manager/Player) + checklist re-wire
- [WorldBoss × RewardByProgression: nghiên cứu chuẩn bị chuyển đổi](WB/2026-10-29-worldboss-rbp-research.md) — bản đồ thưởng WB, mẫu BattleTeam/PVP, thiết kế resolver + chốt group theo mùa, 6 câu hỏi
- [WB2 verify chốt](WB/2026-11-05-wb2-verify.md) — WB2 PASS 3/3 phase (P3 drift 24 là thiết kế teleport 4 góc; G6/G7 bắn ở 49s/64s) (WB)
- [WB2 + WB6 review: duyệt 6 phase](WB/2026-10-30-wb2-wb6-review.md) — 2 PASS / 4 FAIL: WB2_P2 G3 không bắn, WB2_P3 drift 23.933, WB6_P1 drift 1.000, WB6_P3 drift 1.648 (WB)
- [WB6 P2: sửa hướng ngang + 6 cọc S6 ra 2 mép + laser đầu chạy](WB/2026-10-30-wb6-p2-flip-pylon-edge.md) — mũi phải (sidewaysAngle +90), G4 rơi xuống, cọc x=∓3.40, laser 24 lần fire, còn nhãn D sang C và P3 runtime chưa verify (WB)
