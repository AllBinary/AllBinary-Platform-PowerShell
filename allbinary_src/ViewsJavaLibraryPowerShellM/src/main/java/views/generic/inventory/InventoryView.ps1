# Generated Code Do Not Modify
# package views.generic.inventory

class InventoryView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null

    [void] initFields_InventoryView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InventoryView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_InventoryView()
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('Starting', $this, 'toXmlNode')
            }
            $inventoryEntityInterface = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
            $inventoryNode = $document.createElement_1([InventoryData]::INVENTORY)
            $itemVector = $inventoryEntityInterface.getItems_1([StoreFrontFactory]::getInstance_1($this.getTransformInfoInterface_0().getStoreName_0()))
            $inventoryNode.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [SearchData]::TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, $itemVector.size_0().toString_0()))
            $size = $itemVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $itemInterface = $itemVector.get_1($index)
                if ((-not [JR]::isNull($itemInterface))) {
                    $node = [BasicItemView]::new().jinit_BasicItemView_2($itemInterface, [BasicArrayListD]::new().jinit_BasicArrayListD_0()).toXmlNode_1($document)
                    $inventoryNode.appendChild_1($node)
                } else {
                    $this.logUtil.putF_3('Inventory', $this, 'toXmlNode')
                }
            }
            return $inventoryNode
        } catch {
            $jcaughtN75539 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75539, [Exception])) {
                $e = $jcaughtN75539
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN75539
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
            $jcaughtN76620 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76620, [Exception])) {
                $e = $jcaughtN76620
            $error_ = 'Failed to view Inventory'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN76620
            }
        }
        return $null
    }
}


