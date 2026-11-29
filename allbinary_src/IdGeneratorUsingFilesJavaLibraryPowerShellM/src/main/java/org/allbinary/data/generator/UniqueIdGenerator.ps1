# Generated Code Do Not Modify
# package org.allbinary.data.generator

class UniqueIdGenerator : JObject {
    static [string] $jinterfaces = ' IdGeneratorInterface '
    [object] $logUtil = $null
    [object] $newFile = $null
    [object] $id = 0L
    static [object] $EXT = '.unq'

    [void] initFields_UniqueIdGenerator() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.id = 0L
    }
    [object] jinit_UniqueIdGenerator_0() {
        $this.jinit_JObject_0()
        $this.initFields_UniqueIdGenerator()
        return $this
    }
    [void] initialize_1($value) {
        try {
            $this.newFile.createNewFile_0()
            $idData = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($this.newFile)
            $idData.writeLong_1($value)
        } catch {
            $jcaughtN72759 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72759, [Exception])) {
                $e = $jcaughtN72759
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().IDLOGGING)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'initialize', $e)
            }
            } else {
                throw $jcaughtN72759
            }
        }
    }
    [void] setFile_2($filePathName, $name) {
        $this.newFile = [AbFile]::createAbFile_1($filePathName)
    }
    [object] getNext_0() {
        $idData = $null
        $idOutData = $null
        try {
            $idFile = [AbFileInputStream]::createFromAbFile_1($this.newFile)
            $idData = [AbDataInputStream]::new().jinit_AbDataInputStream_1($idFile)
            $this.id = $idData.readLong_0()
            $idOutFile = [AbFileOutputStream]::createFromAbFile_1($this.newFile)
            $idOutData = [AbDataOutputStream]::new().jinit_AbDataOutputStream_1($idOutFile)
            $idOutData.writeLong_1([JR]::i64($this.id + 1L))
            $idLong = $this.id
            return $idLong.toString_0()
        } catch {
            $jcaughtN73346 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73346, [Exception])) {
                $e = $jcaughtN73346
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().IDLOGGING)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getNext', $e)
            }
            return 'Error'
            } else {
                throw $jcaughtN73346
            }
        } finally {
            [StreamUtil]::getInstance_0().close_1($idData)
            [StreamUtil]::getInstance_0().close_1($idOutData)
        }
        return $null
    }
}


