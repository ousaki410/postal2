Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherWeapon.AttachFPPart'
simulated function AttachFPPart()
{
	local @NULL PC;

	// End:0x167
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none), P2GameInfoSingle(Level.Game).xManager.bSteamGrenadeLauncher))
	{
		P = Pawn(Owner);
		PC = PlayerController(P.Controller);
		Skins[0] = HGSkinTex;
		// End:0x129
		if(__NFUN_130__(__NFUN_130__(P.IsLocallyControlled(), __NFUN_119__(PC, none)), __NFUN_129__(PC.bBehindView)))
		{
			// End:0xD2
			if(__NFUN_114__(HandGrenade, none))
			{
				HandGrenade = __NFUN_278__(Class'EDStuff.GrenadeLauncherFPAttachment', self);
			}
			// End:0x129
			if(__NFUN_119__(HandGrenade, none))
			{
				AttachToBone(HandGrenade, 'mesh_shellprojectile');
				HandGrenade.SetRelativeLocation(AttachLocation);
				HandGrenade.SetDrawScale(AttachScale);
				HandGrenade.AmbientGlow = AmbientGlow;
			}
		}
		// End:0x164
		if(__NFUN_130__(__NFUN_119__(HandGrenade, none), __NFUN_254__(HandGrenade.AttachmentBone, 'None')))
		{
			HandGrenade.Skins[0] = InvisSkinTex;
		}		
	}
	else
	{
		// End:0x189
		if(__NFUN_119__(Skins[0], default.Skins[0]))
		{
			Skins[0] = default.Skins[0];
		}
		// End:0x1B2
		if(__NFUN_119__(HandGrenade, none))
		{
			DetachFromBone(HandGrenade);
			HandGrenade.__NFUN_279__();
			HandGrenade = none;
		}
	}
	return;
}
