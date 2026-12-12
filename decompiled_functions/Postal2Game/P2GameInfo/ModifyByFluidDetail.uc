Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.ModifyByFluidDetail'
function ModifyByFluidDetail()
{
	local float startnum;

	// End:0x15
	if(__NFUN_154__(FluidDetail, 5))
	{
		return startnum;		
	}
	else
	{
		// End:0x2A
		if(__NFUN_154__(FluidDetail, 11))
		{
			return 3600.0000000;			
		}
		else
		{
			// End:0x56
			if(__NFUN_150__(FluidDetail, 5))
			{
				return __NFUN_171__(__NFUN_172__(__NFUN_174__(5.0000000, float(FluidDetail)), 10.0000000), startnum);				
			}
			else
			{
				return __NFUN_171__(__NFUN_175__(float(FluidDetail), 4.0000000), startnum);
			}
		}
	}
	return;
}
