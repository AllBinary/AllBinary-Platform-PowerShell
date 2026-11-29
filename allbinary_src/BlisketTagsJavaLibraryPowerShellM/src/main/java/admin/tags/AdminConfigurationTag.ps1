# Generated Code Do Not Modify
# package admin.tags

class AdminConfigurationTag : TableTag {

    [void] initFields_AdminConfigurationTag() {
    }
    [object] jinit_AdminConfigurationTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_AdminConfigurationTag()
        $this.setTagHelperFactory_1([AdminConfigurationHelperFactory]::new().jinit_AdminConfigurationHelperFactory_0())
        $this.setTagRequestHelperFactory_1([AdminConfigurationRequestHelperFactory]::new().jinit_AdminConfigurationRequestHelperFactory_0())
        return $this
    }
}


