# Generated Code Do Not Modify
# package org.allbinary.android

class NullParcelable : JObject {
    static [string] $jinterfaces = ' Parcelable '
    static [object] $NULL_PARCELABLE = $null

    static NullParcelable() {
        [NullParcelable]::NULL_PARCELABLE = [NullParcelable]::new().jinit_NullParcelable_0()
    }

    [void] initFields_NullParcelable() {
    }

    [object] jinit_NullParcelable_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullParcelable()
        return $this
    }
    [object] describeContents_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] writeToParcel_2($dest, $flags) {
    }
}


