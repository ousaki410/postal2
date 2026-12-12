Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WaterBottleInv.DrankWater'
function DrankWater()
{
	local bool ReturnValue;

	// End:0xA7
	if(__NFUN_119__(Pawn(Owner), none))
	{
		Inv = Pawn(Owner).Inventory;
		J0x29:

		// End:0xA7 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0x90
			if(__NFUN_119__(UrethraAmmoInv(Inv), none))
			{
				// End:0x90
				if(__NFUN_150__(Ammunition(Inv).AmmoAmount, Ammunition(Inv).MaxAmmo))
				{
					Ammunition(Inv).AddAmmo(UrethraAmmoAdd);
					bDrank = true;
				}
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x29;
		}
	}
	return bDrank;
	return;
}
