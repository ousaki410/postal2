Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPlayer.GameEnded.BeginState'
function BeginState()
{
	local @NULL P;

	// End:0x59
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Pawn), none), __NFUN_119__(P2Pawn(Pawn).MyBodyFire, none)))
	{
		P2Pawn(Pawn).MyBodyFire.__NFUN_279__();
		P2Pawn(Pawn).UnhookPawnFromFire();
	}
	super.BeginState();
	// End:0x80
	foreach __NFUN_313__(Class'MultiBase.MpPawn', P)
	{
		P.__NFUN_113__('GameOver');		
	}	
	return;
}
