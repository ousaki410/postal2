Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.Possess'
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
