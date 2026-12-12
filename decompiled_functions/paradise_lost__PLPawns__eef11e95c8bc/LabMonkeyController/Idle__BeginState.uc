Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.Idle.BeginState'
function BeginState()
{
	LogDebug("Entered Idle state...");
	Enemy = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.GetViewRotation()), float(256)));
	// End:0x80
	if(__NFUN_130__(__NFUN_119__(FormationAnchor, none), __NFUN_119__(PostalDude, none)))
	{
		FormationAnchor.SetTarget(PostalDude);
	}
	// End:0xBA
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(LabMonkey, none), __NFUN_129__(LabMonkey.bMonkeyLockedUp)), __NFUN_129__(bReleasedFromPostalDude)))
	{
		__NFUN_280__(IdleThinkInterval, true);		
	}
	else
	{
		__NFUN_280__(0.0000000, false);
	}
	SetTimerPauseByID('PlayIdleSound', false);
	SetTimerPauseByID('UnpauseIdleSoundTimer', false);
	return;
}
