# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components

class ComponentFactory : JObject {
    [object] $VGA = $null
    [object] $IDE = $null
    [object] $SCSI = $null
    [object] $BRIDGE = $null
    [object] $ETHERNET = $null
    [object] $USB = $null
    [object] $MULTIMEDIA = $null
    [object] $PCI = $null
    [object] $RAID = $null
    [object] $SMBUS = $null
    [object] $PIC = $null
    [object] $Class = $null
    [object] $UNKNOWN = $null
    static [object] $instance = $null

    static ComponentFactory() {
        [ComponentFactory]::instance = [ComponentFactory]::new().jinit_ComponentFactory_0()
    }

    [void] initFields_ComponentFactory() {
        $this.VGA = [Component]::new().jinit_Component_1('VGA')
        $this.IDE = [Component]::new().jinit_Component_1('IDE')
        $this.SCSI = [Component]::new().jinit_Component_1('SCSI')
        $this.BRIDGE = [Component]::new().jinit_Component_1('bridge')
        $this.ETHERNET = [Component]::new().jinit_Component_1('Ethernet')
        $this.USB = [Component]::new().jinit_Component_1('USB')
        $this.MULTIMEDIA = [Component]::new().jinit_Component_1('Multimedia')
        $this.PCI = [Component]::new().jinit_Component_1('PCI')
        $this.RAID = [Component]::new().jinit_Component_1('RAID')
        $this.SMBUS = [Component]::new().jinit_Component_1('SMBus')
        $this.PIC = [Component]::new().jinit_Component_1('PIC')
        $this.Class = [Component]::new().jinit_Component_1('Class')
        $this.UNKNOWN = [Component]::new().jinit_Component_1([CommonStrings]::getInstance_0().UNKNOWN)
    }

    [object] jinit_ComponentFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ComponentFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ComponentFactory]::instance
        return $null
    }
}


