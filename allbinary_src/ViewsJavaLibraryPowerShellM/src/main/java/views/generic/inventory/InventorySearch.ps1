# Generated Code Do Not Modify
# package views.generic.inventory

class InventorySearch : JObject {
    static [string] $jinterfaces = ' InventoryViewSearchInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $basicItemData = $null
    [object] $searchRequest = $null

    [void] initFields_InventorySearch() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_InventorySearch_1($searchRequest_l) {
        $this.jinit_JObject_0()
        $this.initFields_InventorySearch()
        $this.searchRequest = $searchRequest_l
        return $this
    }
    [object] searchSingleStaticPage_0() {
        try {
            $storeFront = $this.searchRequest.getStoreFront_0()
            $searchParams = $this.searchRequest.getParams_0()
            $columnValueHashMap = $searchParams.get_0()
            $file = [StaticPagesEntity]::new().jinit_StaticPagesEntity_0().getFile_2($storeFront.getName_0(), [Replace]::new().jinit_Replace_2('-', [CommonSeps]::getInstance_0().SPACE).all_1($columnValueHashMap.get_1($this.basicItemData.KEYWORDS)))
            if ([StringValidationUtil]::getInstance_0().isEmpty_1($file)) {
                return $null
            } else {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1($storeFront.getCurrentHostName_0())
                $stringBuffer.append_1($storeFront.getCurrentHostNamePath_0())
                $stringBuffer.append_1($storeFront.getStaticPath_0())
                $stringBuffer.append_1($file)
                $stringBuffer.append_1($this.searchRequest.getParams_0().getEndPage_0())
                $stringBuffer.append_1([AbPathData]::getInstance_0().EXTENSION_SEP)
                $stringBuffer.append_1([InputOutputTypeData]::getInstance_0().DEFAULT)
                $filePath = [Replace]::new().jinit_Replace_2([CommonSeps]::getInstance_0().SPACE, '%20').all_1($stringBuffer.toString_0())
                return $filePath
            }
        } catch {
            $jcaughtN74793 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74793, [Exception])) {
                $e = $jcaughtN74793
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'searchSingleStaticPage', $e)
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Failed retrieve Single Product Page Static'))
            } else {
                throw $jcaughtN74793
            }
        }
        return $null
    }
    [object] searchSingleDynamicPage_0() {
        try {
            $str = $this.search_0()
            return $str[$this.searchRequest.getParams_0().getStartPageInt_0().intValue_0()]
        } catch {
            $jcaughtN75827 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75827, [Exception])) {
                $e = $jcaughtN75827
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRODUCTSEARCHLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'searchSingleDynamicPage', $e)
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Failed retrieve Single Product Page Dynamically'))
            } else {
                throw $jcaughtN75827
            }
        }
        return $null
    }
    [object] search_0() {
        $abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
        $inventorySearchUtil = [InventorySearchUtil]::getInstance_0()
        $vector = $inventorySearchUtil.getBasicItemIdColumn_1($this.searchRequest)
        return $inventorySearchUtil.search_3($abeClientInformation, $this.searchRequest, $vector)
        return $null
    }
    [object] getProduct_1($product) {
        $abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
        return [InventorySearchProductUtil]::getInstance_0().getProduct_3($abeClientInformation, $this.searchRequest, $product)
        return $null
    }
}


