# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType

class InterfaceUtil : JObject {

    [void] initFields_InterfaceUtil() {
    }
    [object] jinit_InterfaceUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_InterfaceUtil()
        return $this
    }
    static [object] viewAll_2($myClass, $lineBreak) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $interfaces = $myClass.getInterfaces_0()
        $stringBuffer.append_1($lineBreak)
        $stringBuffer.append_1('Interfaces: ')
        $stringBuffer.append_1($lineBreak)
        $index = 0
        for (; ($index -lt $interfaces.Length); $index++) {
            $stringBuffer.append_1('Interface: ')
            $stringBuffer.append_1($interfaces[$index].getName_0())
            $stringBuffer.append_1($lineBreak)
        }
        return $stringBuffer.toString_0()
        return $null
    }
    static [object] getClass_2($interfaceName, $interfaces) {
        if ((((-not [JR]::isNull($interfaceName)) -and (-not [JR]::isNull($interfaces))) -and ($interfaces.Length -gt 0))) {
            $index = 0
            for (; ($index -lt $interfaces.Length); $index++) {
                if (($interfaces[$index].getName_0().indexOf_1($interfaceName) -ge 0)) {
                    return $interfaces[$index]
                }
            }
        }
        return $null
        return $null
    }
    static [object] isImplemented_2([object]$clazz, [object]$anyType) {
        $classes = [JR]::getClass($anyType).getInterfaces_0()
        $index = 0
        for (; ($index -lt $classes.Length); $index++) {
            if (($clazz.getName_0().compareTo_1($classes[$index].getName_0()) -eq 0)) {
                return $true
            }
        }
        return $false
        return $null
    }
    static [object] isImplemented_2([string]$className, [object]$anyType) {
        $classes = [JR]::getClass($anyType).getInterfaces_0()
        $index = 0
        for (; ($index -lt $classes.Length); $index++) {
            if (($classes[$index].getName_0().indexOf_1($className) -eq 0)) {
                return $true
            }
        }
        return $false
        return $null
    }
    static [object] isImplementedView_2($clazz, $anyType) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $classes = [JR]::getClass($anyType).getInterfaces_0()
        $stringBuffer.append_1("isImplementedView: `n")
        $index = 0
        for (; ($index -lt $classes.Length); $index++) {
            $stringBuffer.append_1($clazz.getName_0())
            $stringBuffer.append_1(' should be = ')
            $stringBuffer.append_1($classes[$index].getName_0())
            $stringBuffer.append_1($classes[$index].getName_0())
            $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


