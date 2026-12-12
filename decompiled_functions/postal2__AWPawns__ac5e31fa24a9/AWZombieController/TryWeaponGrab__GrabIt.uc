Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.TryWeaponGrab.GrabIt'
function GrabIt()
{
	// End:0x97
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2WeaponPickup(Focus), none), __NFUN_129__(Focus.bDeleteMe)), __NFUN_176__(__NFUN_225__(__NFUN_216__(Pawn.Location, Focus.Location)), __NFUN_171__(float(2), Focus.CollisionRadius))))
	{
		ZPawn.bCanPickupInventory = true;
		Focus.Touch(ZPawn);
		ZPawn.bCanPickupInventory = false;
	}
	return;
}
