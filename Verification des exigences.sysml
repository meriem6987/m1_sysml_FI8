package antiSomnolence {
    private import antiSomnolence::requirements::*;
    private import antiSomnolence::useCases::*;
    private import antiSomnolence::sequences::*;

    package verifications {

        // Exigences fonctionnelles
        verify requirement surveillanceVigilance
            by antiSomnolence::useCases::surveillerVigilance;

        verify requirement detectionSomnolence
            by antiSomnolence::useCases::surveillerVigilance;

        verify requirement alerteHaptique
            by antiSomnolence::useCases::declencherAlerte;

        verify requirement alerteLumineuse
            by antiSomnolence::useCases::declencherAlerte;

        verify requirement enregistrementEvenements
            by antiSomnolence::useCases::enregistrerEvenements;

        // Exigences d'interactions materielles
        verify requirement interfaceCAN
            by antiSomnolence::useCases::surveillerVigilance;

        verify requirement compatibiliteElectrique
            by antiSomnolence::useCases::surveillerVigilance;

        // Contraintes
        verify requirement tempsReponse
            by antiSomnolence::sequences::declencherAlerte;

        verify requirement temperatureFonctionnement
            by antiSomnolence::useCases::surveillerVigilance;
    }
}
