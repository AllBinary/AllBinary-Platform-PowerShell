# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class BaseTouchInput : JObject {
    [object] $commonStrings = $null
    [object] $basicArrayListUtil = $null

    [void] initFields_BaseTouchInput() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
    }
    [object] jinit_BaseTouchInput_0() {
        $this.jinit_JObject_0()
        $this.initFields_BaseTouchInput()
        return $this
    }
    [object] getList_0() {
        return $this.basicArrayListUtil.getImmutableInstance_0()
        return $null
    }
    [object] toString_0() {
        return [JR]::getClass($this).getName_0()
        return $null
    }
}


