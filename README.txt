SIMPLE AODV FORWARDING ATTACK SIMULATION
OMNeT++ 6.4.0 / INET 4.7.0

No Python, ML, external dependencies or custom NED modules.
The original topology, wall and all original configurations are retained.

SETUP (one time)
1. If the previous AodvResearch patch was applied, restore clean INET 4.7.0
   first (using its documented restore command or a clean copy of INET).
   Back up the two files below before editing. Do not combine both patches.

2. Open INET's src/inet/routing/aodv/Aodv.ned. Inside the existing
   parameters: section, insert these three lines (only once):

        double researchDropProbability = default(0);
        @signal[researchAttackDrop](type=long);
        @statistic[researchAttackDrop](source=researchAttackDrop; record=count);

3. Open INET's src/inet/routing/aodv/Aodv.cc. Find the existing function
   Aodv::datagramForwardHook(Packet *datagram).
   Within THAT function only, find the line:

        IRoute *routeDest = routingTable->findBestMatchingRoute(destAddr);

   Insert the following block immediately BEFORE that line. It must be
   AFTER the existing guard that accepts local, broadcast and multicast
   destinations. Do not replace or delete any existing code.

    // Simulation-only forwarding attack.
    const double p = par("researchDropProbability").doubleValue();
    if (p < 0.0 || p > 1.0)
        throw cRuntimeError("researchDropProbability must be in [0,1]");
    if (p >= 1.0 || (p > 0.0 && uniform(0.0, 1.0) < p)) {
        static const simsignal_t dropSignal = registerSignal("researchAttackDrop");
        emit(dropSignal, 1L);
        EV_INFO << "Research: intentionally dropping a transit packet\n";
        return DROP;
    }

   DROP tells the IPv4 netfilter layer to discard the packet. Do not
   delete the packet yourself. The original AODV code below remains intact.
   A probability of zero consumes no additional random draws.

4. Rebuild INET using the OMNeT++ IDE. Use the same build mode for INET
   and your simulation. Copy the supplied NED, INI and XML files into your
   original simulation folder (backup your old INI first). The project
   must reference INET and the NED file must be on its NED source path.

5. Open omnetpp.ini, run as OMNeT++ Simulation, select a configuration.
   Start with Scenario1, Blackhole and Grayhole, repetition 0.
   After verifying the results, also run the two-flow cases.

EXPERIMENTS
Scenario1              benign single flow A -> B (existing)
Blackhole              single flow, R1 drop probability 1.0
Grayhole               single flow, R1 drop probability 0.5
Scenario3              benign two flows A -> B and C -> D (existing)
BlackholeUnderLoad      two flows, R1 drop probability 1.0
GrayholeUnderLoad       two flows, R1 drop probability 0.5

All six conditions use the original 110 s simulation, 100 s traffic,
1000 B payload, exponential 10 ms packet interval and 2 Mbps bitrate.
Three repetitions per configuration: 18 runs, 1980 s simulated time.
The remaining original configurations are optional base-paper comparisons.

RESULTS (OMNeT++ Result Analysis)
Compare source application packetSent:count and destination application
packetReceived:count for each matching flow and repetition. Use the
available scalar names shown by the result browser. PDR = 100*received/sent;
packet loss percentage = 100-PDR. Use the same denominator (100 s traffic
interval) for payload goodput = received*1000*8/100 bits/s.
Check hostR1.aodv researchAttackDrop:count as simulation ground truth;
benign runs should have no such attack drops. In attack runs check that R1
is actually used for forwarding and the recorded drop count is positive.
A grayhole drops each eligible packet independently with probability 0.5;
end-to-end loss need not equal exactly 50% due to other losses or routes.
Do not interpret the attack-drop counter as an independent detector.

SCOPE AND VALIDATION
Forwarding-only blackhole/grayhole variants. No forged RREP, no ML, no
independent attack detection or mitigation algorithm. The study evaluates
attack impact on stationary AODV networks. Suggested revised research title:
Performance Analysis of Blackhole and Grayhole Forwarding Attacks in AODV
MANETs Using OMNeT++/INET.
The hook and submodule path were checked against the tagged INET 4.7.0
source. Actual compilation and simulation must be validated locally;
OMNeT++ is not installed in this execution environment. No measured results
are supplied. If desired, restore the two backed-up INET files and rebuild.
