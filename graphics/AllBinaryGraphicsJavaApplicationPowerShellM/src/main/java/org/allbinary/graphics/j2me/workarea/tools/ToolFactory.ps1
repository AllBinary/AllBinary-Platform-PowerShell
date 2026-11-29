# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class ToolFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $selectedTool = $null
    [object] $tool = $null
    [object] $SELECTED_LABEL = $null
    static [object] $instance = $null

    static ToolFactory() {
        [ToolFactory]::instance = [ToolFactory]::new().jinit_ToolFactory_0()
    }

    [void] initFields_ToolFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.selectedTool = $null
        $this.tool = $null
        $this.SELECTED_LABEL = 'Selected: '
    }

    [object] jinit_ToolFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ToolFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ToolFactory]::instance
        return $null
    }
    [void] setSelectedTool_1($tool_l) {
        try {
            [StatusFactory]::getInstance_0().setStatus_1(($this.SELECTED_LABEL + $tool_l))
            $this.tool = $tool_l
        } catch {
            $jcaughtN67921 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67921, [Exception])) {
                $e = $jcaughtN67921
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setSelectionTool', $e)
            } else {
                throw $jcaughtN67921
            }
        }
    }
    [object] getSelectedToolFactory_0() {
        [StatusFactory]::getInstance_0().setStatus_1(('Tool In Use: ' + $this.tool))
        if ((-not [JR]::isNull($this.tool))) {
            $this.selectedTool = [GraphicItemFactory]::getInstance_0().getInstance_1($this.tool)
            $this.logUtil.putF_3(('New Tool: ' + [JR]::str($this.selectedTool)), $this, 'getSelectedToolFactory')
            return $this.selectedTool
        } else {
            return $null
        }
        return $null
    }
}


