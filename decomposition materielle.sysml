package antiSomnolence {

    // =========================================================
    // Vue hierarchique des composants materiels du systeme
    // =========================================================

    package hardware {

        // --- Composants de detection ---
        part def CapteurIR {
            part objectif : ObjectifOptique;
            part capteurCMOS : CapteurCMOS;
            part moduleIllumination : ModuleIlluminationIR;
        }

        part def ObjectifOptique;
        part def CapteurCMOS;
        part def ModuleIlluminationIR;

        // --- Unite de traitement ---
        part def UniteTraitement {
            part processeur : ProcesseurEmbarque;
            part memoire : ModuleMemoire;
            part stockage : StockageFlash;
            part moduleComCAN : InterfaceCAN;
        }

        part def ProcesseurEmbarque;
        part def ModuleMemoire;
        part def StockageFlash;
        part def InterfaceCAN;

        // --- Actionneur haptique ---
        part def SiegeHaptique {
            part moteurVibrant : MoteurVibrant;
            part controleurHaptique : ControleurHaptique;
            part alimentationHaptique : AlimentationHaptique;
        }

        part def MoteurVibrant;
        part def ControleurHaptique;
        part def AlimentationHaptique;

        // --- Module communication ---
        part def ModuleCommunication {
            part interfaceCAN : InterfaceCAN2;
            part moduleTelematiqueFlotte : ModuleTelematiqueFlotte;
        }

        part def InterfaceCAN2;
        part def ModuleTelematiqueFlotte;

        // --- Systeme complet (racine) ---
        part def SystemeAntiSomnolence {
            part capteurIR : CapteurIR;
            part calcul : UniteTraitement;
            part siege : SiegeHaptique;
            part communication : ModuleCommunication;
        }

        // --- Vue d'interconnexion des sous-systemes ---
        part contexteSysteme : SystemeAntiSomnolence {
            // Flux video IR : capteur → unite traitement
            flow fluxVideo from capteurIR.capteurCMOS to calcul.processeur;

            // Flux alimentation IR : unite traitement → illumination
            flow fluxCommandeIR from calcul.processeur to capteurIR.moduleIllumination;

            // Flux commande haptique : unite traitement → siege
            flow fluxCommandeHaptique from calcul.processeur to siege.controleurHaptique;

            // Flux CAN interne : unite traitement → communication
            flow fluxCANInterne from calcul.moduleComCAN to communication.interfaceCAN;

            // Flux telematique : communication → flotte
            flow fluxTelematiqueExterne from communication.moduleTelematiqueFlotte to calcul.stockage;
        }
    }
}
