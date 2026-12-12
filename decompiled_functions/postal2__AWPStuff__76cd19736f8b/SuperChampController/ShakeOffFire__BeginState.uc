Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.SuperChampController.ShakeOffFire.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	// End:0x6B
	if(__NFUN_119__(MyPawn.MyBodyFire, none))
	{
		MyPawn.MyBodyFire.TakeDamage(999, MyPawn, MyPawn.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.ExtinguishDamage');
	}
	return;
}
