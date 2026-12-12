Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PlagueWeapon.AfterItsTaken'
function AfterItsTaken()
{
	local @NULL checkpawn;

	// End:0x142
	if(__NFUN_124__(P2GameInfo(Level.Game).ParseLevelName(Level.GetLocalURL()), "police.fuk"))
	{
		__NFUN_231__(__NFUN_112__(string(self), " REMOVING me, because we don't give this back when they get sent to jail."));
		weapinv = P2Weapon(checkpawn.FindInventoryType(Class));
		// End:0x13F
		if(__NFUN_119__(weapinv, none))
		{
			weapinv.AmmoType.DetachFromPawn(weapinv.Instigator);
			weapinv.AmmoType.Instigator.DeleteInventory(weapinv.AmmoType);
			weapinv.DetachFromPawn(weapinv.Instigator);
			checkpawn.DeleteInventory(weapinv);
		}
		__NFUN_279__();
	}
	return;
}
