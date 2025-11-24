<?php
/**
 * Simple health check endpoint for Railway
 * This file should be placed in the web root
 */

// Simple health check - just return 200 OK
http_response_code(200);
header('Content-Type: application/json');
echo json_encode([
    'status' => 'ok',
    'timestamp' => date('c'),
    'service' => 'ec-cube'
]);

