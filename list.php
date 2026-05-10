<?php

/*
|--------------------------------------------------------------------------
| AXONHQ Blueprint JSON Index
| Author: rdxhere.exe
|--------------------------------------------------------------------------
*/

header('Content-Type: application/json');

$files = glob("*.blueprint");

$response = [
    "author" => "rdxhere.exe",
    "total" => count($files),
    "files" => array_values($files)
];

echo json_encode($response, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES);

?>
