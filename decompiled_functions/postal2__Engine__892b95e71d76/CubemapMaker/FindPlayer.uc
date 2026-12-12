Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CubemapMaker.FindPlayer'
function FindPlayer()
{
	local @NULL PC;

	// End:0x10
	if(__NFUN_129__(bEnabled))
	{
		__NFUN_279__();
		return;
	}
	// End:0x32
	foreach __NFUN_313__(Class'Engine.Pawn', P)
	{
		P.bHidden = true;		
	}	
	// End:0x8C
	foreach __NFUN_313__(Class'Engine.PlayerController', PC)
	{
		PC.SetViewTarget(self);
		PC.bZeroRoll = false;
		PC.Player.InteractionMaster = none;
		Player = PC;
		// End:0x8C
		break;		
	}	
	// End:0x9F
	if(__NFUN_119__(Player, none))
	{
		__NFUN_113__('Screenshotting');
	}
	return;
}
