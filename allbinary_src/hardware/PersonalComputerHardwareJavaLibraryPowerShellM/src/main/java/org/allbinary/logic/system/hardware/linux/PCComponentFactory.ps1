# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.linux

class PCComponentFactory : JObject {
    [object] $logUtil = $null
    [object] $componentFactory = $null
    static [object] $instance = $null

    static PCComponentFactory() {
        [PCComponentFactory]::instance = [PCComponentFactory]::new().jinit_PCComponentFactory_0()
    }

    [void] initFields_PCComponentFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.componentFactory = [ComponentFactory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [PCComponentFactory]::instance
        return $null
    }
    [object] jinit_PCComponentFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PCComponentFactory()
        return $this
    }
    [object] getInstance_2($component, $componentData) {
        try {
            if ((-not [JR]::isNull($component))) {
                if (($component.compareTo_1($this.componentFactory.ETHERNET.toString_0()) -eq 0)) {
                    return [Ethernet]::new().jinit_Ethernet_1($componentData)
                } elseif (($component.compareTo_1($this.componentFactory.BRIDGE.toString_0()) -eq 0)) {
                    return [Bridge]::new().jinit_Bridge_1($componentData)
                } elseif (($component.compareTo_1($this.componentFactory.IDE.toString_0()) -eq 0)) {
                    return [HardDriveController]::new().jinit_HardDriveController_1($componentData)
                } elseif (($component.compareTo_1($this.componentFactory.MULTIMEDIA.toString_0()) -eq 0)) {
                    return [Media]::new().jinit_Media_1($componentData)
                } elseif (($component.compareTo_1($this.componentFactory.SCSI.toString_0()) -eq 0)) {
                    return [HardDriveController]::new().jinit_HardDriveController_1($componentData)
                } elseif (($component.compareTo_1($this.componentFactory.USB.toString_0()) -eq 0)) {
                    return [Usb]::new().jinit_Usb_1($componentData)
                } elseif (($component.compareTo_1($this.componentFactory.VGA.toString_0()) -eq 0)) {
                    return [Video]::new().jinit_Video_1($componentData)
                } elseif (($component.compareTo_1($this.componentFactory.PCI.toString_0()) -eq 0)) {
                    return [PCI]::new().jinit_PCI_1($componentData)
                }
            }
            return [Unknown]::new().jinit_Unknown_1($componentData)
        } catch {
            $jcaughtN71382 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71382, [Exception])) {
                $e = $jcaughtN71382
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().FACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return [Unknown]::new().jinit_Unknown_1($commonStrings.EXCEPTION)
            } else {
                throw $jcaughtN71382
            }
        }
        return $null
    }
    [object] getComponentType_1($component) {
        if (($component.indexOf_1($this.componentFactory.ETHERNET.toString_0()) -ge 0)) {
            return $this.componentFactory.ETHERNET.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.BRIDGE.toString_0()) -ge 0)) {
            return $this.componentFactory.BRIDGE.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.IDE.toString_0()) -ge 0)) {
            return $this.componentFactory.IDE.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.MULTIMEDIA.toString_0()) -ge 0)) {
            return $this.componentFactory.MULTIMEDIA.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.SCSI.toString_0()) -ge 0)) {
            return $this.componentFactory.SCSI.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.USB.toString_0()) -ge 0)) {
            return $this.componentFactory.USB.toString_0()
        } elseif (($component.indexOf_1($this.componentFactory.VGA.toString_0()) -ge 0)) {
            return $this.componentFactory.VGA.toString_0()
        } elseif (($component.compareTo_1($this.componentFactory.PCI.toString_0()) -eq 0)) {
            return $this.componentFactory.PCI.toString_0()
        }
        return $this.componentFactory.UNKNOWN.toString_0()
        return $null
    }
}


