Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.FallingFar.BeginState'
function BeginState()
{
	PrintThisState();
	// End:0x24
	if(CatPawn(MyPawn).IsCrazy())
	{
		__NFUN_113__('FallingStartDervish');
	}
	MyPawn.__NFUN_3970__(2);
	MyPawn.PlayThrownSound();
	MyPawn.PlayFalling();
	return;
}
