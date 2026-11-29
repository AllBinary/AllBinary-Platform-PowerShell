# Generated Code Do Not Modify
# package org.allbinary.game.layer

class LayerCaptionResources : JObject {
    [object] $RESOURCE = $null
    static [object] $instance = $null

    static LayerCaptionResources() {
        [LayerCaptionResources]::instance = [LayerCaptionResources]::new().jinit_LayerCaptionResources_0()
    }

    [void] initFields_LayerCaptionResources() {
        $this.RESOURCE = '/unit_message_bubbled_box.png'
    }
    static [object] getInstance_0() {
        return [LayerCaptionResources]::instance
        return $null
    }
    [object] jinit_LayerCaptionResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_LayerCaptionResources()
        return $this
    }
}


