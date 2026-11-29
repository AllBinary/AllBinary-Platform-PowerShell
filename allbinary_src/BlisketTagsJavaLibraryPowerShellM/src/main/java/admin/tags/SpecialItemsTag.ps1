# Generated Code Do Not Modify
# package admin.tags

class SpecialItemsTag : TableTag {

    [void] initFields_SpecialItemsTag() {
    }
    [object] jinit_SpecialItemsTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_SpecialItemsTag()
        $this.setTagHelperFactory_1([SpecialItemsHelperFactory]::new().jinit_SpecialItemsHelperFactory_0())
        $this.setTagRequestHelperFactory_1([SpecialItemsRequestHelperFactory]::new().jinit_SpecialItemsRequestHelperFactory_0())
        return $this
    }
}


