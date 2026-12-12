Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.StartDeathCrawl'
event StartDeathCrawl()
{
	local float HeightAdjust;

	// End:0x17
	if(__NFUN_129__(bUpdateEyeheight))
	{
		__NFUN_185__(EyeHeight, HeightAdjust);
	}
	__NFUN_185__(OldZ, HeightAdjust);
	BaseEyeHeight = __NFUN_171__(0.8000000, DeathCrawlHeight);
	RotationRate = DeathCrawlRotationRate;
	// End:0x52
	if(bIsKnockedOut)
	{
		SetAnimStartKnockOut();		
	}
	else
	{
		SetAnimStartDeathCrawling();
	}
	return;
}
