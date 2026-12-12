Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DaveController.Tick'
simulated event Tick()
{
	local float Delta;

	super(Actor).Tick(Delta);
	ThePlayer = P2GameInfoSingle(Level.Game).GetPlayer();
	// End:0x101
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(ThePlayer, none), __NFUN_119__(ThePlayer.Pawn, none)), __NFUN_178__(__NFUN_186__(__NFUN_225__(__NFUN_216__(Pawn.Location, ThePlayer.Pawn.Location))), 250.0000000)), __NFUN_119__(ThePlayer.InterestPawn, MyPawn)), __NFUN_129__(__NFUN_281__('TalkingWithSomeoneMaster'))))
	{
		ThePlayer.InterestPawn = MyPawn;
		ThePlayer.SwitchToThisPowerup(int(InterestInventoryClass.default.InventoryGroup), int(InterestInventoryClass.default.GroupOffset));
		ThePlayer.UpdateHudInvHints();
	}
	return;
}
