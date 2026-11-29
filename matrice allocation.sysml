package antiSomnolence {
    private import antiSomnolence::hardware::*;

    // =========================================================
    // Matrice d'allocation :
    // Blocs fonctionnels (actions) → Blocs materiels (hardware)
    // =========================================================

    // --- Cas d'utilisation 1 : surveillerVigilance ---

    // initialiserCapteurIR → CapteurIR + UniteTraitement
    allocate action antiSomnolence::surveillerVigilance::initialiserCapteurIR
        to part antiSomnolence::hardware::contexteSysteme::capteurIR;

    allocate action antiSomnolence::surveillerVigilance::initialiserCapteurIR
        to part antiSomnolence::hardware::contexteSysteme::calcul;

    // capturerFluxVisage → CapteurIR (capteur CMOS + illumination IR)
    allocate action antiSomnolence::surveillerVigilance::capturerFluxVisage
        to part antiSomnolence::hardware::contexteSysteme::capteurIR;

    // calculerPERCLOS → UniteTraitement (processeur + memoire)
    allocate action antiSomnolence::surveillerVigilance::calculerPERCLOS
        to part antiSomnolence::hardware::contexteSysteme::calcul;

    // --- Cas d'utilisation 2 : declencherAlerte ---

    // evaluerVigilance → UniteTraitement
    allocate action antiSomnolence::declencherAlerte::evaluerVigilance
        to part antiSomnolence::hardware::contexteSysteme::calcul;

    // declencherPreAlerte → UniteTraitement + SiegeHaptique
    allocate action antiSomnolence::declencherAlerte::declencherPreAlerte
        to part antiSomnolence::hardware::contexteSysteme::calcul;

    allocate action antiSomnolence::declencherAlerte::declencherPreAlerte
        to part antiSomnolence::hardware::contexteSysteme::siege;

    // declencherVibrationForte → SiegeHaptique (moteur vibrant)
    allocate action antiSomnolence::declencherAlerte::declencherVibrationForte
        to part antiSomnolence::hardware::contexteSysteme::siege;

    // --- Cas d'utilisation 3 : enregistrerEvenements ---

    // capturerEvenement → UniteTraitement
    allocate action antiSomnolence::enregistrerEvenements::capturerEvenement
        to part antiSomnolence::hardware::contexteSysteme::calcul;

    // horodaterEvenement → UniteTraitement (processeur)
    allocate action antiSomnolence::enregistrerEvenements::horodaterEvenement
        to part antiSomnolence::hardware::contexteSysteme::calcul;

    // sauvegarderEvenement → UniteTraitement (stockage flash)
    allocate action antiSomnolence::enregistrerEvenements::sauvegarderEvenement
        to part antiSomnolence::hardware::contexteSysteme::calcul;

    // transmettreVersFlotte → ModuleCommunication
    allocate action antiSomnolence::enregistrerEvenements::transmettreVersFlotte
        to part antiSomnolence::hardware::contexteSysteme::communication;

    // --- Cas d'utilisation 4 : configurerSeuils ---

    // afficherMenuConfiguration → UniteTraitement + ModuleCommunication
    allocate action antiSomnolence::configurerSeuils::afficherMenuConfiguration
        to part antiSomnolence::hardware::contexteSysteme::calcul;

    allocate action antiSomnolence::configurerSeuils::afficherMenuConfiguration
        to part antiSomnolence::hardware::contexteSysteme::communication;

    // afficherReglageSeuil → UniteTraitement
    allocate action antiSomnolence::configurerSeuils::afficherReglageSeuil
        to part antiSomnolence::hardware::contexteSysteme::calcul;

    // validerSeuil → UniteTraitement (processeur + stockage)
    allocate action antiSomnolence::configurerSeuils::validerSeuil
        to part antiSomnolence::hardware::contexteSysteme::calcul;
}
