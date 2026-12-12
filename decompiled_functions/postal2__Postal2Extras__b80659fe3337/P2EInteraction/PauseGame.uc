Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.PauseGame'
function PauseGame()
{
	ViewportOwner.bShowWindowsMouse = true;
	ViewportOwner.bSuspendPrecaching = true;
	// End:0x78
	if(__NFUN_130__(__NFUN_119__(ViewportOwner.Actor, none), __NFUN_119__(ViewportOwner.Actor.myHUD, none)))
	{
		ViewportOwner.Actor.myHUD.PausedMessage = "";
	}
	// End:0xBC
	if(__NFUN_154__(int(ViewportOwner.Actor.Level.NetMode), int(NM_Standalone)))
	{
		ViewportOwner.Actor.SetPause(true);
	}
	return;
}
