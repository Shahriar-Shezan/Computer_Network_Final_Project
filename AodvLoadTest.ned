//
// AODV overload test network (Tetiuev, UralCon 2024) - OMNeT++ 6.x / INET 4.x
//
// Geometry (meters, node range = 250 m, canvas 2759 x 1728, layout centred at 1380,864):
//
//   A(1130,664)  C(1330,664)  R2(1530,664)
//          R1(1230,864)             R3(1630,864)
//   B(1130,1064) D(1330,1064) R4(1530,1064)
//
//   A-R1-B   : static load route
//   C-R1-D   : shortest (2 hop) route, crosses A-R1-B at R1
//   C-R2-R3-R4-D : longer (4 hop) bypass
//   wall at x = 1280 (scenario 5) splits {A,R1,B} from {C,D,R2,R3,R4}
//
// NOTE: no "package" line on purpose - keep this file in the NED root (".").

import inet.environment.common.PhysicalEnvironment;
import inet.networklayer.configurator.ipv4.Ipv4NetworkConfigurator;
import inet.node.aodv.AodvRouter;
import inet.physicallayer.wireless.common.medium.UnitDiskRadioMedium;   // INET 4.7: no more 'unitdisk' package
import inet.visualizer.common.IntegratedVisualizer;

network AodvLoadTest
{
    parameters:
        @display("bgb=2759,1728;bgg=100,1,grey95");
    submodules:
        visualizer: IntegratedVisualizer {
            @display("p=1040,337;is=s");
        }
        configurator: Ipv4NetworkConfigurator {
            @display("p=1264,337;is=s");
        }
        radioMedium: UnitDiskRadioMedium {
            @display("p=1528,337;is=s");
        }
        physicalEnvironment: PhysicalEnvironment {
            @display("p=1834,337;is=s");
        }
        hostA: AodvRouter {
            @display("p=1130,664");
        }
        hostB: AodvRouter {
            @display("p=1130,1064");
        }
        hostC: AodvRouter {
            @display("p=1330,664");
        }
        hostD: AodvRouter {
            @display("p=1330,1064");
        }
        hostR1: AodvRouter {
            @display("p=1230,864");
        }
        hostR2: AodvRouter {
            @display("p=1530,664");
        }
        hostR3: AodvRouter {
            @display("p=1630,864");
        }
        hostR4: AodvRouter {
            @display("p=1530,1064");
        }
    connections allowunconnected:
}
