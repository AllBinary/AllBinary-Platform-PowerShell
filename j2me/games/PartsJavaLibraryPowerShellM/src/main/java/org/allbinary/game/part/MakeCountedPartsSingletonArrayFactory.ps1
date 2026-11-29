# Generated Code Do Not Modify
# package org.allbinary.game.part

class MakeCountedPartsSingletonArrayFactory : JObject {
    [object] $logUtil = $null
    [object] $list = $null
    static [object] $instance = $null

    static MakeCountedPartsSingletonArrayFactory() {
        [MakeCountedPartsSingletonArrayFactory]::instance = [MakeCountedPartsSingletonArrayFactory]::new().jinit_MakeCountedPartsSingletonArrayFactory_0()
    }

    [void] initFields_MakeCountedPartsSingletonArrayFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.list = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
    }

    [object] jinit_MakeCountedPartsSingletonArrayFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_MakeCountedPartsSingletonArrayFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [MakeCountedPartsSingletonArrayFactory]::instance
        return $null
    }
    [object] getUpdated_1($partInterfaceArray) {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $index = 0
        for (; ($index -lt $partInterfaceArray.Length); $index++) {
            $this.list.add_1($partInterfaceArray[$index])
        }
        $countedBasicArrayList = [CountedPickedUpLayerInterfaceFactoryPool]::getInstance_0().getList_0()
        $layerInterfaceFactoryInterface = $null
        $size = $countedBasicArrayList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $layerInterfaceFactoryInterface = $countedBasicArrayList.objectArray[$index]
            $this.list.add_1([CountedLayerInterfaceFactoryPart]::new().jinit_CountedLayerInterfaceFactoryPart_2(0, $layerInterfaceFactoryInterface))
        }
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Total Parts: ')
        $stringBuffer.appendint_1($this.list.size_0())
        $stringBuffer.append_1(' Counted: ')
        $stringBuffer.appendint_1($countedBasicArrayList.size_0())
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $commonStrings.GET_INSTANCE)
        $newPartInterfaceArray = [object[]]::new($this.list.size_0())
        $newSize = $newPartInterfaceArray.Length
        $index = 0
        for (; ($index -lt $newSize); $index++) {
            $newPartInterfaceArray[$index] = $this.list.get_1($index)
        }
        return $newPartInterfaceArray
        return $null
    }
}


