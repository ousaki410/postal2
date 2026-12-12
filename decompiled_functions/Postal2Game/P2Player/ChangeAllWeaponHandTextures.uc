Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.ChangeAllWeaponHandTextures'
function ChangeAllWeaponHandTextures()
{
	local @NULL NewHandsTexture;

	Inv = Pawn.Inventory;
	J0x14:

	// End:0x82 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x52
		if(__NFUN_119__(P2Weapon(Inv), none))
		{
			P2Weapon(Inv).ChangeHandTexture(NewHandsTexture, DefaultHandsTexture, NewFootTexture);
		}
		Inv = Inv.Inventory;
		__NFUN_165__(Count);
		// End:0x7F
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0x82;
		}
		// [Loop Continue]
		goto J0x14;
	}
	J0x82:

	// End:0xD9
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Pawn), none), __NFUN_119__(P2Pawn(Pawn).MyFoot, none)))
	{
		P2Pawn(Pawn).MyFoot.ChangeHandTexture(NewHandsTexture, DefaultHandsTexture, NewFootTexture);
	}
	return;
}
