<?php
require __DIR__ . '/../vendor/autoload.php';

Flight::set('flight.views.path', __DIR__ . '/../app/views');

require __DIR__ . '/../app/config/database.php';
require __DIR__ . '/../app/controllers/TestController.php';

// Page d'accueil
Flight::route('/', function () {
    echo 'Accueil OK';
});

// Route de test (à supprimer une fois la case 0.4 cochée)
Flight::route('/test-db', ['TestController', 'testDb']);

Flight::start();