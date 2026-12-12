Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpBeacon.BeginPlay'
function BeginPlay()
{
	local @NULL Addr;

	boundport = BindPort(ServerBeaconPort, true);
	// End:0x43
	if(__NFUN_154__(boundport, 0))
	{
		__NFUN_231__("UdpBeacon failed to bind a port.");
		return;
	}
	Addr.Addr = BroadcastAddr;
	Addr.Port = BeaconPort;
	BroadcastBeacon(Addr);
	return;
}
