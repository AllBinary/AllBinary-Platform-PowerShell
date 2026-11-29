# Generated Code Do Not Modify
# package admin.tags

class UserTag : TableTag {
    [object] $role = $null
    [object] $enable = $null

    [void] initFields_UserTag() {
    }
    [object] jinit_UserTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_UserTag()
        $this.setTagHelperFactory_1([UserHelperFactory]::new().jinit_UserHelperFactory_0())
        $this.setTagRequestHelperFactory_1([UserHelperFactory]::new().jinit_UserHelperFactory_0())
        return $this
    }
    [void] setRole_1($value) {
        $this.role = $value
        $this.getPropertiesHashMap_0().put_2([UserRoleData]::NAME, $this.role)
    }
    [void] setEnable_1($value) {
        $this.enable = $value
        $this.getPropertiesHashMap_0().put_2([EntryData]::getInstance_0().ENABLE, $this.enable)
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                return ([TableTag]$this).doStartTag_0()
            }
            return [JR]::getStatic([UserTag], 'SKIP_BODY')
        } catch {
            $jcaughtN67539 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67539, [Exception])) {
                $e = $jcaughtN67539
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([UserTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67539
            }
        }
        return $null
    }
}


