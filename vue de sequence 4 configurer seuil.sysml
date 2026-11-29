package antiSomnolence {
    private import antiSomnolence::parts::*;

    package sequences {
        occurrence configurerSeuils {
            part operateur : OperateurFlotte;
            part systeme : SystemeAntiSomnolence;
            part calcul : UniteTraitement;

            message demanderConfiguration from operateur to systeme;
            message afficherMenu from systeme to calcul;
            message selectionnerItem from calcul to systeme;
            message afficherReglage from systeme to calcul;
            message transmettreReglage from calcul to systeme;
            message appliquerReglage from systeme to calcul;
            message confirmerReglage from calcul to systeme;
            message notifierOperateur from systeme to operateur;
        }
    }
}
