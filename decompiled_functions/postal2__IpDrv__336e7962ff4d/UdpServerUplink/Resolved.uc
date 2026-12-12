Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerUplink.Resolved'
function Resolved()
{
	local @NULL Addr;

	MasterServerIpAddr.Addr = Addr.Addr;
	// End:0x64
	if(__NFUN_154__(MasterServerIpAddr.Addr, 0))
	{
		__NFUN_231__("UdpServerUplink: Invalid master server address, aborting.");
		return;
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("UdpServerUplink: Master Server is ", MasterServerAddress), ":"), string(MasterServerIpAddr.Port)));
	UplinkPort = __NFUN_146__(Query.Port, 1);
	// End:0x101
	if(__NFUN_154__(BindPort(UplinkPort, true), 0))
	{
		__NFUN_231__("UdpServerUplink: Error binding port, aborting.");
		return;
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__("UdpServerUplink: Port ", string(UplinkPort)), " successfully bound."));
	Resume();
	return;
}
