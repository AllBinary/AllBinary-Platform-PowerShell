# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing.registration

class RegistrationConfiguration : JObject {
    [object] $logUtil = $null
    [object] $registrationCode = $null
    [object] $NAME = $null
    [object] $FILE = $null
    static [object] $SINGLETON = $null

    static RegistrationConfiguration() {
        [RegistrationConfiguration]::SINGLETON = [RegistrationConfiguration]::new().jinit_RegistrationConfiguration_0()
    }

    [void] initFields_RegistrationConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.registrationCode = 'No Registration Code'
        $this.NAME = 'registrationid'
        $this.FILE = 'Registration.dat'
    }
    [object] jinit_RegistrationConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_RegistrationConfiguration()
        try {
            if ([FileFactory]::getInstance_0().isFile_1($this.FILE)) {
                $this.read_0()
            } else {
                $this.write_0()
            }
        } catch {
            $jcaughtN70791 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70791, [Exception])) {
                $e = $jcaughtN70791
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN70791
            }
        }
        return $this
    }
    static [object] getInstance_0() {
        return [RegistrationConfiguration]::SINGLETON
        return $null
    }
    [void] read_0() {
        $fileInputStreamFactory = [FileStreamFactory]::getInstance_0()
        $fileInputStream = $fileInputStreamFactory.getFileInputStreamInstance_2([StringUtil]::getInstance_0().EMPTY_STRING, $this.FILE)
        $dataInputStream = [DataInputStream]::new().jinit_DataInputStream_1($fileInputStream)
        $this.setRegistrationCode_1($dataInputStream.readUTF_0())
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Read Configuration: ').append_1($this.toString_0()).toString_0(), $this, 'read')
    }
    [void] write_0() {
        $dataOutputStream = $null
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Write Configuration: ').append_1($this.toString_0()).toString_0(), $this, 'write')
            $fileInputStreamFactory = [FileStreamFactory]::getInstance_0()
            $fileOutputStream = $fileInputStreamFactory.getFileOutputStreamInstance_2([StringUtil]::getInstance_0().EMPTY_STRING, $this.FILE)
            $dataOutputStream = [AbDataOutputStream]::new().jinit_AbDataOutputStream_1($fileOutputStream)
            $dataOutputStream.writeUTF_1($this.getRegistrationCode_0())
            $dataOutputStream.flush_0()
        } finally {
            [StreamUtil]::getInstance_0().close_1($dataOutputStream)
        }
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1('Registration Code: ').append_1($this.getRegistrationCode_0()).toString_0()
        return $null
    }
    [void] setRegistrationCode_1($registrationCode_l) {
        $this.registrationCode = $registrationCode_l
    }
    [object] getRegistrationCode_0() {
        return $this.registrationCode
        return $null
    }
}


