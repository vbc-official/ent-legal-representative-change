<#
.SYNOPSIS
PowerShell runner for standalone skill repository ent-legal-representative-change.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ent-legal-representative-change'
)

$ErrorActionPreference = 'Stop'
$SkillId = '010'
$SkillSlug = 'ent-legal-representative-change'
$RepoUrl = 'https://github.com/vbc-official/ent-legal-representative-change.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin Người đại diện cũ & mới'; Detail = 'Họ tên, chức danh, số CCCD/Hộ chiếu, địa chỉ thường trú và địa chỉ liên lạc của người mới.' },
    @{ Field = 'Số lượng và phân công quyền hạn'; Detail = 'Thay thế 1-1 hay tăng/giảm số lượng người đại diện; quyền và nghĩa vụ cụ thể của từng người trong Điều lệ.' },
    @{ Field = 'Tình trạng thuế & Cư trú'; Detail = 'Xác nhận người mới không thuộc diện bị cấm quản lý doanh nghiệp và có ít nhất 01 người đại diện cư trú tại Việt Nam.' },
    @{ Field = 'Hồ sơ công ty hiện tại'; Detail = 'Giấy chứng nhận ĐKDN và Điều lệ công ty hiện hành.' }
)
$Checklist = @(
    'Nghị quyết/Quyết định và Biên bản họp thay đổi Người đại diện theo pháp luật.',
    'Thông báo thay đổi Người đại diện theo pháp luật đúng thẩm quyền ký.',
    'Mẫu Biên bản bàn giao công việc, con dấu, chữ ký số và hồ sơ pháp lý.',
    'Checklist cập nhật Ngân hàng, eTax, BHXH và đối tác.'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm tra điều kiện người đại diện mới và nội dung Điều lệ'; Actions = @('Xác minh người đại diện mới đủ năng lực hành vi dân sự và không thuộc các trường hợp bị cấm tại khoản 2 Điều 17 Luật Doanh nghiệp.', 'Kiểm tra Điều lệ công ty xem chức danh của người đại diện mới có cần sửa đổi Điều lệ hay không (đặc biệt khi tăng/giảm số lượng người đại diện).') },
    @{ Step = 'Ban hành Quyết định nội bộ và sửa đổi Điều lệ (nếu cần)'; Actions = @('Tổ chức họp và ban hành Nghị quyết/Quyết định của Chủ sở hữu / HĐTV / HĐQT hoặc ĐHĐCĐ (nếu việc thay đổi làm thay đổi nội dung Điều lệ).', 'Lập Thông báo thay đổi Người đại diện theo pháp luật theo mẫu quy định.') },
    @{ Step = 'Nộp hồ sơ tại Phòng Đăng ký kinh doanh'; Actions = @('Lưu ý người ký Thông báo thay đổi Người đại diện theo pháp luật phải đúng thẩm quyền theo quy định (Chủ tịch HĐTV/Chủ tịch HĐQT/Chủ sở hữu, trừ trường hợp đặc biệt).', 'Nộp hồ sơ trực tuyến trong vòng 10 ngày kể từ ngày có quyết định thay đổi và nhận Giấy chứng nhận ĐKDN mới.') },
    @{ Step = 'Bàn giao tài sản, hồ sơ và con dấu'; Actions = @('Lập Biên bản bàn giao công việc, hồ sơ pháp lý, chứng từ kế toán, con dấu công ty và USB Token chữ ký số giữa người cũ và người mới.', 'Thực hiện quyết toán thuế TNCN hoặc thanh lý hợp đồng lao động với người đại diện cũ (nếu người cũ nghỉ việc).') },
    @{ Step = 'Cập nhật thông tin tại Ngân hàng, Thuế và Đối tác'; Actions = @('Ra ngân hàng làm thủ tục thay đổi chủ tài khoản, mẫu chữ ký và quyền duyệt lệnh thanh toán online.', 'Kiểm tra đồng bộ thông tin người đại diện trên hệ thống Thuế điện tử (eTax), BHXH và thông báo cho các đối tác đang có hợp đồng dài hạn.') }
)
$Rules = @(
    'Điều kiện cư trú bắt buộc: Doanh nghiệp phải bảo đảm luôn có ít nhất một người đại diện theo pháp luật cư trú tại Việt Nam.',
    'Thẩm quyền ký Thông báo thay đổi: Chủ tịch HĐTV (TNHH 2TV), Chủ sở hữu hoặc Chủ tịch công ty/HĐTV (TNHH 1TV), Chủ tịch HĐQT (CTCP) hoặc người thay thế hợp pháp nếu các chức danh trên vắng mặt/từ chối.',
    'Thời hạn thông báo: Trong vòng 10 ngày kể từ ngày có thay đổi.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thay đổi Người đại diện theo pháp luật doanh nghiệp'
            Category = 'Pháp lý Doanh nghiệp & Đăng ký Kinh doanh'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
