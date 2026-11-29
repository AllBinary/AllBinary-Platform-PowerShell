# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture

class ProcessingFrameIndexFactory : JObject {
    static [object] $currentFrame = 0L

    [void] initFields_ProcessingFrameIndexFactory() {
    }
    [object] jinit_ProcessingFrameIndexFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ProcessingFrameIndexFactory()
        return $this
    }
    static [object] next_0() {
        return ([ProcessingFrameIndexFactory]::currentFrame++)
        return $null
    }
}


