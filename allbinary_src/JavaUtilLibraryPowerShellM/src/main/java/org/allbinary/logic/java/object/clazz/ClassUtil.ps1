# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType.clazz

class ClassUtil : JObject {

    [void] initFields_ClassUtil() {
    }
    [object] jinit_ClassUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ClassUtil()
        return $this
    }
    static [object] viewAll_2([object]$anyType, [string]$lineBreak) {
        if ((-not [JR]::isNull($anyType))) {
            return [ClassUtil]::viewAll_2([JR]::getClass($anyType), $lineBreak)
        } else {
            return 'Object Null'
        }
        return $null
    }
    static [object] viewAll_2([object]$myClass, [string]$lineBreak) {
        if ((-not [JR]::isNull($myClass))) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $classes = $myClass.getClasses_0()
            $stringBuffer.append_1($lineBreak)
            $stringBuffer.append_1('Class: ')
            $stringBuffer.append_1($myClass.getName_0())
            $stringBuffer.append_1(' uses ')
            $stringBuffer.appendint_1($classes.Length)
            $stringBuffer.append_1(' other classes')
            $stringBuffer.append_1($lineBreak)
            $stringBuffer.append_1($lineBreak)
            $stringBuffer.append_1('Classes: ')
            $stringBuffer.append_1($lineBreak)
            $index = 0
            for (; ($index -lt $classes.Length); $index++) {
                $stringBuffer.append_1('Class: ')
                $stringBuffer.append_1($classes[$index].getName_0())
                $stringBuffer.append_1($lineBreak)
            }
            $stringBuffer.append_1([InterfaceUtil]::viewAll_2($myClass, $lineBreak))
            $stringBuffer.append_1($lineBreak)
            $stringBuffer.append_1([ConstructorUtil]::viewAll_2($myClass, $lineBreak))
            $stringBuffer.append_1($lineBreak)
            $stringBuffer.append_1([MethodUtil]::viewAll_2($myClass, $lineBreak))
            return $stringBuffer.toString_0()
        } else {
            return 'Class Null'
        }
        return $null
    }
}


