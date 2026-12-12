<?php
$scope = isset($_GET['scope']) ? (string) $_GET['scope'] : '/';
if ($scope === '') { $scope = '/'; }
$parts = @parse_url($scope);
if (is_array($parts) && isset($parts['path'])) {
    $scope = $parts['path'];
}
$scope = '/' . trim($scope, '/') . '/';
if ($scope === '//') {
    $scope = '/';
}
header('Content-Type: application/javascript; charset=utf-8');
header('Service-Worker-Allowed: ' . $scope);
readfile(__DIR__ . '/sw.js');
