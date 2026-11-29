# Generated Code Do Not Modify
# package views.generic.inventory

class InventorySearchProductUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $ITEM_NOT_FOUND = $null
    static [object] $instance = $null

    static InventorySearchProductUtil() {
        [InventorySearchProductUtil]::instance = [InventorySearchProductUtil]::new().jinit_InventorySearchProductUtil_0()
    }

    [void] initFields_InventorySearchProductUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.ITEM_NOT_FOUND = 'Item Not Found.'
    }

    [object] jinit_InventorySearchProductUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventorySearchProductUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [InventorySearchProductUtil]::instance
        return $null
    }
    [object] getProduct_3($abeClientInformation, $searchRequest, $product) {
        try {
            $inventoryEntityInterface = [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0()
            $itemInterface = $inventoryEntityInterface.getItem_1($product)
            if ((-not [JR]::isNull($itemInterface))) {
                $viewDocumentInterface = [TransformStoreDocumentFactory]::getInstance_1($searchRequest)
                $viewDocumentInterface.getBaseNode_0().appendChild_1([BasicItemView]::new().jinit_BasicItemView_2($itemInterface, [BasicArrayListD]::new().jinit_BasicArrayListD_0()).toXmlNode_1($viewDocumentInterface.getDoc_0()))
                $success = [XmlDocumentHelper]::toString_1($viewDocumentInterface.getDoc_0())
                $outputStr = [StoreTransformer]::new().jinit_StoreTransformer_2($abeClientInformation, [TransformInfoHttpSearch]::new().jinit_TransformInfoHttpSearch_1($searchRequest)).translate_1($success)
                return $outputStr
            } else {
                return $this.ITEM_NOT_FOUND
            }
        } catch {
            $jcaughtN75707 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75707, [Exception])) {
                $e = $jcaughtN75707
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'getProduct', $e)
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Failed to getProduct'))
            } else {
                throw $jcaughtN75707
            }
        }
        return $null
    }
}


