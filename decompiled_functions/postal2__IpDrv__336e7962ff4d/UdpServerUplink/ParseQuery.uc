Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerUplink.ParseQuery'
function ParseQuery()
{
	local @NULL Addr;

	Result = ParseNextQuery(QueryStr, QueryType, QueryValue, QueryRest, FinalPacket);
	// End:0x34
	if(__NFUN_129__(Result))
	{
		return "";
	}
	// End:0x50
	if(__NFUN_122__(QueryType, "basic"))
	{
		Result = true;		
	}
	else
	{
		// End:0xA9
		if(__NFUN_122__(QueryType, "secure"))
		{
			ValidationString = __NFUN_112__("\\validate\\", GameSpyValidate(QueryValue));
			Result = SendQueryPacket(Addr, ValidationString, QueryNum, __NFUN_163__(PacketNum), FinalPacket);
		}
	}
	return QueryRest;
	return;
}
