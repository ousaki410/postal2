Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.DownWeapon.BeginState'
simulated function BeginState()
{
	// End:0x27
	if(__NFUN_130__(HasAmmo(), __NFUN_119__(ThirdPersonActor, none)))
	{
		ThirdPersonActor.bHidden = false;
	}
	// End:0x6A
	if(__NFUN_130__(__NFUN_119__(Instigator.PendingWeapon, none), __NFUN_154__(int(Instigator.PendingWeapon.InventoryGroup), int(InventoryGroup))))
	{
		bLastSelected = false;
	}
	super.BeginState();
	return;
}
