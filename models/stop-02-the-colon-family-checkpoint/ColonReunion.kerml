package ColonReunion {
    doc /* The Colon family checkpoint. */

    classifier Ball;
    classifier Pickleball :> Ball;      // :>  specializes
    classifier Frog;
    disjoint Pickleball from Frog;      // never serve a frog

    classifier Launcher {
        out feature ball : Ball;        // :   typed by
    }
    classifier Paddle ~ Launcher;       // ~   out becomes in

    classifier Court {
        feature balls : Ball [*];
        feature served : Pickleball [0..1] :> balls;
        feature bot : Launcher;
        feature bob : Paddle;
    }
    classifier ReunionCourt :> Court {
        feature :>> served [1];         // :>> redefines
        feature replay ::> served;      // ::> references
    }
}
