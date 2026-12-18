<#
.SYNOPSIS
PowerShell runner for standalone skill repository fnb-food-poisoning-crisis-sop.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fnb-food-poisoning-crisis-sop'
)

$ErrorActionPreference = 'Stop'
$SkillId = '309'
$SkillSlug = 'fnb-food-poisoning-crisis-sop'
$RepoUrl = 'https://github.com/vbc-official/fnb-food-poisoning-crisis-sop.git'

$RequiredInputs = @(
    @{ Field = 'Loại hình & quy mô phục vụ'; Detail = 'Số lượng suất ăn phục vụ mỗi bữa, hình thức phục vụ (alacarte, buffet, tiệc cưới, suất ăn công nghiệp).' },
    @{ Field = 'Trang thiết bị lưu mẫu'; Detail = 'Tủ mát chuyên dụng lưu mẫu (0-5 độ C), dụng cụ lấy mẫu vô trùng, hộp/túi lưu mẫu có nắp đậy kín và tem niêm phong.' },
    @{ Field = 'Danh sách đầu mối khẩn cấp'; Detail = 'Số điện thoại cấp cứu y tế (115), cơ quan y tế/ATTP địa phương, luật sư và người phát ngôn chính thức.' },
    @{ Field = 'Hồ sơ nguồn gốc lô hàng'; Detail = 'Hóa đơn nhập hàng, chứng từ kiểm dịch và sổ kiểm thực 3 bước tại thời điểm xảy ra sự cố.' }
)
$Checklist = @(
    'Bộ mẫu Sổ kiểm thực 3 bước và Sổ theo dõi lưu mẫu thức ăn 24h đúng chuẩn Quyết định 1246/QĐ-BYT.',
    'Quy trình thao tác chuẩn (SOP) lấy mẫu, niêm phong và hủy mẫu hằng ngày.',
    'Kịch bản ứng phó khẩn cấp (Crisis Playbook) phân công rõ vai trò Quản lý, Bếp trưởng, CSKH và Pháp chế trong 24h đầu.',
    'Mẫu thông cáo báo chí / phản hồi chính thức khi xảy ra sự cố nghi ngờ ATTP.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy trình lưu mẫu thức ăn 24h và xử lý khủng hoảng sự cố vệ sinh ATTP'
            Category = 'F&B, Nhà hàng, Khách sạn & Du lịch'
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
