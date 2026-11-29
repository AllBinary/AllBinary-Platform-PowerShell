# Generated Code Do Not Modify
# package org.allbinary.data.generator

class UniqueIdGenerator : JObject {
    static [string] $jinterfaces = ' IdGeneratorInterface '
    [object] $logUtil = $null
    [object] $idGeneratorEntity = $null
    [object] $name = $null
    static [object] $EXT = '.unq'

    [void] initFields_UniqueIdGenerator() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UniqueIdGenerator_0() {
        $this.jinit_JObject_0()
        $this.initFields_UniqueIdGenerator()
        $this.idGeneratorEntity = [IdGeneratorEntityFactory]::getInstance_0()
        return $this
    }
    [void] initialize_1($value) {
        try {
            $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $vector.add_1($this.name)
            $vector.add_1([JLong]::valueOf_1($value).toString_0())
            $this.idGeneratorEntity.insert_1($vector)
        } catch {
            $jcaughtN73230 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73230, [Exception])) {
                $e = $jcaughtN73230
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().IDLOGGING)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'initialize', $e)
            }
            } else {
                throw $jcaughtN73230
            }
        }
    }
    [void] setFile_2($filePathName, $name_l) {
        $this.name = $name_l
    }
    [object] getNext_0() {
        try {
            $idLong = $this.idGeneratorEntity.get_1($this.name)
            $newValue = [JLong]::valueOf_1([JR]::i64($idLong.longValue_0() + 1L))
            $this.idGeneratorEntity.update_2($this.name, $newValue)
            return $idLong.toString_0()
        } catch {
            $jcaughtN73752 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73752, [Exception])) {
                $e = $jcaughtN73752
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().IDLOGGING)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getNext', $e)
            }
            return 'Error'
            } else {
                throw $jcaughtN73752
            }
        }
        return $null
    }
}


