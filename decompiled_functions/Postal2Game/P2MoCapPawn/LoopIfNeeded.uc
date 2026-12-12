Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.LoopIfNeeded'
simulated function LoopIfNeeded()
{
	local name NewAnim;

	GetAnimParams(0, OldAnim, frame, Rate);
	// End:0x56
	if(__NFUN_132__(__NFUN_132__(__NFUN_255__(NewAnim, OldAnim), __NFUN_181__(NewRate, Rate)), __NFUN_129__(__NFUN_282__(0))))
	{
		__NFUN_260__(NewAnim, NewRate, 0.2000000);		
	}
	else
	{
		__NFUN_260__(NewAnim, NewRate, 0.2000000);
	}
	return;
}
