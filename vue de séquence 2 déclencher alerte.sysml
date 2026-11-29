package antiSomnolence {
    private import antiSomnolence::parts::*;

    package sequences {
        occurrence declencherAlerte {
            part capteur : CapteurIR;
            part systeme : SystemeAntiSomnolence;
            part actionneur : ActionneurVibrant;
            part siege : SiegeHaptique;
            part conducteur : Conducteur;

            message detecterSomnolence from capteur to systeme;
            message evaluerSeuil from systeme to actionneur;
            message declencherPreAlerte from actionneur to siege;
            message vibrerAssise from siege to conducteur;
            message ressentirVibration from conducteur to systeme;
        }
    }
}
