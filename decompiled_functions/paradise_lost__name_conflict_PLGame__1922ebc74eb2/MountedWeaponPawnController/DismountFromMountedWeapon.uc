Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.DismountFromMountedWeapon'
function DismountFromMountedWeapon()
{
	Pawn.bCollideWorld = true;
	// End:0x39
	if(__NFUN_119__(MountedWeapon, none))
	{
		MountedWeapon.MountedWeaponTrigger.UsedBy(Pawn);
	}
	// End:0x55
	if(__NFUN_119__(MountedWeaponPawn, none))
	{
		MountedWeaponPawn.bUsingMountedWeapon = false;
	}
	return;
}
