# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class ABCustomImageItem : ABCustomItem {
    [object] $yOffset = 0

    [void] initFields_ABCustomImageItem() {
        $this.yOffset = 0
    }
    [object] jinit_ABCustomImageItem_6($label, $image_l, $layout_l, $altText, $basicColor, $yOffset_l) {
        $this.jinit_ABCustomItem_3($label, $basicColor, $basicColor)
        $this.initFields_ABCustomImageItem()
        return $this
    }
    [object] getImage_0() {
        return [NullImage]::NULL_IMAGE
        return $null
    }
}


