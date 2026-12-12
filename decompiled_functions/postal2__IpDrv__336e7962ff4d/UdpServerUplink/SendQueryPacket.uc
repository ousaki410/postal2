Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerUplink.SendQueryPacket'
function SendQueryPacket()
{
	local @NULL Addr;

	// End:0x27
	if(__NFUN_122__(FinalPacket, "final"))
	{
		SendString = __NFUN_112__(SendString, "\\final\\");
	}
	SendString = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(SendString, "\\queryid\\"), string(QueryNum)), "."), string(PacketNum));
	Result = SendText(Addr, SendString);
	return Result;
	return;
}
