Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.ElephantController.StartledBySomething'
function StartledBySomething()
{
	local @NULL Meanie;

	// End:0x2F
	if(__NFUN_119__(MyProtestInfo, none))
	{
		MyProtestInfo.DisruptGroup(self, P2Pawn(Meanie), P2Pawn(Meanie));
	}
	// End:0x4E
	if(__NFUN_119__(Meanie, none))
	{
		DangerPos = Meanie.Location;
	}
	// End:0x7E
	if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), 0.5000000), __NFUN_129__(MyPawn.bElephantNoRearUp)))
	{
		GotoStateSave('Rearup');		
	}
	else
	{
		GotoStateSave('Trumpet');
	}
	return;
}
