Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.xMpPawn.UsingNewArmor'
function UsingNewArmor()
{
	local @NULL HudArmorIcon;

	super(P2Pawn).UsingNewArmor(HudArmorIcon, HudArmorClass);
	// End:0x182
	if(__NFUN_132__(__NFUN_114__(ArmorMesh, none), __NFUN_119__(Class<KevlarInv>(HudArmorClass).default.ArmorMeshClassClean, ArmorMesh.Class)))
	{
		DestoryArmorMesh();
		UseMax = Class<KevlarPickup>(HudArmorClass.default.PickupClass).default.ArmorAmount;
		ArmorPer = __NFUN_172__(Armor, UseMax);
		// End:0xC7
		if(__NFUN_177__(ArmorPer, 0.6700000))
		{
			ArmorMesh = __NFUN_278__(Class<KevlarInv>(HudArmorClass).default.ArmorMeshClassClean, self);
			// End:0xC4
			if(__NFUN_119__(ArmorMesh, none))
			{
				AttachToBone(ArmorMesh, 'MALE01 spine1');
			}			
		}
		else
		{
			// End:0x136
			if(__NFUN_130__(__NFUN_178__(ArmorPer, 0.6700000), __NFUN_177__(ArmorPer, 0.3300000)))
			{
				DestoryArmorMesh();
				ArmorMesh = __NFUN_278__(Class<KevlarInv>(P2Player(Controller).HudArmorClass).default.ArmorMeshClassDam1, self);
				// End:0x133
				if(__NFUN_119__(ArmorMesh, none))
				{
					AttachToBone(ArmorMesh, 'MALE01 spine1');
				}				
			}
			else
			{
				DestoryArmorMesh();
				ArmorMesh = __NFUN_278__(Class<KevlarInv>(P2Player(Controller).HudArmorClass).default.ArmorMeshClassDam2, self);
				// End:0x182
				if(__NFUN_119__(ArmorMesh, none))
				{
					AttachToBone(ArmorMesh, 'MALE01 spine1');
				}
			}
		}
	}
	return;
}
