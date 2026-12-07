package K9Examples {
    // 1. Two pickleball clubs, one Player name
    package Snappers {
        struct Player;
    }
    package Frogs {
        struct Player;
        struct Captain :> Player;
    }
    struct Match {
        feature home : Frogs::Captain [1];
        feature away : Snappers::Player [1];
    }

    // 2. Grandma's recipe box passes recipes on
    package Recipes {
        behavior Cornbread;
        behavior Soup;
        private behavior SecretSauce;
    }
    package RecipeBox {
        public import Recipes::*;
    }
    behavior Supper {
        step bread : RecipeBox::Cornbread;
        step soup : RecipeBox::Soup;
        succession bread then soup;
    }

    // 3. The night watch reads only the sensors
    package Swamp {
        datatype Reading;
        feature waterTemp : Reading;
        feature airTemp : Reading;
        struct Pump;
    }
    package NightWatch {
        private import KerML::*;
        public import Swamp::*[@Feature];
    }
    feature checked : Swamp::Reading = NightWatch::waterTemp;
}
