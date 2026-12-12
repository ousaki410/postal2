Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Protestors.PreBeginPlay'
event PreBeginPlay()
{
	local Class UseClass;

	// End:0xE4
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Boltons[0].StaticMesh, ExpectedProtestSign), __NFUN_119__(Boltons[0].Skin, none)), __NFUN_119__(Boltons[0].Skin, DefaultProtestTex)))
	{
		Boltons[0].bInActive = true;
		ProtestSignSkin = Boltons[0].Skin;
		// End:0xE4
		if(__NFUN_154__(BaseEquipment.Length, 1))
		{
			UseClass = Class<Inventory>(DynamicLoadObject(ProtestSignClass, Class'Core.Class'));
			// End:0xE4
			if(__NFUN_119__(UseClass, none))
			{
				BaseEquipment.Length = 2;
				BaseEquipment[1].WeaponClass = BaseEquipment[0].WeaponClass;
				BaseEquipment[0].WeaponClass = UseClass;
				CloseWeaponIndex = 0;
				FarWeaponIndex = 1;
				WeapChangeDist = 150.0000000;
			}
		}
	}
	super(P2MoCapPawn).PreBeginPlay();
	return;
}
