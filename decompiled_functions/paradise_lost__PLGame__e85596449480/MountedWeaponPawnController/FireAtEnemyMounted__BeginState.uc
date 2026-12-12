Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.FireAtEnemyMounted.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	OldStrafeLoc = Pawn.Location;
	NewStrafeLoc = Pawn.Location;
	MountedWeaponPawn.LoopIfNeeded('Minigun_Idle', 1.0000000);
	Focus = Enemy;
	MountedWeaponPawn.RotationRate = MountedWeaponPawn.MountedWeaponRotationRate;
	MountedWeaponPawn.SetPressingFire(true);
	__NFUN_280__(GetRangeValue(FireDuration), true);
	return;
}
