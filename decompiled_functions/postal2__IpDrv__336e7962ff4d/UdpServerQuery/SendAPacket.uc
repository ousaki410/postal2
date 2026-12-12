Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.SendAPacket'
function SendAPacket()
{
	local @NULL Addr;

	ReplyData = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ReplyData, "\\queryid\\"), string(QueryNum)), "."), string(__NFUN_163__(PacketNum)));
	// End:0x52
	if(__NFUN_154__(bFinalPacket, 1))
	{
		ReplyData = __NFUN_112__(ReplyData, "\\final\\");
	}
	Result = SendText(Addr, ReplyData);
	ReplyData = "";
	return Result;
	return;
}
