# Generated Code Do Not Modify
# package views.generic.inventory

class InventoryColumnUtil : JObject {
    [object] $logUtil = $null
    [object] $basicItemData = $null
    static [object] $instance = $null

    static InventoryColumnUtil() {
        [InventoryColumnUtil]::instance = [InventoryColumnUtil]::new().jinit_InventoryColumnUtil_0()
    }

    [void] initFields_InventoryColumnUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }

    [object] jinit_InventoryColumnUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventoryColumnUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [InventoryColumnUtil]::instance
        return $null
    }
    [object] getColumnWhereLike_3($inventoryEntity, $category, $column) {
        $this.logUtil.putF_3(('Start Category: ' + $category), $this, 'getKeywords')
        $keywords = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vectorOfHashMaps = $inventoryEntity.getAllRows_0()
        $size = $vectorOfHashMaps.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $hashMap = $vectorOfHashMaps.get_1($index)
            $categoryName = $hashMap.get_1($this.basicItemData.CATEGORY)
            if (((-not [StringValidationUtil]::getInstance_0().isEmpty_1($categoryName)) -and $categoryName.startsWith_1($category))) {
                $keywords.add_1($hashMap.get_1($column))
            }
        }
        return $keywords
        return $null
    }
}


