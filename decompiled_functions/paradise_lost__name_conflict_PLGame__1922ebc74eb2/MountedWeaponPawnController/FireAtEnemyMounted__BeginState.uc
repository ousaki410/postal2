Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.FireAtEnemyMounted.BeginState'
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
