package antiSomnolence {
    private import ScalarValues::Boolean;

    action enregistrerEvenements {
        attribute evenementDetecte : Boolean;
        attribute stockageDisponible : Boolean;
        attribute transmissionReussie : Boolean;
        attribute annulation : Boolean;

        action capturerEvenement;
        action horodaterEvenement;
        action sauvegarderEvenement;
        action transmettreVersFlotte;

        merge merge0;
        decide decide0;
        decide decide1;

        first start;
        succession start if evenementDetecte then merge0;
        then capturerEvenement;
        then horodaterEvenement;
        then decide decide0;
            if annulation then done;
            if stockageDisponible
                then sauvegarderEvenement;
        succession sauvegarderEvenement then decide decide1;
            if transmissionReussie then transmettreVersFlotte;
            if !transmissionReussie then merge0;
        succession transmettreVersFlotte then merge0;
    }
}
