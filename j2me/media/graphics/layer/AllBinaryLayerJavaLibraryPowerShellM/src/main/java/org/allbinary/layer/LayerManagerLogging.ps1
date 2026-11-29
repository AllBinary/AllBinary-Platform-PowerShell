# Generated Code Do Not Modify
# package org.allbinary.layer

class LayerManagerLogging : LayerManagerLoggingBase {
    [object] $logUtil = $null
    [object] $stringBuilder = $null
    [object] $APPEND = $null
    [object] $APPEND_ = $null
    [object] $_AT_ = $null
    [object] $ATTEMPT_REMOVE_ = $null
    [object] $REMOVE_ = $null
    [object] $REMOVE = $null
    [object] $DID_NOT_REMOVE = $null
    [object] $CLEAR = $null
    static [object] $instance = $null
    static [object] $removeFailed = $false

    static LayerManagerLogging() {
        [LayerManagerLogging]::instance = [LayerManagerLogging]::new().jinit_LayerManagerLogging_0()
    }

    [void] initFields_LayerManagerLogging() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.stringBuilder = [StringMaker]::new().jinit_StringMaker_0()
        $this.APPEND = 'append'
        $this.APPEND_ = ' append: '
        $this._AT_ = ' at: '
        $this.ATTEMPT_REMOVE_ = ' Remove Attempt: '
        $this.REMOVE_ = ' Remove: '
        $this.REMOVE = 'remove'
        $this.DID_NOT_REMOVE = ' Did not remove: '
        $this.CLEAR = ' Clear List'
    }

    [object] jinit_LayerManagerLogging_0() {
        $this.jinit_LayerManagerLoggingBase_0()
        $this.initFields_LayerManagerLogging()
        return $this
    }
    static [object] getInstance_0() {
        return [LayerManagerLogging]::instance
        return $null
    }
    [void] append_1($layerInterface) {
        $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
        $this.logUtil.putF_3($this.stringBuilder.appendint_1([TsUtil]::getInstance_0().hashCode_1($this)).append_1($this.APPEND_).append_1($layerInterface.getName_0()).toString_0(), $this, $this.APPEND)
    }
    [void] appendAt_2($layerInterface, $index) {
        $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
        $this.logUtil.putF_3($this.stringBuilder.appendint_1([TsUtil]::getInstance_0().hashCode_1($this)).append_1($this.APPEND_).append_1($layerInterface.getName_0()).append_1($this._AT_).appendint_1($index).toString_0(), $this, $this.APPEND)
    }
    [void] remove_1($layerInterface) {
        if (([JR]::isNull($layerInterface))) {
            $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
            $this.logUtil.putF_3($this.stringBuilder.appendint_1([TsUtil]::getInstance_0().hashCode_1($this)).append_1($this.ATTEMPT_REMOVE_).append_1([StringUtil]::getInstance_0().toString_1($layerInterface)).toString_0(), $this, $this.REMOVE)
        } else {
            $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
            $this.logUtil.putF_3($this.stringBuilder.appendint_1([TsUtil]::getInstance_0().hashCode_1($this)).append_1($this.ATTEMPT_REMOVE_).append_1($layerInterface.getName_0()).toString_0(), $this, $this.REMOVE)
        }
    }
    [void] removeResult_3($layerManager, $layerInterface, $result) {
        if (([JR]::isNull($layerInterface))) {
            $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
            $this.logUtil.putF_3($this.stringBuilder.appendint_1([TsUtil]::getInstance_0().hashCode_1($this)).append_1($this.REMOVE_).append_1([StringUtil]::getInstance_0().toString_1($layerInterface)).toString_0(), $this, $this.REMOVE)
        } elseif ($result) {
            if ([LayerManagerLogging]::removeFailed) {
                $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
                $this.logUtil.putF_3($this.stringBuilder.appendint_1([TsUtil]::getInstance_0().hashCode_1($this)).append_1($this.REMOVE_).append_1($layerInterface.getName_0()).toString_0(), $this, $this.REMOVE)
            }
        } else {
            $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
            $this.logUtil.putF_3($this.stringBuilder.appendint_1([TsUtil]::getInstance_0().hashCode_1($this)).append_1($this.DID_NOT_REMOVE).append_1($layerInterface.getName_0()).toString_0(), $this, $this.REMOVE)
            [LayerManagerLogging]::removeFailed = $true
        }
    }
    [void] log_1($layerManager) {
        $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
        $size = $layerManager.getSize_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $this.stringBuilder.append_1([JInteger]::toHexString_1([TsUtil]::getInstance_0().hashCode_1($layerManager))).append_1($commonSeps.COLON_SEP)
        $this.stringBuilder.appendint_1($size).append_1($commonSeps.COLON_SEP)
        $allBinaryLayer = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $allBinaryLayer = ($layerManager.getLayerAt_1($index))
            $this.stringBuilder.append_1($allBinaryLayer.getName_0()).append_1($commonSeps.COMMA)
        }
        $this.logUtil.putF_3($this.stringBuilder.toString_0(), $this, $this.REMOVE)
    }
    [void] clear_0() {
        $this.stringBuilder.delete_2(0, $this.stringBuilder.length_0())
        $this.logUtil.putF_3($this.stringBuilder.appendint_1([TsUtil]::getInstance_0().hashCode_1($this)).append_1($this.CLEAR).toString_0(), $this, $this.CLEAR)
    }
}


