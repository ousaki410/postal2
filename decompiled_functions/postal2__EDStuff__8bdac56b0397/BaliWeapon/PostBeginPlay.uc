Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BaliWeapon.PostBeginPlay'
function PostBeginPlay()
{
	local float diffoffset;

	super(P2Weapon).PostBeginPlay();
	// End:0x74
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
	{
		diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
		// End:0x74
		if(__NFUN_177__(diffoffset, float(1)))
		{
			bNoHudReticle = true;
		}
	}
	return;
}
