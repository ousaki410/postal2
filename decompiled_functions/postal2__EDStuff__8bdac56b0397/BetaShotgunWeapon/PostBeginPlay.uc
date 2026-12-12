Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunWeapon.PostBeginPlay'
function PostBeginPlay()
{
	local float diffoffset;

	super(P2Weapon).PostBeginPlay();
	// End:0x80
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
	{
		diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
		// End:0x80
		if(__NFUN_177__(diffoffset, float(0)))
		{
			__NFUN_161__(AI_BurstCountExtra, int(__NFUN_172__(diffoffset, float(2))));
		}
	}
	// End:0xD5
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer))
	{
		default.ReloadCount = 0;
		ReloadCount = 0;		
	}
	else
	{
		// End:0xEA
		if(__NFUN_154__(int(default.ReloadCount), 0))
		{
			default.ReloadCount = 6;
		}
	}
	HudHint1 = HudHint2;
	HudHint2 = "";
	return;
}
