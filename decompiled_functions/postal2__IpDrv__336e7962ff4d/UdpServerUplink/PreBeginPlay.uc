Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerUplink.PreBeginPlay'
function PreBeginPlay()
{
	// End:0x47
	if(__NFUN_129__(DoUplink))
	{
		__NFUN_231__("DoUplink is not set.  Not connecting to Master Server.");
		return;
	}
	// End:0x60
	foreach __NFUN_304__(Class'IpDrv.UdpServerQuery', Query, TargetQueryName)
	{
		// End:0x60
		break;		
	}	
	// End:0xB4
	if(__NFUN_114__(Query, none))
	{
		__NFUN_231__("UdpServerUplink: Could not find a UdpServerQuery object, aborting.");
		return;
	}
	HeartbeatMessage = __NFUN_112__(__NFUN_112__(__NFUN_112__("\\heartbeat\\", string(Query.Port)), "\\gamename\\"), GameSpyGameName());
	MasterServerIpAddr.Port = MasterServerPort;
	// End:0x132
	if(__NFUN_122__(MasterServerAddress, ""))
	{
		MasterServerAddress = __NFUN_112__(__NFUN_112__("master", string(ServerRegion)), ".gamespy.com");
	}
	Resolve(MasterServerAddress);
	return;
}
