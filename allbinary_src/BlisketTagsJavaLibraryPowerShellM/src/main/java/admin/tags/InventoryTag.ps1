# Generated Code Do Not Modify
# package admin.tags

class InventoryTag : TableTag {
    [object] $storeName = $null

    [void] initFields_InventoryTag() {
    }
    [object] jinit_InventoryTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_InventoryTag()
        $this.setTagHelperFactory_1([InventoryHelperFactory]::new().jinit_InventoryHelperFactory_0())
        $this.setTagRequestHelperFactory_1([InventoryRequestHelperFactory]::new().jinit_InventoryRequestHelperFactory_0())
        return $this
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    if ((((($this.getCommand_0().compareTo_1([GLOBALS2]::BACKUP) -ne 0) -and ($this.getCommand_0().compareTo_1([GLOBALS2]::RESTORE) -ne 0)) -and ($this.getCommand_0().compareTo_1($this.commonStrings.CREATE) -ne 0)) -and ($this.getCommand_0().compareTo_1($this.commonStrings.DROP) -ne 0))) {
                        $parentTag = $this.getParent_0()
                        [ParentInventoryTagHelper]::getInstance_0().isValid_2($this, $parentTag)
                        $this.getPropertiesHashMap_0().put_2([AbTagData]::PARENT, $parentTag)
                        $this.getPropertiesHashMap_0().put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
                    }
                    return ([TableTag]$this).doStartTag_0()
                }
            }
            return [JR]::getStatic([InventoryTag], 'SKIP_BODY')
        } catch {
            $jcaughtN68680 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68680, [Exception])) {
                $e = $jcaughtN68680
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([InventoryTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN68680
            }
        }
        return $null
    }
}


