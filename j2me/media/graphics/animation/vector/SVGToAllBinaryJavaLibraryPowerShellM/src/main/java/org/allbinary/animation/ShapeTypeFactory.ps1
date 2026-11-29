# Generated Code Do Not Modify
# package org.allbinary.animation

class ShapeTypeFactory : JObject {
    [object] $KEY_LINE = $null
    [object] $KEY_CIRCLE = $null
    [object] $KEY_RECTANGLE = $null
    [object] $KEY_RECT = $null
    [object] $LINE = $null
    [object] $CIRCLE = $null
    [object] $RECTANGLE = $null
    static [object] $instance = $null

    static ShapeTypeFactory() {
        [ShapeTypeFactory]::instance = [ShapeTypeFactory]::new().jinit_ShapeTypeFactory_0()
    }

    [void] initFields_ShapeTypeFactory() {
        $this.KEY_LINE = 'line'
        $this.KEY_CIRCLE = 'circle'
        $this.KEY_RECTANGLE = 'rectangle'
        $this.KEY_RECT = 'rect'
    }
    static [object] getInstance_0() {
        return [ShapeTypeFactory]::instance
        return $null
    }
    [object] jinit_ShapeTypeFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ShapeTypeFactory()
        $this.LINE = [ShapeType]::new().jinit_ShapeType_1($this.KEY_LINE)
        $this.CIRCLE = [ShapeType]::new().jinit_ShapeType_1($this.KEY_CIRCLE)
        $this.RECTANGLE = [ShapeType]::new().jinit_ShapeType_1($this.KEY_RECTANGLE)
        return $this
    }
}


