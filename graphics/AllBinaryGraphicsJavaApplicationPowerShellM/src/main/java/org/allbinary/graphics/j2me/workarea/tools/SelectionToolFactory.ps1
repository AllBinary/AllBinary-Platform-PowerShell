# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class SelectionToolFactory : JObject {
    static [string] $jinterfaces = ' GraphicsItemInterfaceFactoryInterface '

    [void] initFields_SelectionToolFactory() {
    }

    [object] jinit_SelectionToolFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SelectionToolFactory()
        return $this
    }
    [object] getInstance_1($canvasJPanel) {
        return [SelectionTool]::new().jinit_SelectionTool_1($canvasJPanel)
        return $null
    }
}


