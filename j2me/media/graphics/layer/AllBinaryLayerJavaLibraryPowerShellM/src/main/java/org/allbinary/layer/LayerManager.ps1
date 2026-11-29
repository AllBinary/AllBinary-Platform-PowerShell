# Generated Code Do Not Modify
# package org.allbinary.layer

class LayerManager : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $systemWrapper = $null
    [object] $tsUtil = $null
    [object] $layerManagerLogging = $null
    [object] $list = $null
    [object] $anyType = $null

    [void] initFields_LayerManager() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.systemWrapper = [ABSystemWrapper]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.anyType = [SynchObject]::new().jinit_SynchObject_0()
    }
    [object] jinit_LayerManager_1($layerManagerLogging_l) {
        $this.jinit_JObject_0()
        $this.initFields_LayerManager()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.layerManagerLogging = $layerManagerLogging_l
        return $this
    }
    [object] contains_1($layerInterface) {
        return $this.list.contains_1($layerInterface)
        return $null
    }
    [void] update_1($layerInterface) {
        $had = $this.list.remove_1($layerInterface)
        if ($had) {
            $nextLayerInterface = $null
            $size = $this.list.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $nextLayerInterface = $this.list.get_1($index)
                if (($layerInterface.getZP_0() -gt $nextLayerInterface.getZP_0())) {
                    $this.list.addAt_2($index, $layerInterface)
                    return
                }
            }
            $this.list.add_1($layerInterface)
        }
    }
    [void] insert_1($layerInterface) {
        $nextLayerInterface = $null
        $size = $this.list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextLayerInterface = $this.list.get_1($index)
            if (($layerInterface.getZP_0() -gt $nextLayerInterface.getZP_0())) {
                $this.appendAt_2($layerInterface, $index)
                return
            }
        }
        $this.append_1($layerInterface)
    }
    [void] append_1($layerInterface) {
        $this.layerManagerLogging.append_1($layerInterface)
        $this.list.add_1($layerInterface)
    }
    [void] appendAt_2($layerInterface, $index) {
        $this.layerManagerLogging.appendAt_2($layerInterface, $index)
        $this.list.addAt_2($index, $layerInterface)
    }
    [void] remove_1($layerInterface) {
        if ($true) {
            $this.layerManagerLogging.remove_1($layerInterface)
            $result = $this.list.remove_1($layerInterface)
            $this.layerManagerLogging.removeResult_3($this, $layerInterface, $result)
        }
    }
    [object] getLayerAt_1($index) {
        return $this.list.objectArray[$index]
        return $null
    }
    [object] getSize_0() {
        return $this.list.size_0()
        return $null
    }
    [void] cleanup_0() {
        if ($true) {
            $this.list.clear_0()
            $this.layerManagerLogging.clear_0()
            $this.tsUtil.gc_0()
            $this.tsUtil.gc_0()
        }
    }
    [void] paint_3($g, $x, $y) {
        if ($true) {
            $comp = $null
            $index = $this.list.size_0()
            for (; ((--$index) -ge 0); ) {
                $comp = $this.list.objectArray[$index]
                if (((-not [JR]::isNull($comp)) -and $comp.isVisible_0())) {
                    $comp.paint_1($g)
                }
            }
        }
    }
}


