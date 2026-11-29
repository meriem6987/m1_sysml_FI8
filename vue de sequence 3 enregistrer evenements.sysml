package antiSomnolence {
    private import antiSomnolence::parts::*;

    package sequences {

        // Scenario S1 : enregistrement local puis transmission reussie
        occurrence enregistrerEvenements_S1 {
            part capteur : CapteurIR;
            part systeme : SystemeAntiSomnolence;
            part calcul : UniteTraitement;
            part operateur : OperateurFlotte;

            message detecterAnomalie from capteur to systeme;
            message horodater of evenement from systeme to calcul;
            message sauvegarderLocal from calcul to systeme;
            message transmettreEvenement from systeme to operateur;
            message confirmerReception from operateur to systeme;
        }

        // Scenario S2 : transmission echouee, stockage local uniquement
        occurrence enregistrerEvenements_S2 {
            part capteur : CapteurIR;
            part systeme : SystemeAntiSomnolence;
            part calcul : UniteTraitement;

            message detecterAnomalie from capteur to systeme;
            message horodater of evenement from systeme to calcul;
            message sauvegarderLocal from calcul to systeme;
            message signalerEchecTransmission from systeme to calcul;
            message confirmerStockageLocal from calcul to systeme;
        }
    }
}
