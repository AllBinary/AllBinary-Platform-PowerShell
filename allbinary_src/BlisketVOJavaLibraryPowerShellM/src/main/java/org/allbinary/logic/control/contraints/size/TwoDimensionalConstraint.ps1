# Generated Code Do Not Modify
# package org.allbinary.logic.control.contraints.size

class TwoDimensionalConstraint : JObject {
    static [string] $jinterfaces = ' TwoDimensionalConstraintInterface '
    [object] $widthSizeConstraintInterface = $null
    [object] $heightSizeConstraintInterface = $null

    [void] initFields_TwoDimensionalConstraint() {
    }
    [object] jinit_TwoDimensionalConstraint_1($node) {
        $this.jinit_JObject_0()
        $this.initFields_TwoDimensionalConstraint()
        return $this
    }
    [object] getHeight_0() {
        return $this.heightSizeConstraintInterface
        return $null
    }
    [object] getWidth_0() {
        return $this.widthSizeConstraintInterface
        return $null
    }
    [void] setHeight_1($heightSizeConstraintInterface_l) {
        $this.heightSizeConstraintInterface = $heightSizeConstraintInterface_l
    }
    [void] setWidth_1($widthSizeConstraintInterface_l) {
        $this.widthSizeConstraintInterface = $widthSizeConstraintInterface_l
    }
}


