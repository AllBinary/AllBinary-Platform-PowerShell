# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class RaceTracksPathPrinter : JObject {

    [void] initFields_RaceTracksPathPrinter() {
    }

    [object] jinit_RaceTracksPathPrinter_0() {
        $this.jinit_JObject_0()
        $this.initFields_RaceTracksPathPrinter()
        return $this
    }
    [void] printPath_1($list) {
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $list.get_1($index)
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('pathList.add(cellPositionFactory.getInstance').append_1($anyType.toString_0()).append_1(');').toString_0(), $this, 'printPath')
        }
    }
    [void] printPaths_1($list) {
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            [JSystem]::out.println_1([StringMaker]::new().jinit_StringMaker_0().append_1(' Path ').appendint_1($index).append_1([CommonLabels]::getInstance_0().COLON_SEP).toString_0())
            $this.printPath_1($list.get_1($index))
        }
    }
}


