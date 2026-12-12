Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.SwitchToBestWeapon'
exec function SwitchToBestWeapon()
{
	// End:0x7D
	if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_132__(__NFUN_132__(__NFUN_119__(AnimalPawn(Attacker), none), Attacker.__NFUN_303__('AWZombie')), __NFUN_130__(__NFUN_119__(P2Weapon(Attacker.Weapon), none), __NFUN_151__(int(P2Weapon(Attacker.Weapon).ViolenceRank), 0)))))
	{
		super.SwitchToBestWeapon();		
	}
	else
	{
		WorkFloat = __NFUN_172__(MyPawn.GetTwitch(), float(3));
		SwitchToLastWeaponInGroup(int(Class'Inventory.BatonWeapon'.default.InventoryGroup));
	}
	return;
}
