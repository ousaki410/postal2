Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.Shutdown.BeginState'
function BeginState()
{
	MaybeLog("P2Screen.Shutdown.BeginState()");
	ShuttingDown();
	// End:0x69
	if(__NFUN_123__(SavedRes, ""))
	{
		ViewportOwner.Actor.ConsoleCommand(__NFUN_112__("SetRes ", SavedRes));
		SavedRes = "";
	}
	bActive = false;
	bVisible = false;
	bRequiresTick = false;
	// End:0x128
	if(__NFUN_129__(bDontPauseGame))
	{
		ViewportOwner.bShowWindowsMouse = false;
		ViewportOwner.bSuspendPrecaching = false;
		// End:0x128
		if(__NFUN_154__(int(ViewportOwner.Actor.Level.NetMode), int(NM_Standalone)))
		{
			ViewportOwner.Actor.SetPause(false);
			MaybeLog("P2Screen.Shutdown.BeginState(): unpausing game");
		}
	}
	// End:0x154
	if(__NFUN_155__(SongHandle, 0))
	{
		GetGameSingle().StopMusicExt(SongHandle, 0.0000000);
		SongHandle = 0;
	}
	bIsRunning = false;
	__NFUN_113__('None');
	return;
}
