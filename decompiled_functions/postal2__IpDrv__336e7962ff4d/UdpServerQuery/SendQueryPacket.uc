Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.SendQueryPacket'
function SendQueryPacket()
{
	local @NULL Addr;

	Result = true;
	// End:0x3F
	if(__NFUN_151__(__NFUN_146__(__NFUN_125__(ReplyData), __NFUN_125__(SendString)), 1000))
	{
		Result = SendAPacket(Addr, QueryNum, PacketNum, 0);
	}
	ReplyData = __NFUN_112__(ReplyData, SendString);
	// End:0x7D
	if(__NFUN_154__(bFinalPacket, 1))
	{
		Result = SendAPacket(Addr, QueryNum, PacketNum, bFinalPacket);
	}
	return Result;
	return;
}
