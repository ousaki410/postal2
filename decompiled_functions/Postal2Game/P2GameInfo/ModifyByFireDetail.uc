Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.ModifyByFireDetail'
static function ModifyByFireDetail()
{
	local int startnum;

	// End:0x15
	if(__NFUN_154__(default.FireDetail, 10))
	{
		return startnum;		
	}
	else
	{
		startnum = __NFUN_145__(startnum, __NFUN_147__(10, default.FireDetail));
		// End:0x3D
		if(__NFUN_152__(startnum, 0))
		{
			startnum = 1;
		}
		return startnum;
	}
	return;
}
