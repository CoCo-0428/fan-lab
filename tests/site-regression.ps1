$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
Push-Location $repoRoot
try {
  Remove-Item "_test_site" -Recurse -Force -ErrorAction SilentlyContinue

  $usedBundler = $false
  if (Get-Command bundle -ErrorAction SilentlyContinue) {
    $prevPref = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    bundle check *> $null
    $bundleExit = $LASTEXITCODE
    $ErrorActionPreference = $prevPref
    if ($bundleExit -eq 0) {
      bundle exec jekyll build --destination "_test_site" | Out-Host
      if ($LASTEXITCODE -ne 0) { throw "bundle exec jekyll build failed." }
      $usedBundler = $true
    }
  }
  if (-not $usedBundler) {
    $env:JEKYLL_NO_BUNDLER_REQUIRE = "true"
    $jekyllExe = ruby -e "puts File.join(Gem::Specification.find_by_name('jekyll', '3.9.5').gem_dir, 'exe', 'jekyll')"
    ruby $jekyllExe build --destination "_test_site" | Out-Host
    if ($LASTEXITCODE -ne 0) { throw "jekyll build failed." }
  }

  $homepage = Get-Content "_test_site/index.html" -Raw -Encoding UTF8
  $people = Get-Content "_test_site/people/index.html" -Raw -Encoding UTF8
  $project = Get-Content "_test_site/project/index.html" -Raw -Encoding UTF8
  $publications = Get-Content "_test_site/publications/index.html" -Raw -Encoding UTF8
  $collaborations = Get-Content "_test_site/collaborations/index.html" -Raw -Encoding UTF8
  $news = Get-Content "_test_site/news/index.html" -Raw -Encoding UTF8
  $searchJs = Get-Content "_test_site/assets/js/search.js" -Raw -Encoding UTF8
  $searchIndex = Get-Content "_test_site/assets/js/search-index.js" -Raw -Encoding UTF8
  $mainCss = Get-Content "assets/css/main.css" -Raw -Encoding UTF8

  function Assert-Contains($text, $needle, $message) {
    if (-not $text.Contains($needle)) {
      throw $message
    }
  }

  function Assert-NotContains($text, $needle, $message) {
    if ($text.Contains($needle)) {
      throw $message
    }
  }

  # CoCo original layout & visual design invariants
  Assert-Contains $homepage 'hero-carousel' "Homepage should place carousel under the title."
  Assert-Contains $homepage 'Fan Lab' "Header and homepage should use Fan Lab branding."
  Assert-Contains $homepage 'alt="Fan Lab logo"' "Header should expose accurate accessible logo text."
  Assert-Contains $homepage 'assets/img/fan-lab-logo-rgb-v3.png' "Header should reference the latest versioned RGB Fan Lab logo asset."
  Assert-NotContains $homepage 'assets/img/fan-lab-logo-rgb-v2.png' "Homepage should not reference the previous mismatched-background logo asset."
  Assert-NotContains $homepage 'assets/img/fan-lab-logo-rgb.png' "Homepage should not reference the previous cached logo asset."
  Assert-NotContains $homepage 'assets/img/fan-lab-logo-site-bg.png' "Header should not reference the cached previous logo asset."
  Assert-NotContains $homepage 'assets/img/fan-lab-logo-edited.png' "Header should not use the white-background source logo."
  Assert-NotContains $homepage '>Teaching</a>' "Desktop and mobile navigation should not render a Teaching tab."
  if (-not (Test-Path "_test_site/assets/img/fan-lab-logo-rgb-v3.png")) {
    throw "Built site should include the latest versioned RGB Fan Lab logo asset."
  }
  Assert-Contains $homepage '<h1>Fan Lab</h1>' "Homepage hero title should be Fan Lab."
  Assert-NotContains $homepage 'Elon Musk Archive' "Old header title should not appear on the homepage."
  Assert-NotContains $homepage 'class="brand-copy"' "Header should not render separate brand text copy."
  Assert-Contains $mainCss 'max-width: 140px;' "Header should show full logo at medium desktop size."
  Assert-Contains $mainCss 'max-width: 118px;' "Header should show full logo at mobile size."
  Assert-Contains $mainCss 'text-align: center;' "Homepage hero title should be centered."
  Assert-NotContains $mainCss 'transform: scale(3.2)' "Header logo should not be cropped or scaled."
  Assert-Contains $homepage 'hero-carousel-compact' "Homepage carousel should use compact centered sizing."
  Assert-Contains $homepage 'class="home-intro intro-single"' "Homepage intro should be merged into one larger paragraph."

  # Authentic Fan's Lab (NeuroDMRI) content & local images
  Assert-Contains $homepage 'diffusion MRI' "Homepage intro should describe Fan's Lab diffusion MRI research."
  foreach ($moment in @(
    'ant-intech-2025-portrait.jpg',
    'ant-intech-2025-ceremony.jpg',
    'uestc-afternoon-tea-talk.jpg',
    'uestc-afternoon-tea-qa.jpg',
    'uestc-campus-salon.jpg',
    'harvard-lmi-group-meeting.jpg'
  )) {
    if (-not (Test-Path "_test_site/assets/img/moments/$moment")) {
      throw "Built site missing moment photo: $moment"
    }
    Assert-Contains $homepage "assets/img/moments/$moment" "Homepage carousel should reference moment photo: $moment"
  }

  Assert-Contains $project 'SlicerDSpace' "Project page should include SlicerDSpace."
  Assert-Contains $project 'dMRI-Agent' "Project page should include dMRI-Agent."
  Assert-Contains $project 'SlicerDMRI' "Project page should include SlicerDMRI."
  Assert-Contains $project 'Open official project source' "Project cards should link to official sources."

  Assert-Contains $publications 'DDSurfer' "Publications page should include DDSurfer."
  Assert-Contains $publications 'DDTracking' "Publications page should include DDTracking."
  Assert-Contains $publications 'AGFS-tractometry' "Publications page should include AGFS-tractometry."
  if (([regex]::Matches($publications, 'class="archive-row"')).Count -ne 220) {
    throw "Publications page should render all 220 verified publications."
  }

  Assert-Contains $collaborations 'Laboratory of Mathematics in Imaging' "Collaborations page should include Harvard/BWH LMI."
  Assert-Contains $collaborations 'SlicerDMRI' "Collaborations page should include SlicerDMRI ecosystem."
  Assert-Contains $collaborations 'ORG Whole-Brain White Matter Atlas' "Collaborations page should include ORG Atlas."
  Assert-Contains $collaborations 'class="shareholder-avatar"' "Collaborations should preserve CoCo avatar card layout."

  Assert-Contains $news '<h1>News</h1>' "News page heading should be News."
  Assert-Contains $news 'Ant InTech' "News page should include 2025 Ant InTech Award."
  Assert-Contains $news 'MICCAI 2026' "News page should include MICCAI 2026 keynote & papers."

  Assert-Contains $people 'Fan Zhang' "People page PI should be Prof. Fan Zhang."
  Assert-Contains $people 'assets/img/fan-zhang.webp' "People page PI should use local fan-zhang.webp."
  Assert-Contains $people 'Lab Members' "People page should label members as Lab Members."
  Assert-Contains $people 'social-links detail-socials' "People dialogs should contain compact social icon links."
  Assert-Contains $people 'data-person-open=' "People portraits should open detail dialogs."
  Assert-Contains $people 'class="hover-profile"' "People portraits should show hover previews."

  Assert-Contains $searchJs 'window.FANLAB_SEARCH_INDEX' "Search script should use FANLAB_SEARCH_INDEX."
  Assert-Contains $searchIndex 'window.FANLAB_SEARCH_INDEX' "Search index should define FANLAB_SEARCH_INDEX."
  Assert-Contains $searchIndex 'section: "News"' "Search index should use News label."
  Assert-Contains $searchIndex 'section: "Project"' "Search index should include projects."
  Assert-Contains $searchIndex 'section: "Collaborations"' "Search index should include collaborations."

  $allBuiltText = $homepage + $people + $project + $publications + $collaborations + $news + $searchJs + $searchIndex
  $forbidden = @(
    'Elon Musk', 'Gwynne Shotwell', 'Tom Zhu', 'Vaibhav Taneja',
    'Steve Davis', 'Shivon Zilis', 'Drew Baglino', 'BlackRock',
    'Larry Ellison', 'Neuralink', 'MUSK_ARCHIVE_INDEX', 'elon-musk-archive'
  )
  foreach ($bad in $forbidden) {
    Assert-NotContains $allBuiltText $bad "Found forbidden template remnant: $bad"
  }

  Write-Output "SITE_REGRESSION_OK"
} finally {
  Remove-Item "_test_site" -Recurse -Force -ErrorAction SilentlyContinue
  Pop-Location
}
