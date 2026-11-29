# Generated Code Do Not Modify
# package org.allbinary.graphics

class RendererStateFactory : JObject {
    [object] $loaded = $false
    [object] $surfaceChanged = $false
    static [object] $instance = $null

    static RendererStateFactory() {
        [RendererStateFactory]::instance = [RendererStateFactory]::new().jinit_RendererStateFactory_0()
    }

    [void] initFields_RendererStateFactory() {
        $this.loaded = $false
        $this.surfaceChanged = $false
    }

    [object] jinit_RendererStateFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RendererStateFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [RendererStateFactory]::instance
        return $null
    }
    [void] setLoaded_1($loaded_l) {
        $this.loaded = $loaded_l
    }
    [object] isLoaded_0() {
        return $this.loaded
        return $null
    }
    [void] setSurfaceChanged_1($initialized) {
        $this.surfaceChanged = $initialized
    }
    [object] isSurfaceChanged_0() {
        return $this.surfaceChanged
        return $null
    }
}


