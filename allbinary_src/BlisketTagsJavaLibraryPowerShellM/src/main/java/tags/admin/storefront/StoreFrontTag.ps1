# Generated Code Do Not Modify
# package tags.admin.storefront

class StoreFrontTag : StoreValidationTransformTag {

    [void] initFields_StoreFrontTag() {
    }
    [object] jinit_StoreFrontTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_StoreFrontTag()
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0)) {
                    $this.setName_1('Add Validation StoreFront View')
                    $this.setObjectFile_1('views.admin.storefront.AddValidationStoreFrontView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('View not implemented'))
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::EDIT) -eq 0)) {
                    $this.setName_1('Edit Validation StoreFront View')
                    $this.setObjectFile_1('views.admin.storefront.EditValidationStoreFrontView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.UPDATE) -eq 0)) {
                    $this.setName_1('Update Validation StoreFront View')
                    $this.setObjectFile_1('views.admin.storefront.UpdateValidationStoreFrontView')
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                    $this.setName_1('Delete Validation StoreFront View')
                    $this.setObjectFile_1('views.admin.storefront.DeleteValidationStoreFrontView')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::BACKUP) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('View not implemented'))
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::RESTORE) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('View not implemented'))
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DROP) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('View not implemented'))
                } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.CREATE) -eq 0)) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('View not implemented'))
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67436 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67436, [LicensingException])) {
                $e = $jcaughtN67436
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreFrontTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN67436, [Exception])) {
                $e = $jcaughtN67436
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreFrontTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67436
            }
        }
        return $null
    }
}


