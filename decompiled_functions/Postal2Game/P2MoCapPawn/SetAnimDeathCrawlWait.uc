Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetAnimDeathCrawlWait'
simulated function SetAnimDeathCrawlWait()
{
	local name OldAnim;

	GetAnimParams(0, OldAnim, OldFrame, OldRate);
	// End:0x5E
	if(__NFUN_255__(OldAnim, GetAnimStartDeathCrawling()))
	{
		dcrawl = GetAnimDeathCrawl();
		// End:0x56
		if(__NFUN_255__(OldAnim, dcrawl))
		{
			__NFUN_259__(dcrawl, 1.0000000, 0.0000000);			
		}
		else
		{
			__NFUN_259__(dcrawl);
		}
	}
	return;
}
