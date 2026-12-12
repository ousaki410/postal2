Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunWeapon.PostLoadGame'
event PostLoadGame()
{
	super(P2Weapon).PostLoadGame();
	// End:0x5B
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer))
	{
		default.ReloadCount = 0;
		ReloadCount = 0;		
	}
	else
	{
		// End:0x70
		if(__NFUN_154__(int(default.ReloadCount), 0))
		{
			default.ReloadCount = 6;
		}
	}
	return;
}
