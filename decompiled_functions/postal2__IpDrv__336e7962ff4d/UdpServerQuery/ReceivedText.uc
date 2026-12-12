Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.ReceivedText'
event ReceivedText()
{
	local @NULL Addr;

	__NFUN_165__(CurrentQueryNum);
	// End:0x1A
	if(__NFUN_151__(CurrentQueryNum, 100))
	{
		CurrentQueryNum = 1;
	}
	QueryNum = CurrentQueryNum;
	Query = Text;
	// End:0x47
	if(__NFUN_122__(Query, ""))
	{
		QueryRemaining = false;		
	}
	else
	{
		QueryRemaining = true;
	}
	PacketNum = 0;
	ReplyData = "";
	J0x5E:

	// End:0xA9 [Loop If]
	if(QueryRemaining)
	{
		Query = ParseQuery(Addr, Query, QueryNum, PacketNum);
		// End:0x9E
		if(__NFUN_122__(Query, ""))
		{
			QueryRemaining = false;			
		}
		else
		{
			QueryRemaining = true;
		}
		// [Loop Continue]
		goto J0x5E;
	}
	return;
}
