Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.HandlePickupQuery'
function HandlePickupQuery()
{
	local @NULL item;

	CheckType = item.InventoryType;
	// End:0x7A
	if(__NFUN_130__(__NFUN_130__(P2GameInfo(Level.Game).InNightmareMode(), __NFUN_119__(P2PowerupPickup(item), none)), __NFUN_119__(P2PowerupPickup(item).NightmareInventoryType, none)))
	{
		CheckType = P2PowerupPickup(item).NightmareInventoryType;
	}
	// End:0x282
	if(__NFUN_114__(Class, CheckType))
	{
		TransferState(P2PowerupPickup(item));
		// End:0x160
		if(__NFUN_119__(Pawn(Owner), none))
		{
			// End:0x160
			if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Pawn(Owner).SelectedItem, none), __NFUN_114__(PlayerController(Pawn(Owner).Controller), none)), __NFUN_129__(PlayerController(Pawn(Owner).Controller).bNeverSwitchItemOnPickup)))
			{
				Pawn(Owner).SelectedItem = self;
				// End:0x160
				if(__NFUN_119__(P2Player(Pawn(Owner).Controller), none))
				{
					P2Player(Pawn(Owner).Controller).InvChanged();
				}
			}
		}
		// End:0x280
		if(SameAsMe(item))
		{
			checkg = P2GameInfoSingle(Level.Game);
			ppick = P2PowerupPickup(item);
			// End:0x1F1
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(checkg, none), __NFUN_119__(ppick, none)), ppick.bUseForErrands))
			{
				checkg.CheckForErrandCompletion(ppick, none, Instigator, P2Player(Instigator.Controller), false);
			}
			// End:0x221
			if(__NFUN_151__(item.Skins.Length, 0))
			{
				pickupskin = Texture(item.Skins[0]);
			}
			AddAmount(int(P2PowerupPickup(item).AmountToAdd), pickupskin, item.StaticMesh, P2PowerupPickup(item).Tainted);
			item.AnnouncePickup(Pawn(Owner));
			return true;			
		}
		else
		{
			return false;
		}
	}
	// End:0x28F
	if(__NFUN_114__(Inventory, none))
	{
		return false;
	}
	return Inventory.HandlePickupQuery(item);
	return;
}
