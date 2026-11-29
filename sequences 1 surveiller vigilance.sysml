package antiSomnolence {
    private import antiSomnolence::parts::*;

    package sequences {
        occurrence surveillerVigilance {
            part conducteur : Conducteur;
            part busCAN : BusCAN;
            part capteur : CapteurIR;
            part systeme : SystemeAntiSomnolence;
            part calcul : UniteTraitement;

            message demarrerContact from conducteur to busCAN;
            message initialiserSysteme from busCAN to systeme;
            message capturerVisage from capteur to systeme;
            message analyserPERCLOS from systeme to calcul;
            message retournerResultat from calcul to systeme;
        }
    }
}
