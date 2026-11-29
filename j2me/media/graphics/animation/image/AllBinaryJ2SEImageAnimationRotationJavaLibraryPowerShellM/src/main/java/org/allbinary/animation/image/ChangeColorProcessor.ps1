# Generated Code Do Not Modify
# package org.allbinary.animation.image

class ChangeColorProcessor : ModifierBaseProcessor {
    static [object] $instanceC = $null

    static ChangeColorProcessor() {
        [ChangeColorProcessor]::instanceC = [ChangeColorProcessor]::new().jinit_ChangeColorProcessor_0()
    }

    [void] initFields_ChangeColorProcessor() {
    }

    [object] jinit_ChangeColorProcessor_0() {
        $this.jinit_ModifierBaseProcessor_0()
        $this.initFields_ChangeColorProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [ChangeColorProcessor]::instanceC
        return $null
    }
    [void] updateColor_5($imageModifierUtil, $originalImage, $imageToShow, $index, $basicColor) {
        $imageModifierUtil.changeColor_4($originalImage, $imageToShow, $index, $basicColor)
    }
}


