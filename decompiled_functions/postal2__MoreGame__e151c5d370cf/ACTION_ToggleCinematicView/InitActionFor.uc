Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_ToggleCinematicView.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x1D
	foreach C.__NFUN_304__(Class'Engine.PlayerController', PC)
	{
		// End:0x1D
		break;		
	}	
	// End:0x72
	if(__NFUN_130__(__NFUN_119__(PC, none), __NFUN_119__(PC.myHUD, none)))
	{
		PC.myHUD.bCinematicView = __NFUN_129__(PC.myHUD.bCinematicView);
	}
	return false;
	return;
}
