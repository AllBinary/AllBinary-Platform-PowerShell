# Generated Code Do Not Modify
# package org.allbinary.layer

class AllBinaryLayerFactory : JObject {
    static [string] $jinterfaces = ' AllBinaryLayerFactoryInterface '
    [object] $rectangle = $null

    [void] initFields_AllBinaryLayerFactory() {
    }
    [object] jinit_AllBinaryLayerFactory_1($rectangle_l) {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryLayerFactory()
        $this.rectangle = $rectangle_l
        return $this
    }
    [object] getInstance_0() {
        return [AllBinaryLayer]::new().jinit_AllBinaryLayer_3([StringUtil]::getInstance_0().EMPTY_STRING, $this.rectangle, [ViewPosition]::getInstanceD_0())
        return $null
    }
}


