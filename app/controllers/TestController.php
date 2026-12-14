<?php
class TestController
{
    public static function testDb()
    {
        try {
            $r = Flight::db()->query('SELECT 1 AS ok')->fetch();
            $ok = ($r['ok'] == 1);
            $message = $ok ? 'Connexion OK' : 'Problème de connexion';
        } catch (PDOException $e) {
            $ok = false;
            $message = 'Erreur : ' . $e->getMessage();
        }

        Flight::render('test_db', ['ok' => $ok, 'message' => $message]);
    }
}