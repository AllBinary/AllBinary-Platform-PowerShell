# Generated Code Do Not Modify
# package admin.taghelpers

class StoreFrontHelper : TagHelper {
    [object] $storeFrontInterface = $null
    [object] $currentLocation = $null
    [object] $currentHomeLocation = $null

    [void] initFields_StoreFrontHelper() {
    }
    [object] jinit_StoreFrontHelper_2($hashMap, $pageContext) {
        $this.jinit_TagHelper_0()
        $this.initFields_StoreFrontHelper()
        $storeName = $hashMap.get_1([StoreFrontData]::getInstance_0().NAME)
        if ((-not [JR]::isNull($storeName))) {
            $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
            $this.currentLocation = [Replace]::new().jinit_Replace_2([CommonSeps]::getInstance_0().SPACE, '%20').all_1(($this.storeFrontInterface.getCurrentHostName_0() + $this.storeFrontInterface.getCurrentHostNamePath_0()))
            $this.currentHomeLocation = [Replace]::new().jinit_Replace_2([CommonSeps]::getInstance_0().SPACE, '%20').all_1(($this.storeFrontInterface.getCurrentHomeHostName_0() + $this.storeFrontInterface.getCurrentHomeHostNamePath_0()))
        } else {
            $stringUtil = [StringUtil]::getInstance_0()
            $this.storeFrontInterface = [StoreFront]::new().jinit_StoreFront_0()
            $this.currentLocation = $stringUtil.EMPTY_STRING
            $this.currentHomeLocation = $stringUtil.EMPTY_STRING
        }
        return $this
    }
    [object] getCurrentLocation_0() {
        return $this.currentLocation
        return $null
    }
    [object] getCurrentHomeLocation_0() {
        return $this.currentHomeLocation
        return $null
    }
}


