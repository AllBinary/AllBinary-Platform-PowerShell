# Generated Code Do Not Modify
# package org.allbinary.game.input

class AndroidNumberKeyToJ2MECanvasNumberKey : JObject {
    static [object] $androidtoJavaMicroEditionKeyMap = $null

    static AndroidNumberKeyToJ2MECanvasNumberKey() {
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap = [int[]]::new(17)
    }

    [void] initFields_AndroidNumberKeyToJ2MECanvasNumberKey() {
    }
    static [void] init_0() {
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_0] = [Canvas]::KEY_NUM0
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_1] = [Canvas]::KEY_NUM1
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_2] = [Canvas]::KEY_NUM2
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_3] = [Canvas]::KEY_NUM3
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_4] = [Canvas]::KEY_NUM4
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_5] = [Canvas]::KEY_NUM5
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_6] = [Canvas]::KEY_NUM6
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_7] = [Canvas]::KEY_NUM7
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_8] = [Canvas]::KEY_NUM8
        [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[[KeyEvent]::KEYCODE_9] = [Canvas]::KEY_NUM9
    }
    [object] jinit_AndroidNumberKeyToJ2MECanvasNumberKey_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidNumberKeyToJ2MECanvasNumberKey()
        return $this
    }
    static [object] getKey_1($key) {
        if (($key -lt [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap.Length)) {
            $value = [AndroidNumberKeyToJ2MECanvasNumberKey]::androidtoJavaMicroEditionKeyMap[$key]
            if (($value -ne 0)) {
                return $value
            }
        }
        return $key
        return $null
    }
}


