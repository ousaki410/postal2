Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FontInfo.FindMyHudFIX'
function FindMyHudFIX()
{
	local @NULL C;

	// End:0x7F
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(myHUD, none), __NFUN_119__(C.Viewport.Actor, none)), __NFUN_119__(C.Viewport.Actor.myHUD, none)))
	{
		myHUD = FPSHUD(C.Viewport.Actor.myHUD);
		return true;
	}
	return false;
	return;
}
