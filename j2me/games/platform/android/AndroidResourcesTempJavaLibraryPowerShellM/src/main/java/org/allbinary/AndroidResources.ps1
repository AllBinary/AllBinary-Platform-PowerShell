# Generated Code Do Not Modify
# package org.allbinary

class AndroidResources : JObject {
    [object] $drawable = $null
    [object] $id = $null
    [object] $layout = $null
    [object] $raw = $null
    [object] $string = $null
    static [object] $instance = $null

    static AndroidResources() {
        [AndroidResources]::instance = [AndroidResources]::new().jinit_AndroidResources_0()
    }

    [void] initFields_AndroidResources() {
        $this.drawable = [R_drawable]::new().jinit_R_drawable_0()
        $this.id = [R_id]::new().jinit_R_id_0()
        $this.layout = [R_layout]::new().jinit_R_layout_0()
        $this.raw = [R_raw]::new().jinit_R_raw_0()
        $this.string = [R_string]::new().jinit_R_string_0()
    }

    [object] jinit_AndroidResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidResources()
        return $this
    }
    static [object] getInstance_0() {
        return [AndroidResources]::instance
        return $null
    }
}


