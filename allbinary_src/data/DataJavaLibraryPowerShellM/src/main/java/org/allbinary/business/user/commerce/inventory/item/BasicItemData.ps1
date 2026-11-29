# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item

class BasicItemData : JObject {
    [object] $ITEM = $null
    [object] $TOTAL = $null
    [object] $ID = $null
    [object] $NUMBER = $null
    [object] $INBASKETS = $null
    [object] $WEIGHT = $null
    [object] $NEWORUSED = $null
    [object] $SUMMARY = $null
    [object] $DISTRIBUTOR = $null
    [object] $IDUSEDBYDISTRIBUTOR = $null
    [object] $PRODUCEDBY = $null
    [object] $PRODUCTIONDATE = $null
    [object] $STARTPRODUCTIONDATE = $null
    [object] $DESCRIPTION = $null
    [object] $KEYWORDS = $null
    [object] $CATEGORY = $null
    [object] $TYPE = $null
    [object] $IMAGE = $null
    [object] $SMALLIMAGE = $null
    [object] $MEDIUMIMAGE = $null
    [object] $LARGEIMAGE = $null
    [object] $PRICE = $null
    [object] $COMMENT = $null
    [object] $CUSTOMS = $null
    [object] $DOWNLOADS = $null
    [object] $GROUPS = $null
    [object] $OPTIONS = $null
    [object] $PERMISSIONS = $null
    [object] $SPECIALS = $null
    static [object] $instance = $null

    static BasicItemData() {
        [BasicItemData]::instance = [BasicItemData]::new().jinit_BasicItemData_0()
    }

    [void] initFields_BasicItemData() {
        $this.ITEM = 'BASICITEM'
        $this.TOTAL = 'BASICITEM_TOTAL'
        $this.ID = 'BASICITEM_ID'
        $this.NUMBER = 'BASICITEM_NUMBER'
        $this.INBASKETS = 'BASICITEM_IN_BASKETS'
        $this.WEIGHT = 'BASICITEM_WEIGHT'
        $this.NEWORUSED = 'BASICITEM_NEW_OR_USED'
        $this.SUMMARY = 'BASICITEM_SUMMARY'
        $this.DISTRIBUTOR = 'BASICITEM_DISTRIBUTOR'
        $this.IDUSEDBYDISTRIBUTOR = 'BASICITEM_IDUSEDBYDISTRIBUTOR'
        $this.PRODUCEDBY = 'BASICITEM_PRODUCEDBY'
        $this.PRODUCTIONDATE = 'BASICITEM_PRODUCTIONDATE'
        $this.STARTPRODUCTIONDATE = 'BASICITEM_STARTPRODUCTIONDATE'
        $this.DESCRIPTION = 'BASICITEM_DESCRIPTION'
        $this.KEYWORDS = 'BASICITEM_KEYWORDS'
        $this.CATEGORY = 'BASICITEM_CATEGORY'
        $this.TYPE = 'BASICITEM_TYPE'
        $this.IMAGE = 'BASICITEM_IMG'
        $this.SMALLIMAGE = 'BASICITEM_SMALL_IMG'
        $this.MEDIUMIMAGE = 'BASICITEM_MEDIUM_IMG'
        $this.LARGEIMAGE = 'BASICITEM_LARGE_IMG'
        $this.PRICE = 'BASICITEM_PRICE'
        $this.COMMENT = 'BASICITEM_COMMENT'
        $this.CUSTOMS = 'BASICITEM_CUSTOMS'
        $this.DOWNLOADS = 'BASICITEM_DOWNLOADS'
        $this.GROUPS = 'BASICITEM_GROUPS'
        $this.OPTIONS = 'BASICITEM_OPTIONS'
        $this.PERMISSIONS = 'BASICITEM_PERMISSIONS'
        $this.SPECIALS = 'BASICITEM_SPECIALS'
    }

    [object] jinit_BasicItemData_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicItemData()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicItemData]::instance
        return $null
    }
}


