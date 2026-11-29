# Generated Code Do Not Modify
# package admin.tags

class DownloadItemsTag : TableTag {

    [void] initFields_DownloadItemsTag() {
    }
    [object] jinit_DownloadItemsTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_DownloadItemsTag()
        $this.setTagHelperFactory_1([DownloadItemsHelperFactory]::new().jinit_DownloadItemsHelperFactory_0())
        $this.setTagRequestHelperFactory_1([DownloadItemsRequestHelperFactory]::new().jinit_DownloadItemsRequestHelperFactory_0())
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    if ((((($this.getCommand_0().compareTo_1([GLOBALS2]::BACKUP) -ne 0) -and ($this.getCommand_0().compareTo_1([GLOBALS2]::RESTORE) -ne 0)) -and ($this.getCommand_0().compareTo_1($this.commonStrings.CREATE) -ne 0)) -and ($this.getCommand_0().compareTo_1($this.commonStrings.DROP) -ne 0))) {
                        $parentTag = $this.getParent_0()
                        [ParentInventoryTagHelper]::getInstance_0().isValid_2($this, $parentTag)
                        $this.getPropertiesHashMap_0().put_2([AbTagData]::PARENT, $parentTag)
                    }
                    return ([TableTag]$this).doStartTag_0()
                }
            }
            return [JR]::getStatic([DownloadItemsTag], 'SKIP_BODY')
        } catch {
            $jcaughtN68333 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68333, [Exception])) {
                $e = $jcaughtN68333
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([DownloadItemsTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN68333
            }
        }
        return $null
    }
}


