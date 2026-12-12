Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.GetShocked'
function GetShocked()
{
	local @NULL Doer;

	// End:0x4A
	if(__NFUN_154__(int(MyPawn.Physics), int(1)))
	{
		// End:0x33
		if(__NFUN_119__(Doer, Hero))
		{
			SetAttacker(Doer);
		}
		MakeShockerSteam(HitLocation, 'Bip01 pelvis');
		__NFUN_113__('BeingShocked');
	}
	return;
}
