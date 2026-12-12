Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.PostBeginPlay'
function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x1D
	if(__NFUN_151__(FireDetail, 10))
	{
		FireDetail = 10;		
	}
	else
	{
		// End:0x2F
		if(__NFUN_150__(FireDetail, 0))
		{
			FireDetail = 0;
		}
	}
	// End:0x46
	if(__NFUN_151__(SmokeDetail, 10))
	{
		SmokeDetail = 10;		
	}
	else
	{
		// End:0x58
		if(__NFUN_150__(SmokeDetail, 0))
		{
			SmokeDetail = 0;
		}
	}
	// End:0x6F
	if(__NFUN_151__(FluidDetail, 11))
	{
		FluidDetail = 11;		
	}
	else
	{
		// End:0x81
		if(__NFUN_150__(FluidDetail, 1))
		{
			FluidDetail = 1;
		}
	}
	return;
}
