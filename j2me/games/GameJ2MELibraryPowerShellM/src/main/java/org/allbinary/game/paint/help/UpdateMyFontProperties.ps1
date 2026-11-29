# Generated Code Do Not Modify
# package org.allbinary.game.paint.help

class UpdateMyFontProperties : JObject {
    [object] $actionStringArray = $null
    [object] $keymappingBeginWidthArray = $null
    [object] $actionStringDeltaXArray = $null
    [object] $inputDeltaXArray = $null
    [object] $sepArray = $null
    [object] $sepWidthArray = $null
    [object] $charHeight = 0

    [void] initFields_UpdateMyFontProperties() {
        $this.actionStringArray = [StringUtil]::getInstance_0().getArrayInstance_0()
        $this.keymappingBeginWidthArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY
        $this.actionStringDeltaXArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY
        $this.inputDeltaXArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY
        $this.sepArray = [StringUtil]::getInstance_0().ONE_EMPTY_STRING_ARRAY_OF_ARRAYS
        $this.sepWidthArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY_ARRAY
    }

    [object] jinit_UpdateMyFontProperties_0() {
        $this.jinit_JObject_0()
        $this.initFields_UpdateMyFontProperties()
        return $this
    }
}


