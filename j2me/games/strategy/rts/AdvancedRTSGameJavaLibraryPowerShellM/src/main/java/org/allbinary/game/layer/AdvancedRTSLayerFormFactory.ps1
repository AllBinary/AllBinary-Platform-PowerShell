# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AdvancedRTSLayerFormFactory : RTSLayerFormFactory {
    [object] $logUtil = $null
    [object] $scrollSelectionForm = $null

    [void] initFields_AdvancedRTSLayerFormFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AdvancedRTSLayerFormFactory_2($label, $itemArrayFactoryInterface) {
        $this.jinit_RTSLayerFormFactory_0()
        $this.initFields_AdvancedRTSLayerFormFactory()
        $scrollSelectionForm_l = [ScrollSelectionForm]::getNullScrollSelectionForm_0()
        try {
            $items = $itemArrayFactoryInterface.getItems_0()
            $scrollSelectionForm_l = [RTSScrollSelectionFormFactory]::getInstance_2($label, $items)
        } catch {
            $jcaughtN80246 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80246, [Exception])) {
                $e = $jcaughtN80246
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN80246
            }
        }
        $this.scrollSelectionForm = $scrollSelectionForm_l
        return $this
    }
    [object] getInstance_1($rtsLayer) {
        return $this.scrollSelectionForm
        return $null
    }
}


