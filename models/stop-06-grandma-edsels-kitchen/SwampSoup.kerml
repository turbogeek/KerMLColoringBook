package SwampSoup {
    struct Frog;
    struct Bowl;

    behavior LightBoiler;
    behavior WarmWater;
    behavior SetOutBowls {
        out bowls : Bowl [*];
    }
    behavior InviteFrogs {
        in guests : Frog [*];
    }

    behavior SwampSoup {
        in frogs : Frog [*];

        composite step lightBoiler : LightBoiler;
        composite step warmWater : WarmWater;
        composite step setOutBowls : SetOutBowls;
        composite step invite : InviteFrogs;

        succession lightBoiler then warmWater;
        succession lightBoiler then setOutBowls;
        succession warmWater then invite;
        succession setOutBowls then invite;
    }
}
