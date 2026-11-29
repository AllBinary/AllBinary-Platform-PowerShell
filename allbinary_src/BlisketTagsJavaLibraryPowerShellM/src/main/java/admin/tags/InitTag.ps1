# Generated Code Do Not Modify
# package admin.tags

class InitTag : TableTag {

    [void] initFields_InitTag() {
    }
    [object] jinit_InitTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_InitTag()
        $this.setTagHelperFactory_1([InitHelperFactory]::new().jinit_InitHelperFactory_0())
        $this.setTagRequestHelperFactory_1([InitHelperFactory]::new().jinit_InitHelperFactory_0())
        return $this
    }
}


