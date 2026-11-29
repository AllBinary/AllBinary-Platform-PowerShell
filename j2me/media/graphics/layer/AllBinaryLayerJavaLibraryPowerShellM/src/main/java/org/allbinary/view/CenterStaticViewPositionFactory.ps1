# Generated Code Do Not Modify
# package org.allbinary.view

class CenterStaticViewPositionFactory : JObject {

    [void] initFields_CenterStaticViewPositionFactory() {
    }
    [object] jinit_CenterStaticViewPositionFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CenterStaticViewPositionFactory()
        return $this
    }
    [object] getInstance_1($z) {
        $displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        return [StaticViewPosition]::new().jinit_StaticViewPosition_3((([int]$displayInfoSingleton.getLastWidth_0() -shr 1)), (([int]$displayInfoSingleton.getLastHeight_0() -shr 1)), $z)
        return $null
    }
}


