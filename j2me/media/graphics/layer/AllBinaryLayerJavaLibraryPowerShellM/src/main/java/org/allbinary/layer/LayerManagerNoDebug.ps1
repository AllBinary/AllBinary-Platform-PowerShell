# Generated Code Do Not Modify
# package org.allbinary.layer

class LayerManagerNoDebug : LayerManagerLoggingBase {
    static [object] $instance = $null

    static LayerManagerNoDebug() {
        [LayerManagerNoDebug]::instance = [LayerManagerNoDebug]::new().jinit_LayerManagerNoDebug_0()
    }

    [void] initFields_LayerManagerNoDebug() {
    }

    [object] jinit_LayerManagerNoDebug_0() {
        $this.jinit_LayerManagerLoggingBase_0()
        $this.initFields_LayerManagerNoDebug()
        return $this
    }
    static [object] getInstance_0() {
        return [LayerManagerNoDebug]::instance
        return $null
    }
}


