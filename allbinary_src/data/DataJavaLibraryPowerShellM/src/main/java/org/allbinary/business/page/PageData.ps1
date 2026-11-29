# Generated Code Do Not Modify
# package org.allbinary.business.page

class PageData : JObject {
    [object] $NAME = $null
    static [object] $instance = $null

    static PageData() {
        [PageData]::instance = [PageData]::new().jinit_PageData_0()
    }

    [void] initFields_PageData() {
        $this.NAME = 'PAGE_NAME'
    }
    static [object] getInstance_0() {
        return [PageData]::instance
        return $null
    }
    [object] jinit_PageData_0() {
        $this.jinit_JObject_0()
        $this.initFields_PageData()
        return $this
    }
}


