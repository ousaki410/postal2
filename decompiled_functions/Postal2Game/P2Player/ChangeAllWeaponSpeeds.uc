Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.ChangeAllWeaponSpeeds'
function ChangeAllWeaponSpeeds()
{
	local float newspeed;

	// End:0x35
	if(P2GameInfoSingle(Level.Game).TheGameState.bTheQuick)
	{
		__NFUN_182__(newspeed, 10.0000000);
	}
	Inv = Pawn.Inventory;
	J0x49:

	// End:0x94 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x7D
		if(__NFUN_119__(P2Weapon(Inv), none))
		{
			P2Weapon(Inv).ChangeSpeed(newspeed);
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x49;
	}
	// End:0xE1
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Pawn), none), __NFUN_119__(P2Pawn(Pawn).MyFoot, none)))
	{
		P2Pawn(Pawn).MyFoot.ChangeSpeed(newspeed);
	}
	return;
}
