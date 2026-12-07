package BobsSnackDraft {
    private import ScalarValues::*;

    struct Frog {
        feature massG : Real;
        feature letIn : Boolean;
    }
    struct Snack;
    struct VendingMachine {
        feature coins : Natural;
        feature snack : Snack [0..1];
    }
}
