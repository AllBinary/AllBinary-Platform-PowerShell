# Generated Code Do Not Modify
# package org.allbinary.layer

class LayerInterfaceFactory : JObject {
    [object] $logUtil = $null
    [object] $list = $null
    [object] $HASHTABLE_LABEL = $null
    static [object] $SINGLETON = $null

    static LayerInterfaceFactory() {
        [LayerInterfaceFactory]::SINGLETON = [LayerInterfaceFactory]::new().jinit_LayerInterfaceFactory_0()
    }

    [void] initFields_LayerInterfaceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.list = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        $this.HASHTABLE_LABEL = 'Hashtable: '
    }

    [object] jinit_LayerInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LayerInterfaceFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [LayerInterfaceFactory]::SINGLETON
        return $null
    }
    [void] init_0() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] getNexInstance_4($hashtable, $x, $y, $z) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.HASHTABLE_LABEL).append_1([StringUtil]::getInstance_0().toString_1($hashtable)).toString_0(), $this, $commonStrings.GET_INSTANCE)
        $typeInteger = $hashtable.get_1([Layer]::ID)
        $layerInterfaceFactoryInterface = $this.list.objectArray[[JR]::i32($typeInteger.intValue_0() - 1)]
        return $layerInterfaceFactoryInterface.getNextInstance_4($hashtable, $x, $y, $z)
        return $null
    }
    [void] add_1($layerInterfaceFactoryInterface) {
        $this.list.add_1($layerInterfaceFactoryInterface)
    }
}


