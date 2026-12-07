package GrandmasDresser {
    private import ScalarValues::*;

    struct Sock;
    struct Ring;
    struct Photo;
    struct JewelryBox {
        composite feature rings : Ring [*];
    }
    struct Drawer;
    struct TopDrawer :> Drawer {
        feature socks : Sock [0..6]
            ordered nonunique;
        composite feature jewelryBox : JewelryBox [1];
    }
    struct Dresser {
        composite feature topDrawer : TopDrawer [1];
        composite feature drawers : Drawer [3];
        feature photo : Photo [0..1];
        feature rings : Ring [*]
            chains topDrawer.jewelryBox.rings;
    }
    feature serialNo : String [1]
        featured by Dresser;
}
