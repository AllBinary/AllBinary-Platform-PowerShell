# Generated Code Do Not Modify
# package views.admin.customizers

class CustomizersView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $customizersVector = $null

    [void] initFields_CustomizersView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_CustomizersView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_CustomizersView()
        $this.customizersVector = [TransformInfoEntityBuilder]::getInstance_0().getNames_1($this.getWeblisketSession_0().getStoreName_0())
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $node = $document.createElement_1([TransformTemplateCustomizersData]::NAME)
            $unsortedCustomizerViewVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $size = $this.customizersVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $viewName = $this.customizersVector.get_1($index)
                if ((((($viewName.indexOf_1([CustomizerTransformInfoData]::NAME) -gt 0) -and ($viewName.indexOf_1([GLOBALS2]::EDIT) -gt 0)) -and ($viewName.indexOf_1([BodyData]::getInstance_0().VIEWNAMEKEY) -gt 0)) -and ($viewName.indexOf_1([TitleData]::getInstance_0().VIEWNAMEKEY) -gt 0))) {
                    $unsortedCustomizerViewVector.add_1($viewName)
                }
            }
            $objectArray = $unsortedCustomizerViewVector.toArray_0()
            [Arrays]::sort_2($objectArray, [StringComparator]::new().jinit_StringComparator_0())
            $index = 0
            for (; ($index -lt $objectArray.Length); $index++) {
                $viewName = $objectArray[$index]
                $viewNameNode = [ModDomHelper]::createNameValueNodes_4($document, [TransformTemplateCustomizerData]::NAME, $viewName, [TransformTemplateCustomizerUtil]::getInstance_0().getPageNameHack_2($viewName, $this.getWeblisketSession_0().getStoreName_0()))
                $node.appendChild_1($viewNameNode)
            }
            return $node
        } catch {
            $jcaughtN72981 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72981, [Exception])) {
                $e = $jcaughtN72981
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            return $null
            } else {
                throw $jcaughtN72981
            }
        }
        return $null
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN74287 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74287, [Exception])) {
                $e = $jcaughtN74287
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN74287
            }
        }
        return $null
    }
}


