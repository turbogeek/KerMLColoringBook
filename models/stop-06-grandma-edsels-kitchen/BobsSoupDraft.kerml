package BobsSoupDraft {
    behavior LightBoiler;
    behavior WarmWater;
    behavior SetOutBowls;

    behavior SwampSoup {
        composite step lightBoiler : LightBoiler;
        composite step warmWater : WarmWater;
        composite step setOutBowls : SetOutBowls;
    }
}
