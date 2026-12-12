Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Protestors.AddDefaultInventory'
function AddDefaultInventory()
{
	local @NULL Inv;

	super(AWPerson).AddDefaultInventory();
	Inv = Inventory;
	J0x11:

	// End:0x5C [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x45
		if(__NFUN_119__(ProtestSignWeaponBase(Inv), none))
		{
			ProtestSignWeaponBase(Inv).ProtestSkin = ProtestSignSkin;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x11;
	}
	return;
}
