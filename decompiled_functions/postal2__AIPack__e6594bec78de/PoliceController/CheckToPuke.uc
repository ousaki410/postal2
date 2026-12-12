Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.CheckToPuke'
function CheckToPuke()
{
	local float Modifier;

	// End:0x8D
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_176__(MyPawn.Stomach, 1.0000000), __NFUN_179__(__NFUN_195__(), __NFUN_171__(MyPawn.Stomach, Modifier))), __NFUN_154__(MyPawn.PukeCount, 0)), bForce))
	{
		DangerPos = MyPawn.Location;
		GenSafeRangeMin();
		SetNextState('LookAroundForTrouble');
		__NFUN_113__('DoPuking');
		StateChange = 1;
		return;
	}
	return;
}
