Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualCatableWeapon.SwapCatOn'
function SwapCatOn()
{
	// End:0xCD
	if(__NFUN_119__(P2WeaponAttachment(ThirdPersonActor), none))
	{
		P2WeaponAttachment(ThirdPersonActor).SwapCatOn();
		P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd.AmbientGlow = AmbientGlow;
		P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd.bStateControl = bCatStateControl;
		P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd.IdleAnim = CatIdleAnim;
		P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd.PlayIdleAnim();
		P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd.Skins[0] = CatSkin;
	}
	// End:0x1BE
	if(bAttachCat)
	{
		// End:0xE8
		if(DoSwapHands())
		{
			SwapHandsOld();			
		}
		else
		{
			SwapHandsNew();
		}
		// End:0x1BB
		if(__NFUN_114__(Cat, none))
		{
			Cat = __NFUN_278__(CatSilencerClass, Owner);
			AttachToBone(Cat, CatBoneName);
			Cat.SetRelativeLocation(CatRelativeLocation);
			Cat.SetRelativeRotation(CatRelativeRotation);
			Cat.SetDrawScale(CatScale);
			Cat.AmbientGlow = AmbientGlow;
			Cat.bStateControl = bCatStateControl;
			Cat.IdleAnim = CatIdleAnim;
			Cat.PlayIdleAnim();
			Cat.Skins[0] = CatSkin;
		}		
	}
	else
	{
		// End:0x1E9
		if(DoSwapHands())
		{
			// End:0x1DE
			if(__NFUN_119__(OldCatMesh, none))
			{
				LinkMesh(OldCatMesh, true);
			}
			bOldHands = true;			
		}
		else
		{
			// End:0x200
			if(__NFUN_119__(CatMesh, none))
			{
				LinkMesh(CatMesh, true);
			}
			bOldHands = false;
		}
	}
	SetLeftArmVisibility();
	// End:0x22E
	if(Class'Postal2Game.P2Player'.static.BloodMode())
	{
		MFTexture = MFBloodTexture;		
	}
	else
	{
		MFTexture = default.MFTexture;
	}
	ShotMarkerMade = none;
	BulletHitMarkerMade = none;
	PawnHitMarkerMade = Class'Postal2Game.PawnBeatenMarker';
	// End:0x26E
	if(__NFUN_129__(bAttachCat))
	{
		Skins[CatSkinIndex] = CatSkin;
	}
	return;
}
