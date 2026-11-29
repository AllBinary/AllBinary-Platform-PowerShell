# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageUnifierProperties : JObject {
    [object] $rows = $null
    [object] $columns = $null
    [object] $imageUnifierCell = $null

    [void] initFields_ImageUnifierProperties() {
    }
    [object] jinit_ImageUnifierProperties_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageUnifierProperties()
        return $this
    }
    [object] getWidth_0() {
        return [JR]::imul($this.getColumns_0().intValue_0(), $this.getImageUnifierCell_0().getWidth_0().intValue_0())
        return $null
    }
    [object] getHeight_0() {
        return [JR]::imul($this.getRows_0().intValue_0(), $this.getImageUnifierCell_0().getHeight_0().intValue_0())
        return $null
    }
    [object] getRows_0() {
        return $this.rows
        return $null
    }
    [void] setRows_1($rows_l) {
        $this.rows = $rows_l
    }
    [object] getColumns_0() {
        return $this.columns
        return $null
    }
    [void] setColumns_1($columns_l) {
        $this.columns = $columns_l
    }
    [object] getImageUnifierCell_0() {
        return $this.imageUnifierCell
        return $null
    }
    [void] setImageUnifierCell_1($imageUnifierCell_l) {
        $this.imageUnifierCell = $imageUnifierCell_l
    }
}


