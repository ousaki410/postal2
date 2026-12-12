Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.KarmaGun'
exec function KarmaGun()
{
	local @NULL thisinv;

	// End:0x18
	if(__NFUN_129__(RecordCheater("KarmaGun", true)))
	{
		return;
	}
	thisinv = P2Pawn(Outer.Pawn).CreateInventoryByClass(Class'Postal2Extras.P2EHandsWeapon');
	// End:0x162
	if(__NFUN_119__(thisinv, none))
	{
		Outer.Pawn.PendingWeapon = Weapon(thisinv);
		P2Weapon(Outer.Pawn.PendingWeapon).SetReadyForUse(true);
		// End:0xEF
		if(__NFUN_132__(__NFUN_114__(Outer.Pawn.Weapon, none), Outer.Pawn.Weapon.bDeleteMe))
		{
			Outer.Pawn.ChangedWeapon();
		}
		// End:0x162
		if(__NFUN_130__(__NFUN_119__(Outer.Pawn.Weapon, Outer.Pawn.PendingWeapon), __NFUN_119__(Outer.Pawn.PendingWeapon, none)))
		{
			Outer.Pawn.Weapon.PutDown();
		}
	}
	return;
}
