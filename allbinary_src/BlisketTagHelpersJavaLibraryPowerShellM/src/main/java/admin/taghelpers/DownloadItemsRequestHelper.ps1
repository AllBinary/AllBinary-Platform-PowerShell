# Generated Code Do Not Modify
# package admin.taghelpers

class DownloadItemsRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $downloadableItem = $null

    [void] initFields_DownloadItemsRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_DownloadItemsRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_DownloadItemsRequestHelper()
        $inventoryTag = $hashMap.get_1([AbTagData]::PARENT)
        $inventoryItemViewParentTagHelper = [InventoryItemViewParentTagHelper]::getInstance_0()
        $downloadableInventoryItemView = $inventoryItemViewParentTagHelper.getDownloadableInventoryItemView_1($inventoryTag)
        $this.downloadableItem = $downloadableInventoryItemView.getDownloadableItem_0()
        return $this
    }
    [object] insert_0() {
        try {
            $vector = $this.downloadableItem.toVector_0()
            [DownloadItemsEntityFactory]::getInstance_0().getDownloadItemsEntityInstance_0().insert_1($vector)
            $success = (('Successfully inserted ' + $this.downloadableItem.getId_0()) + ' into downloaditems table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN71834 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71834, [Exception])) {
                $e = $jcaughtN71834
            $error_ = (('Failed to insert ' + $this.downloadableItem.getId_0()) + ' into downloaditems table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'inserts()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71834
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            [DownloadItemsEntityFactory]::getInstance_0().getDownloadItemsEntityInstance_0().delete_1($this.downloadableItem.getId_0())
            $success = 'Successfully deleted'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN72376 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72376, [Exception])) {
                $e = $jcaughtN72376
            $error_ = 'Failed to delete'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72376
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Update Successful'
            $values = $this.downloadableItem.toHashMap_0()
            [DownloadItemsEntityFactory]::getInstance_0().getDownloadItemsEntityInstance_0().update_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3((($this.downloadableItem.getId_0() + [CommonSeps]::getInstance_0().SPACE) + $success), $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN72817 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72817, [Exception])) {
                $e = $jcaughtN72817
            $error_ = ('Failed to update: ' + $this.downloadableItem.getId_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72817
            }
        }
        return $null
    }
}


