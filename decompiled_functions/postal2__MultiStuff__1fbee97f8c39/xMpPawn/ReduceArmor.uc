Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.xMpPawn.ReduceArmor'
function ReduceArmor()
{
	local float ArmorDamage;

	// End:0x169
	if(__NFUN_151__(Health, 0))
	{
		UseMax = Class<KevlarPickup>(P2Player(Controller).HudArmorClass.default.PickupClass).default.ArmorAmount;
		beforeper = __NFUN_172__(Armor, UseMax);
		super(PersonPawn).ReduceArmor(ArmorDamage, HitLocation);
		afterper = __NFUN_172__(Armor, UseMax);
		// End:0x169
		if(__NFUN_130__(__NFUN_119__(P2Player(Controller), none), __NFUN_177__(Armor, float(0))))
		{
			// End:0xFD
			if(__NFUN_130__(__NFUN_177__(beforeper, 0.6700000), __NFUN_178__(afterper, 0.6700000)))
			{
				DestoryArmorMesh();
				ArmorMesh = __NFUN_278__(Class<KevlarInv>(P2Player(Controller).HudArmorClass).default.ArmorMeshClassDam1, self);
				// End:0xFA
				if(__NFUN_119__(ArmorMesh, none))
				{
					AttachToBone(ArmorMesh, 'MALE01 spine1');
				}				
			}
			else
			{
				// End:0x169
				if(__NFUN_130__(__NFUN_177__(beforeper, 0.3300000), __NFUN_178__(afterper, 0.3300000)))
				{
					DestoryArmorMesh();
					ArmorMesh = __NFUN_278__(Class<KevlarInv>(P2Player(Controller).HudArmorClass).default.ArmorMeshClassDam2, self);
					// End:0x169
					if(__NFUN_119__(ArmorMesh, none))
					{
						AttachToBone(ArmorMesh, 'MALE01 spine1');
					}
				}
			}
		}
	}
	// End:0x17C
	if(__NFUN_180__(Armor, float(0)))
	{
		DestoryArmorMesh();
	}
	return;
}
