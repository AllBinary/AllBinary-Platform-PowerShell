# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.renderer

class AllBinaryRendererBase3 : JObject {
    [object] $list = $null

    [void] initFields_AllBinaryRendererBase3() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_AllBinaryRendererBase3_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryRendererBase3()
        return $this
    }
    [void] update_1($gl) {
        while (($this.list.size_0() -gt 0)) {
            $openGLESImage = $this.list.removeAt_1(0)
            if ((-not [JR]::isNull($openGLESImage))) {
                $openGLESImage.set_1($gl)
            }
        }
    }
    [void] add_1($image) {
        $this.list.add_1($image)
    }
}


