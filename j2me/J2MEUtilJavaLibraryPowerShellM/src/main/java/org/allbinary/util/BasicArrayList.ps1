# Generated Code Do Not Modify
# package org.allbinary.util

class BasicArrayList : JObject {
    [object] $arrayUtil = $null
    [object] $objectArray = $null
    [object] $currentIndex = 0
    static [object] $SIZE = ', Size: '

    [void] initFields_BasicArrayList() {
        $this.arrayUtil = [ArrayUtil]::getInstance_0()
        $this.currentIndex = 0
    }
    [object] jinit_BasicArrayList_1($objectArray_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicArrayList()
        $this.objectArray = $objectArray_l
        return $this
    }
    [void] addAt_2($index, $element) {
        if ((($index -gt $this.currentIndex) -or ($index -lt 0))) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([CommonLabels]::getInstance_0().INDEX_LABEL)
            $stringBuffer.appendint_1($index)
            $stringBuffer.append_1([BasicArrayList]::SIZE)
            $stringBuffer.appendint_1($this.currentIndex)
            throw [JR]::throwable([IndexOutOfBoundsException]::new().jinit_IndexOutOfBoundsException_1($stringBuffer.toString_0()))
        }
        $this.ensureCapacity_1([JR]::i32($this.currentIndex + 1))
        [JSystem]::arraycopy_5($this.objectArray, $index, $this.objectArray, [JR]::i32($index + 1), [JR]::i32($this.currentIndex - $index))
        $this.objectArray[$index] = $element
        $this.currentIndex++
    }
    [object] add_1($anyType) {
        $this.ensureCapacity_1([JR]::i32($this.currentIndex + 1))
        $this.objectArray[($this.currentIndex++)] = $anyType
        return $true
        return $null
    }
    [object] removeAt_1($index) {
        if (($index -ge $this.currentIndex)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([CommonLabels]::getInstance_0().INDEX_LABEL)
            $stringBuffer.appendint_1($index)
            $stringBuffer.append_1([BasicArrayList]::SIZE)
            $stringBuffer.appendint_1($this.currentIndex)
            throw [JR]::throwable([IndexOutOfBoundsException]::new().jinit_IndexOutOfBoundsException_1($stringBuffer.toString_0()))
        }
        $oldValue = $this.objectArray[$index]
        $numMoved = [JR]::i32([JR]::i32($this.currentIndex - $index) - 1)
        if (($numMoved -gt 0)) {
            [JSystem]::arraycopy_5($this.objectArray, [JR]::i32($index + 1), $this.objectArray, $index, $numMoved)
        }
        $this.objectArray[(--$this.currentIndex)] = $null
        return $oldValue
        return $null
    }
    [object] remove_1($anyType) {
        if (([JR]::isNull($anyType))) {
            $index = 0
            for (; ($index -lt $this.currentIndex); $index++) {
                if (([JR]::isNull($this.objectArray[$index]))) {
                    $numMoved = [JR]::i32([JR]::i32($this.currentIndex - $index) - 1)
                    if (($numMoved -gt 0)) {
                        [JSystem]::arraycopy_5($this.objectArray, [JR]::i32($index + 1), $this.objectArray, $index, $numMoved)
                    }
                    $this.objectArray[(--$this.currentIndex)] = $null
                    return $true
                }
            }
        } else {
            $index = 0
            for (; ($index -lt $this.currentIndex); $index++) {
                if ((([JR]::eq($anyType, $this.objectArray[$index])) -or $anyType.equals_1($this.objectArray[$index]))) {
                    $numMoved = [JR]::i32([JR]::i32($this.currentIndex - $index) - 1)
                    if (($numMoved -gt 0)) {
                        [JSystem]::arraycopy_5($this.objectArray, [JR]::i32($index + 1), $this.objectArray, $index, $numMoved)
                    }
                    $this.objectArray[(--$this.currentIndex)] = $null
                    return $true
                }
            }
        }
        return $false
        return $null
    }
    [object] removeAll2_1($list) {
        $result = $true
        $size_l = $list.size_0()
        $index = 0
        for (; ($index -lt $size_l); $index++) {
            if ($this.remove_1($list.get_1($index))) {
            } else {
                $result = $false
            }
        }
        return $result
        return $null
    }
    [object] addAll2_1($list) {
        $this.ensureCapacity_1(($this.currentIndex + $list.currentIndex))
        $listSize = $list.currentIndex
        $index = 0
        for (; ($index -lt $listSize); $index++) {
            $this.objectArray[($this.currentIndex++)] = $list.objectArray[$index]
        }
        return $true
        return $null
    }
    [object] addAllList_1($list) {
        $newObjectArray = $list.toArray_0()
        return $this.addAll_1($newObjectArray)
        return $null
    }
    [object] addAll_1($newObjectArray) {
        $numSize = $newObjectArray.Length
        $this.ensureCapacity_1([JR]::i32($this.currentIndex + $numSize))
        [JSystem]::arraycopy_5($newObjectArray, 0, $this.objectArray, $this.currentIndex, $numSize)
        $this.currentIndex = [JR]::i32($this.currentIndex + $numSize)
        return ($numSize -ne 0)
        return $null
    }
    [void] ensureCapacity_1($minSize) {
        $oldCapacity = $this.objectArray.Length
        if (($minSize -gt $oldCapacity)) {
            $newCapacity = [JR]::i32((([int]([JR]::imul($oldCapacity, 3)) -shr 1)) + 1)
            if (($newCapacity -lt $minSize)) {
                $newCapacity = $minSize
            }
            $this.objectArray = $this.arrayUtil.copyOf_2($this.objectArray, $newCapacity)
        }
    }
    [void] trimToSize_0() {
        $oldCapacity = $this.objectArray.Length
        if (($this.currentIndex -lt $oldCapacity)) {
            $this.objectArray = $this.arrayUtil.copyOf_2($this.objectArray, $this.currentIndex)
        }
    }
    [object] indexOf_1($anyType) {
        if (([JR]::isNull($anyType))) {
            $i = 0
            for (; ($i -lt $this.currentIndex); $i++) {
                if (([JR]::isNull($this.objectArray[$i]))) {
                    return $i
                }
            }
        } else {
            $i = 0
            for (; ($i -lt $this.currentIndex); $i++) {
                if ($anyType.equals_1($this.objectArray[$i])) {
                    return $i
                }
            }
        }
        return [JR]::i32(-1)
        return $null
    }
    [object] lastIndexOf_1($anyType) {
        if (([JR]::isNull($anyType))) {
            $i = [JR]::i32($this.currentIndex - 1)
            for (; ($i -ge 0); $i--) {
                if (([JR]::isNull($this.objectArray[$i]))) {
                    return $i
                }
            }
        } else {
            $i = [JR]::i32($this.currentIndex - 1)
            for (; ($i -ge 0); $i--) {
                if ($anyType.equals_1($this.objectArray[$i])) {
                    return $i
                }
            }
        }
        return [JR]::i32(-1)
        return $null
    }
    [object] get_1($index) {
        if (($index -ge $this.currentIndex)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([CommonLabels]::getInstance_0().INDEX_LABEL)
            $stringBuffer.appendint_1($index)
            $stringBuffer.append_1([BasicArrayList]::SIZE)
            $stringBuffer.appendint_1($this.currentIndex)
            throw [JR]::throwable([IndexOutOfBoundsException]::new().jinit_IndexOutOfBoundsException_1($stringBuffer.toString_0()))
        }
        return $this.objectArray[$index]
        return $null
    }
    [object] set_2($index, $element) {
        if (($index -ge $this.currentIndex)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([CommonLabels]::getInstance_0().INDEX_LABEL)
            $stringBuffer.appendint_1($index)
            $stringBuffer.append_1([BasicArrayList]::SIZE)
            $stringBuffer.appendint_1($this.currentIndex)
            throw [JR]::throwable([IndexOutOfBoundsException]::new().jinit_IndexOutOfBoundsException_1($stringBuffer.toString_0()))
        }
        $oldValue = $this.objectArray[$index]
        $this.objectArray[$index] = $element
        return $oldValue
        return $null
    }
    [void] clear_0() {
        $i = 0
        for (; ($i -lt $this.currentIndex); $i++) {
            $this.objectArray[$i] = $null
        }
        $this.currentIndex = 0
    }
    [object] size_0() {
        return $this.currentIndex
        return $null
    }
    [object] isEmpty_0() {
        return ($this.currentIndex -eq 0)
        return $null
    }
    [object] contains_1($anyType) {
        return ($this.indexOf_1($anyType) -ge 0)
        return $null
    }
    [object] toArray_0() {
        return $this.arrayUtil.copyOf_2($this.objectArray, $this.currentIndex)
        return $null
    }
    [object] toArrayType_1($objectArray_l) {
        if (($objectArray_l.Length -lt $this.currentIndex)) {
            return $this.arrayUtil.copyOfType_3($this.objectArray, $this.currentIndex, [JR]::getClass($objectArray_l))
        }
        [JSystem]::arraycopy_5($this.objectArray, 0, $objectArray_l, 0, $this.currentIndex)
        if (($objectArray_l.Length -gt $this.currentIndex)) {
            $objectArray_l[$this.currentIndex] = $null
        }
        return $objectArray_l
        return $null
    }
    [object] clone_0() {
        $size_l = $this.size_0()
        $list = [BasicArrayListS]::new().jinit_BasicArrayListS_1($size_l)
        $anyType = $null
        $index = 0
        for (; ($index -lt $size_l); $index++) {
            $anyType = $this.objectArray[$index]
            $list.add_1($anyType)
        }
        return $list
        return $null
    }
    [object] toString_0() {
        $COMMA_SEP = [CommonSeps]::getInstance_0().COMMA_SEP
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $index = 0
        for (; ($index -lt $this.currentIndex); $index++) {
            $stringBuffer.append_1($this.objectArray[$index].toString_0())
            $stringBuffer.append_1($COMMA_SEP)
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


