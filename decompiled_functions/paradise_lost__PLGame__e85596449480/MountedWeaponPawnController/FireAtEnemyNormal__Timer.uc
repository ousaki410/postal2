Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.FireAtEnemyNormal.Timer'
function Timer()
{
	// End:0x65
	if(__NFUN_119__(Pawn.Weapon, none))
	{
		Pawn.Weapon.TraceFire(Pawn.Weapon.TraceAccuracy, 0.0000000, 0.0000000);
		Pawn.Weapon.LocalFire();
	}
	return;
}
