<?php

require_once "db.php";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $reference = $_POST["order_reference"];
    $description = $_POST["description"];
    $amount = $_POST["amount"];
    $delivery_date = $_POST["delivery_date"];
    $status = $_POST["status"];
    $courier_id = $_POST["courier_id"];

    $sql = "INSERT INTO deliveries
    (order_reference, description, amount, delivery_date, status, courier_id)
    VALUES (?, ?, ?, ?, ?, ?)";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        $reference,
        $description,
        $amount,
        $delivery_date,
        $status,
        $courier_id
    ]);

    echo "Livraison ajoutée avec succès !";

}

?>

<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Gestion des livraisons</title>
<style>
* { box-sizing: border-box; }
body { margin: 0; font-family: Arial, sans-serif; background: #f1f5f9; color: #172033; }
header { background: #172033; color: white; padding: 22px max(24px, calc((100% - 850px)/2)); font-size: 19px; font-weight: bold; }
main { max-width: 850px; margin: 40px auto; padding: 0 20px; }
h1 { font-size: 28px; margin: 0 0 10px; }
p { color: #64748b; line-height: 1.5; }
form { background: white; border: 1px solid #e2e8f0; border-radius: 14px; padding: 28px; margin-top: 24px; box-shadow: 0 6px 24px #17203308; }
.fields { display: grid; grid-template-columns: 1fr 1fr; gap: 22px; }
.full { grid-column: 1 / -1; }
label { display: block; font-size: 14px; font-weight: bold; margin-bottom: 9px; }
input, textarea, select { width: 100%; padding: 13px; border: 1px solid #cbd5e1; border-radius: 7px; background: white; font: inherit; color: #172033; }
input:focus, textarea:focus, select:focus { outline: 2px solid #2563eb; outline-offset: 2px; }
textarea { min-height: 105px; resize: vertical; }
.actions { display: flex; justify-content: flex-end; gap: 12px; border-top: 1px solid #e2e8f0; margin-top: 28px; padding-top: 22px; flex-wrap: wrap; }
button { font: inherit; font-weight: bold; padding: 13px 20px; border-radius: 7px; cursor: pointer; }
button[type=submit] { background: #2563eb; color: white; border: 1px solid #2563eb; }
button[type=submit]:hover { background: #1d4ed8; }
button[type=reset] { background: white; border: 1px solid #cbd5e1; color: #334155; }
.note { font-size: 13px; }
@media(max-width:600px) { .fields { grid-template-columns: 1fr; } form { padding: 20px; } main { margin-top: 24px; } }
</style>
</head>
<body>
<header>Gestion des livraisons</header>
<main>
<h1>Nouvelle livraison</h1>
<p>Renseignez les informations de la commande et sélectionnez un livreur.</p>
<form action="" method="POST">
<p class="note">Tous les champs sont obligatoires.</p>
<div class="fields">
<div class="full">
<label for="order_reference">Référence de la commande</label>
<input type="text" id="order_reference" name="order_reference" placeholder="Ex. ORD-033" maxlength="50" required>
</div>
<div class="full">
<label for="description">Description de la commande</label>
<textarea id="description" name="description" placeholder="Décrivez la commande..." required></textarea>
</div>
<div>
<label for="amount">Montant de la commande (DH)</label>
<input type="number" id="amount" name="amount" min="0.01" max="99999999.99" step="0.01" placeholder="0.00" required>
</div>
<div>
<label for="delivery_date">Date de livraison</label>
<input type="date" id="delivery_date" name="delivery_date" required>
</div>
<div>
<label for="status">Statut de la livraison</label>
<select id="status" name="status" required>
<option value="pending">En attente (pending)</option>
<option value="delivered">Livrée (delivered)</option>
</select>
</div>
<div>
<label for="courier_id">Livreur</label>
<select id="courier_id" name="courier_id" required>
<option value="" disabled selected>Sélectionner un livreur</option>
<option value="1">Ahmed Amrani</option>
<option value="2">Youssef Karim</option>
<option value="3">Sara Benali</option>
<option value="4">Omar Haddad</option>
<option value="5">Salma Idrissi</option>
<option value="6">Mehdi Alaoui</option>
</select>
</div>
</div>
<div class="actions">
<button type="reset">Réinitialiser</button>
<button type="submit">Enregistrer la livraison</button>
</div>
</form>
</main>
</body>
</html>
