Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.Startup.BeginState'
function BeginState()
{
	local string CurrentRes;

	MaybeLog("P2Screen.Startup.BeginState()");
	// End:0x36
	if(bWantInputEvents)
	{
		bActive = true;
	}
	bVisible = true;
	bRequiresTick = true;
	SavedRes = "";
	CurrentRes = ViewportOwner.Actor.ConsoleCommand("GetCurrentRes");
	// End:0xDA
	if(__NFUN_150__(int(__NFUN_128__(CurrentRes, __NFUN_126__(CurrentRes, "x"))), int(__NFUN_128__(MinRes, __NFUN_126__(MinRes, "x")))))
	{
		SavedRes = CurrentRes;
		ViewportOwner.Actor.ConsoleCommand(__NFUN_112__("SetRes ", MinRes));
	}
	// End:0x17E
	if(__NFUN_129__(bDontPauseGame))
	{
		ViewportOwner.bShowWindowsMouse = true;
		ViewportOwner.bSuspendPrecaching = true;
		// End:0x17E
		if(__NFUN_154__(int(ViewportOwner.Actor.Level.NetMode), int(NM_Standalone)))
		{
			ViewportOwner.Actor.SetPause(true);
			MaybeLog("P2Screen.Startup.BeginState(): pausing game");
		}
	}
	// End:0x1A9
	if(__NFUN_132__(__NFUN_254__(AfterStartupState, 'None'), __NFUN_254__(AfterStartupState, 'None')))
	{
		AfterStartupState = 'FadeOutGame';
	}
	__NFUN_113__(AfterStartupState);
	return;
}
