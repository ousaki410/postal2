Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MrDKNadeWeapon.AttachFPPart'
simulated function AttachFPPart()
{
	local @NULL PC;

	P = Pawn(Owner);
	PC = PlayerController(P.Controller);
	// End:0x9C
	if(__NFUN_130__(__NFUN_130__(P.IsLocallyControlled(), __NFUN_119__(PC, none)), __NFUN_129__(PC.bBehindView)))
	{
		// End:0x8C
		if(__NFUN_114__(Krotch, none))
		{
			Krotch = __NFUN_278__(Class'Inventory.MrDKNade', self);
			Krotch.AmbientGlow = AmbientGlow;
		}
		AttachToBone(Krotch, 'k');
	}
	// End:0xD7
	if(__NFUN_130__(__NFUN_119__(Krotch, none), __NFUN_254__(Krotch.AttachmentBone, 'None')))
	{
		Krotch.Skins[0] = InvisSkinTex;
	}
	return;
}
