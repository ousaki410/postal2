Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.CatNipCovering.BeginState'
function BeginState()
{
	// End:0xBC
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Focus, none), __NFUN_129__(Focus.bDeleteMe)), __NFUN_129__(Focus.bHidden)), __NFUN_217__(LastNipLoc, Focus.Location)))
	{
		super.BeginState();
		EndGoal = Focus;
		FocalPoint = __NFUN_215__(__NFUN_216__(MyPawn.Location, Focus.Location), MyPawn.Location);
		Focus = none;
		SetNextState('CatNipSleep');
		MyPawn.bHighOnCatnip = true;		
	}
	else
	{
		DangerPos = MyPawn.Location;
		GotoStateSave('RunAway');
	}
	return;
}
