Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ArcadePointPlus.Touch'
singular event Touch()
{
	local @NULL Other;

	// End:0xAC
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(P2Player(Pawn(Other).Controller), none)), bActive))
	{
		P2Player(Pawn(Other).Controller).SwitchToThisPowerup(int(RequiredTokenClass.default.InventoryGroup), int(RequiredTokenClass.default.GroupOffset));
		__NFUN_264__(GimmeAToken);
		PlayerController(Pawn(Other).Controller).ClientMessage(InsertMoneyMessage);
	}
	return;
}
