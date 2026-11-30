# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class KeylessBasicArrayListCache : IndexedBasicArrayListCache {
    [object] $logUtil = $null
    [object] $basicArrayListUtil = $null

    [void] initFields_KeylessBasicArrayListCache() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
    }
    [object] jinit_KeylessBasicArrayListCache_0() {
        $this.jinit_IndexedBasicArrayListCache_0()
        $this.initFields_KeylessBasicArrayListCache()
        return $this
    }
    [object] get_0() {
        try {
            if (($this.index -ge $this.list.size_0())) {
                $this.addDefault_0()
            }
            $list_l = $this.getAt_1(($this.index++))
            return $list_l
        } catch {
            $jcaughtN66997 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66997, [Exception])) {
                $e = $jcaughtN66997
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET, $e)
            return $this.basicArrayListUtil.getImmutableInstance_0()
            } else {
                throw $jcaughtN66997
            }
        }
        return $null
    }
    [void] clear_0() {
        ([IndexedBasicArrayListCache]$this).clear_0()
        $basicArrayList = $null
        $index_l = [JR]::i32($this.list.size_0() - 1)
        for (; ($index_l -ge 0); $index_l--) {
            $basicArrayList = ($this.list.objectArray[$index_l])
            $basicArrayList.clear_0()
        }
    }
    [object] log_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('S: ')
        $stringBuffer.appendint_1($this.list.size_0())
        $S_LABEL = ' s: '
        $basicArrayList = $null
        $index_l = [JR]::i32($this.list.size_0() - 1)
        for (; ($index_l -ge 0); $index_l--) {
            $stringBuffer.append_1($S_LABEL)
            $basicArrayList = ($this.list.objectArray[$index_l])
            $stringBuffer.appendint_1($basicArrayList.size_0())
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


