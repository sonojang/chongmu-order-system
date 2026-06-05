# 총무 발주 시스템 — GitHub Pages 동기화 스크립트
# 사용법:  ./sync.ps1 "변경 내용 메모"
param([string]$msg = "update site")

git add -A
git commit -m $msg
if ($?) {
  git push
  Write-Host "`n동기화 완료 — 1~2분 후 GitHub Pages에 반영됩니다." -ForegroundColor Green
} else {
  Write-Host "`n변경 사항이 없거나 커밋에 실패했습니다." -ForegroundColor Yellow
}
