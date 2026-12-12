Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerUplink.QuerySecureCheck'
function QuerySecureCheck()
{
	local string QueryType;

	// End:0x21
	if(__NFUN_122__(QueryType, "secure"))
	{
		QueryValue = __NFUN_128__(QueryValue, 6);
	}
	return;
}
