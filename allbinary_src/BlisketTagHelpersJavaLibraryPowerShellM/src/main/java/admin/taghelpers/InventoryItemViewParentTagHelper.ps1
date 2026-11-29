# Generated Code Do Not Modify
# package admin.taghelpers

class InventoryItemViewParentTagHelper : JObject {
    static [object] $instance = $null

    static InventoryItemViewParentTagHelper() {
        [InventoryItemViewParentTagHelper]::instance = [InventoryItemViewParentTagHelper]::new().jinit_InventoryItemViewParentTagHelper_0()
    }

    [void] initFields_InventoryItemViewParentTagHelper() {
    }

    [object] jinit_InventoryItemViewParentTagHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_InventoryItemViewParentTagHelper()
        return $this
    }
    static [object] getInstance_0() {
        return [InventoryItemViewParentTagHelper]::instance
        return $null
    }
    [object] getInventoryItemView_1($inventoryTag) {
        if ((-not [JR]::isNull($inventoryTag))) {
            $this.checkForValidationViewHelper_1($inventoryTag.getHelper_0())
            $validationViewHelper = $inventoryTag.getHelper_0()
            $viewObject = $validationViewHelper.getViewObject_0()
            if (($viewObject.getTypeId_0() -ne [InventoryItemView]::TYPE_ID)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Must have ')
                $stringBuffer.append_1('InventoryItemView and not: ')
                $stringBuffer.append_1([JR]::getClass($inventoryTag.getHelper_0()).getName_0())
                throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringBuffer.toString_0()))
            }
            return $viewObject
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Must have parent tag.'))
        }
        return $null
    }
    [object] getDownloadableInventoryItemView_1($inventoryTag) {
        if ((-not [JR]::isNull($inventoryTag))) {
            $this.checkForValidationViewHelper_1($inventoryTag.getHelper_0())
            $validationViewHelper = $inventoryTag.getHelper_0()
            $viewObject = $validationViewHelper.getViewObject_0()
            if (($viewObject.getTypeId_0() -ne [DownloadableInventoryItemView]::TYPE_ID)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Must have ')
                $stringBuffer.append_1('DownloadableInventoryItemView and not: ')
                $stringBuffer.append_1([JR]::getClass($inventoryTag.getHelper_0()).getName_0())
                throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringBuffer.toString_0()))
            }
            return $viewObject
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Must have parent tag.'))
        }
        return $null
    }
    [object] getRequestMapInterface_1($inventoryTag) {
        if ((-not [JR]::isNull($inventoryTag))) {
            $this.checkForValidationViewHelper_1($inventoryTag.getHelper_0())
            $validationViewHelper = $inventoryTag.getHelper_0()
            $viewObject = $validationViewHelper.getViewObject_0()
            if ((($viewObject.getTypeId_0() -ne [InventoryItemView]::TYPE_ID) -and ($viewObject.getTypeId_0() -ne [DownloadableInventoryItemView]::TYPE_ID))) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Must have ')
                $stringBuffer.append_1('specific TYPE_ID and not: ')
                $stringBuffer.append_1([JR]::getClass($inventoryTag.getHelper_0()).getName_0())
                throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringBuffer.toString_0()))
            }
            return $viewObject
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Must have parent tag.'))
        }
        return $null
    }
    [void] checkForValidationViewHelper_1($helperObject) {
        if ((-not ([JR]::instanceOf($helperObject, [ValidationViewHelper])))) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Must have ')
            $stringBuffer.append_1('ValidationViewHelper')
            $stringBuffer.append_1('and not: ')
            $stringBuffer.append_1([JR]::getClass($helperObject).getName_0())
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringBuffer.toString_0()))
        }
    }
}


