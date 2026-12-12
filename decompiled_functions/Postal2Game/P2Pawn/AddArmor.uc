Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.AddArmor'
function AddArmor()
{
	local float ArmorAdd;

	// End:0x7C
	if(__NFUN_119__(P2Player(Controller), none))
	{
		// End:0x28
		if(__NFUN_180__(UseArmorMax, float(0)))
		{
			UseArmorMax = ArmorMax;
		}
		// End:0x7C
		if(__NFUN_130__(__NFUN_176__(Armor, UseArmorMax), __NFUN_151__(Health, 0)))
		{
			__NFUN_184__(Armor, ArmorAdd);
			// End:0x6A
			if(__NFUN_177__(Armor, UseArmorMax))
			{
				Armor = UseArmorMax;
			}
			UsingNewArmor(HudArmorIcon, HudArmorClass);
			return true;
		}
	}
	return false;
	return;
}
