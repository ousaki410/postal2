Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.DynamiteProjectile.MakeWickfire'
function MakeWickfire()
{
	// End:0x7E
	if(__NFUN_114__(wickfire, none))
	{
		// End:0x4F
		if(Level.Game.bIsSingleplayer)
		{
			wickfire = __NFUN_278__(Class'EDStuff.DynamiteSparkler', Owner,, Location);
			wickfire.__NFUN_298__(self);			
		}
		else
		{
			wickfire = __NFUN_278__(Class'EDStuff.DynamiteSparkler', self,, Location);
		}
		__NFUN_264__(DynamiteFuse, 1, 3.0000000, false, 64.0000000, 1.0000000);
	}
	return;
}
