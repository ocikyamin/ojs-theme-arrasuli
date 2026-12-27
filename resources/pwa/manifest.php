<?php
$start = isset($_GET['start']) ? (string) $_GET['start'] : (isset($_GET['base']) ? (string) $_GET['base'] : '/');
$scope = isset($_GET['scope']) ? (string) $_GET['scope'] : $start;
if ($start === '') { $start = '/'; }
if ($scope === '') { $scope = $start; }
$startParts = @parse_url($start);
if (is_array($startParts) && isset($startParts['path'])) { $start = $startParts['path']; }
$scopeParts = @parse_url($scope);
if (is_array($scopeParts) && isset($scopeParts['path'])) { $scope = $scopeParts['path']; }
$start = '/' . ltrim($start, '/');
$scope = '/' . trim($scope, '/') . '/';
if ($scope === '//') { $scope = '/'; }
$name = isset($_GET['name']) ? trim((string) $_GET['name']) : 'AR-RASULI';
$short = isset($_GET['short']) ? trim((string) $_GET['short']) : 'AR-RASULI';
if ($name === '') $name = 'AR-RASULI';
if ($short === '') $short = 'AR-RASULI';
$iconBase = rtrim(dirname($_SERVER['SCRIPT_NAME'] ?? '/plugins/themes/ayarrasuli/resources/pwa/manifest.php'), '/');
header('Content-Type: application/manifest+json; charset=utf-8');
echo json_encode([
    'name' => $name,
    'short_name' => $short,
    'id' => $scope,
    'start_url' => $start,
    'scope' => $scope,
    'display' => 'standalone',
    'background_color' => '#FAF9F6',
    'theme_color' => '#3D0A14',
    'icons' => [
        [
            'src' => $iconBase . '/icons/icon-192.png',
            'sizes' => '192x192',
            'type' => 'image/png',
            'purpose' => 'any',
        ],
        [
            'src' => $iconBase . '/icons/icon-512.png',
            'sizes' => '512x512',
            'type' => 'image/png',
            'purpose' => 'any',
        ],
        [
            'src' => $iconBase . '/icons/icon-maskable-192.png',
            'sizes' => '192x192',
            'type' => 'image/png',
            'purpose' => 'maskable',
        ],
        [
            'src' => $iconBase . '/icons/icon-maskable-512.png',
            'sizes' => '512x512',
            'type' => 'image/png',
            'purpose' => 'maskable',
        ],
        [
            'src' => $iconBase . '/icons/icon-192.svg',
            'sizes' => '192x192',
            'type' => 'image/svg+xml',
            'purpose' => 'any',
        ],
        [
            'src' => $iconBase . '/icons/icon-512.svg',
            'sizes' => '512x512',
            'type' => 'image/svg+xml',
            'purpose' => 'any',
        ],
    ],
], JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
