Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	aPawn.__NFUN_3970__(1);
	MountedWeaponPawn = PLMountedWeaponPawn(aPawn);
	MountedWeaponPawn.AddDefaultInventory();
	MountedWeapon = GetMountedWeapon();
	MountedWeaponPathNode = GetMountedWeaponPathNode();
	PopulateNormalFiringNodes();
	// End:0x70
	if(bTargetPlayerImmediately)
	{
		AddTimer(0.1000000, 'GetPlayerPawn', false);
	}
	// End:0xA0
	if(__NFUN_130__(__NFUN_119__(MountedWeaponPawn, none), __NFUN_154__(int(MountedWeaponPawn.PawnInitialState), int(12))))
	{
		__NFUN_113__('MoveToMountedWeapon');		
	}
	else
	{
		__NFUN_113__('IdleNormal');
	}
	return;
}
