Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.ViewmodelSettingsUpdated'
static simulated function ViewmodelSettingsUpdated()
{
	local @NULL Player;

	__NFUN_231__(__NFUN_112__(string(Player), " xPatch: Weapon settings updated "));
	// End:0xB8
	if(__NFUN_130__(__NFUN_119__(Player, none), __NFUN_119__(Player.Pawn, none)))
	{
		Inv = Player.Pawn.Inventory;
		J0x6C:

		// End:0xB8 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			// End:0xA1
			if(__NFUN_119__(P2Weapon(Inv), none))
			{
				P2Weapon(Inv).xSetupSettings(Defaults);
			}
			Inv = Inv.Inventory;
			// [Loop Continue]
			goto J0x6C;
		}
	}
	return;
}
