# Generated Code Do Not Modify
# package org.allbinary.logic.java.jar

class JarUtil : JObject {
    [object] $jarURL = $null

    [void] initFields_JarUtil() {
    }
    [object] jinit_JarUtil_1($jarURL_l) {
        $this.jinit_JObject_0()
        $this.initFields_JarUtil()
        $this.jarURL = $jarURL_l
        return $this
    }
    [void] show_0() {
        $cache = [sbyte[]]::new(1024)
        try {
            $conn = $this.jarURL.openConnection_0()
            $jis = [JarInputStream]::new().jinit_JarInputStream_1($conn.getInputStream_0())
            while ($true) {
                $entry = $jis.getNextJarEntry_0()
                if ((-not [JR]::isNull($entry))) {
                    if ((-not $entry.isDirectory_0())) {
                        $offset = 0
                        $i = 0
                        while ((-not [JR]::eq((($i = $jis.read_3($cache, $offset, [JR]::i32($cache.Length - $offset)))), [JR]::i32(-1)))) {
                            $offset = [JR]::i32($offset + $i)
                            if (($offset -ge $cache.Length)) {
                                $newcache = [sbyte[]]::new([JR]::i32($cache.Length + 1024))
                                [JSystem]::arraycopy_5($cache, 0, $newcache, 0, $cache.Length)
                                $cache = $newcache
                            }
                        }
                        $tmp = [sbyte[]]::new($offset)
                        [JSystem]::arraycopy_5($cache, 0, $tmp, 0, $offset)
                        [JSystem]::out.println_1($entry.getName_0())
                    }
                } else {
                    break
                }
            }
        } catch {
            $jcaughtN67097 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67097, [IOException])) {
                $ex = $jcaughtN67097
            [JSystem]::err.println_1($ex)
            $ex.printStackTrace_0()
            } else {
                throw $jcaughtN67097
            }
        }
    }
    static [void] main_1($args_) {
        [JarUtil]::new().jinit_JarUtil_1([URL]::new().jinit_URL_1('file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar')).show_0()
    }
}


