# Generated Code Do Not Modify
# package admin.tags

class LogTag : TableTag {

    [void] initFields_LogTag() {
    }
    [object] jinit_LogTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_LogTag()
        $this.setTagHelperFactory_1([LogHelperFactory]::new().jinit_LogHelperFactory_0())
        $this.setTagRequestHelperFactory_1([LogHelperFactory]::new().jinit_LogHelperFactory_0())
        return $this
    }
}


