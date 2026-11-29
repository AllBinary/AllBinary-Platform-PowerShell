# Generated Code Do Not Modify
# package admin.taghelpers

class InventoryRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $itemInterface = $null

    [void] initFields_InventoryRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_InventoryRequestHelper_2($propertiesHashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_InventoryRequestHelper()
        $inventoryTag = $propertiesHashMap.get_1([AbTagData]::PARENT)
        $itemView = [InventoryItemViewParentTagHelper]::getInstance_0().getInventoryItemView_1($inventoryTag)
        $this.itemInterface = $itemView.getItemInterface_0()
        return $this
    }
    [object] insert_0() {
        try {
            $dataMappingInterface = $this.getItemInterface_0()
            $values = $dataMappingInterface.toVector_0()
            [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().insert_1($values)
            $success = 'Successfully Added Product'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN71943 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71943, [Exception])) {
                $e = $jcaughtN71943
            $error_ = 'Failed to add item to Inventory'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insert()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71943
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $dataMappingInterface = $this.getItemInterface_0()
            $id = $dataMappingInterface.getKey_0()
            [InventoryEntityFactory]::getInstance_0().getInventoryEntityInstance_0().deleteWhere_2($this.basicItemData.ID, $id)
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Successfully Removed the item with ')
            $stringBuffer.append_1($this.basicItemData.ID)
            $stringBuffer.append_1('=')
            $stringBuffer.append_1($id)
            $stringBuffer.append_1(' from to the Inventory table')
            $success = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.tagStrings.DO_START_TAG)
            }
            return $success
        } catch {
            $jcaughtN72477 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72477, [Exception])) {
                $e = $jcaughtN72477
            $error_ = 'Failed to remove item with from Inventory'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.tagStrings.DO_START_TAG, $e)
            }
            return $error_
            } else {
                throw $jcaughtN72477
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $this.delete_0()
            $this.insert_0()
            $success = 'Item Successfully Updated'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN73254 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73254, [Exception])) {
                $e = $jcaughtN73254
            $error_ = 'Failed To Update Item'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73254
            }
        }
        return $null
    }
    [object] getItemInterface_0() {
        return $this.itemInterface
        return $null
    }
}


