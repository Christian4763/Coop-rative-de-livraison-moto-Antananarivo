<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Test base de données</title>
</head>
<body>
    <h1>Test de connexion</h1>
    <p style="color: <?= $ok ? 'green' : 'red' ?>;">
        <?= htmlspecialchars($message) ?>
    </p>
</body>
</html>