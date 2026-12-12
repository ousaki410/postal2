Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupPickup.SpawnCopy'
function SpawnCopy()
{
	local @NULL Other;

	// End:0x20
	if(__NFUN_119__(Inventory, none))
	{
		Copy = Inventory;
		Inventory = none;		
	}
	else
	{
		// End:0x7F
		if(__NFUN_130__(__NFUN_130__(P2GameInfo(Level.Game).InNightmareMode(), __NFUN_119__(NightmareInventoryType, none)), __NFUN_129__(bUseForErrands)))
		{
			Copy = __NFUN_278__(NightmareInventoryType, Other,,, rot(0, 0, 0));			
		}
		else
		{
			Copy = __NFUN_278__(InventoryType, Other,,, rot(0, 0, 0));
		}
	}
	Copy.GiveTo(Other);
	// End:0xD3
	if(__NFUN_151__(Skins.Length, 0))
	{
		pickupskin = Texture(Skins[0]);
	}
	ppinv = P2PowerupInv(Copy);
	ppinv.AddAmount(int(AmountToAdd), pickupskin, StaticMesh, Tainted);
	checkg = P2GameInfoSingle(Level.Game);
	// End:0x15F
	if(__NFUN_119__(checkg, none))
	{
		// End:0x15F
		if(bUseForErrands)
		{
			checkg.CheckForErrandCompletion(self, none, Other, P2Player(Other.Controller), false);
		}
	}
	// End:0x17C
	if(bAutoActivateOnce)
	{
		ppinv.bAutoActivate = true;		
	}
	else
	{
		// End:0x196
		if(default.bAutoActivateOnce)
		{
			ppinv.bAutoActivate = false;
		}
	}
	// End:0x1B1
	if(__NFUN_119__(ppinv, none))
	{
		ppinv.TransferState(self);
	}
	return Copy;
	return;
}
