Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.RobbedInv.StealThisItem'
function StealThisItem()
{
	local @NULL StealMe;

	// End:0xB4
	if(__NFUN_119__(P2PowerupInv(StealMe), none))
	{
		// End:0xB1
		if(__NFUN_129__(P2PowerupInv(StealMe).bCannotBeStolen))
		{
			StolenPowerups.Insert(0, 1);
			StolenPowerups[0].PowerupClass = Class<P2PowerupInv>(StealMe.Class);
			StolenPowerups[0].Amount = P2PowerupInv(StealMe).Amount;
			P2PowerupInv(StealMe).bThrowIndividually = false;
			StealMe.DetachFromPawn(DudePawn);
			DudePawn.DeleteInventory(StealMe);
			return true;
		}		
	}
	else
	{
		// End:0x1BA
		if(__NFUN_119__(P2Weapon(StealMe), none))
		{
			// End:0x1BA
			if(__NFUN_129__(P2Weapon(StealMe).bCannotBeStolen))
			{
				StolenWeapons.Insert(0, 1);
				StolenWeapons[0].WeaponClass = Class<P2Weapon>(StealMe.Class);
				StolenWeapons[0].AmmoAmount = Weapon(StealMe).AmmoType.AmmoAmount;
				Weapon(StealMe).AmmoType.AmmoAmount = 0;
				Weapon(StealMe).AmmoType.DetachFromPawn(DudePawn);
				DudePawn.DeleteInventory(Weapon(StealMe).AmmoType);
				StealMe.DetachFromPawn(DudePawn);
				DudePawn.DeleteInventory(StealMe);
				return true;
			}
		}
	}
	return false;
	return;
}
