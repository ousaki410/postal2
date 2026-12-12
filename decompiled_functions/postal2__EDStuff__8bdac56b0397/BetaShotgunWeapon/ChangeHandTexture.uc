Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunWeapon.ChangeHandTexture'
simulated function ChangeHandTexture()
{
	local @NULL NewHandsTexture;

	GimpHands = Class'Inventory.GimpClothesInv'.default.HandsTexture;
	CopHands = Class'Inventory.CopClothesInv'.default.HandsTexture;
	// End:0x47
	if(__NFUN_114__(NewHandsTexture, GimpHands))
	{
		Skins[0] = BetaGimpHands;		
	}
	else
	{
		// End:0x66
		if(__NFUN_114__(NewHandsTexture, CopHands))
		{
			Skins[0] = BetaCopHands;			
		}
		else
		{
			Skins[0] = default.Skins[0];
		}
	}
	return;
}
