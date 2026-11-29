# Generated Code Do Not Modify
# package admin.tags

class CustomItemsTag : TableTag {

    [void] initFields_CustomItemsTag() {
    }
    [object] jinit_CustomItemsTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_CustomItemsTag()
        $this.setTagHelperFactory_1([CustomItemsHelperFactory]::new().jinit_CustomItemsHelperFactory_0())
        $this.setTagRequestHelperFactory_1([CustomItemsRequestHelperFactory]::new().jinit_CustomItemsRequestHelperFactory_0())
        return $this
    }
}


