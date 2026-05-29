# Ghi chú chuyển đổi (migration) sang Codex

Repository này đã được chuyển đổi từ cấu trúc plugin của Claude Code sang cấu trúc plugin/skill của Codex.

## Bảng ánh xạ chính (Main mapping)

| Cấu trúc Claude | Cấu trúc Codex |
|---|---|
| `.claude-plugin/marketplace.json` | `.agents/plugins/marketplace.json` |
| `plugins/android-reverse-engineering/.claude-plugin/plugin.json` | `plugins/android-reverse-engineering/.codex-plugin/plugin.json` |
| `plugins/.../commands/decompile.md` | Sử dụng các prompt `$android-reverse-engineering` trong Codex |
| `SKILL.md` với `description` + `trigger` | `SKILL.md` với các trường bắt buộc `name` + `description` |
| `${CLAUDE_PLUGIN_ROOT}/skills/...` | Các đường dẫn tương đối `scripts/` và `references/` từ thư mục skill |

## Danh sách kiểm tra (Verification checklist)

```bash
python3 -m json.tool .agents/plugins/marketplace.json >/dev/null
python3 -m json.tool plugins/android-reverse-engineering/.codex-plugin/plugin.json >/dev/null
bash -n plugins/android-reverse-engineering/skills/android-reverse-engineering/scripts/*.sh
grep -R "CLAUDE_PLUGIN_ROOT" -n . || true
```
