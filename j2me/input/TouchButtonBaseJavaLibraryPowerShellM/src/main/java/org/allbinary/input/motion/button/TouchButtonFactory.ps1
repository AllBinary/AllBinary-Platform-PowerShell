# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonFactory : JObject {
    [object] $LIST_4 = $null
    [object] $list_0 = $null
    [object] $savedList = $null
    [object] $saved = $false
    static [object] $SINGLETON = $null

    static TouchButtonFactory() {
        [TouchButtonFactory]::SINGLETON = [TouchButtonFactory]::new().jinit_TouchButtonFactory_0()
    }

    [void] initFields_TouchButtonFactory() {
        $this.LIST_4 = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        $this.list_0 = $this.LIST_4
        $this.savedList = $this.LIST_4
        $this.saved = $false
    }
    static [object] getInstance_0() {
        return [TouchButtonFactory]::SINGLETON
        return $null
    }
    [object] jinit_TouchButtonFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchButtonFactory()
        return $this
    }
    [void] defaultList_0() {
        $this.list_0 = $this.LIST_4
        $this.toggle_2($false, $this.LIST_4)
    }
    [void] toggle_2($save, $list_l) {
        if ((-not [JR]::eq($list_l, [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()))) {
            $this.savedList = $list_l
            if ((-not $this.saved)) {
                $this.list_0 = $this.savedList
            }
        } else {
            if ($save) {
                if ((-not $this.saved)) {
                    $this.saved = $true
                    $this.savedList = $this.list_0
                    $this.list_0 = $this.LIST_4
                } else {
                }
            } else {
                $this.list_0 = $this.savedList
                $this.saved = $false
            }
        }
    }
    [void] setList_1($list_l) {
        if (([JR]::isNull($list_l))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Null List'))
        }
        $this.list_0 = $list_l
    }
    [object] getList_0() {
        return $this.list_0
        return $null
    }
}


