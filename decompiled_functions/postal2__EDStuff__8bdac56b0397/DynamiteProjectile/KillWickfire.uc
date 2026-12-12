Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.DynamiteProjectile.KillWickfire'
function KillWickfire()
{
	// End:0x1E
	if(__NFUN_119__(wickfire, none))
	{
		wickfire.__NFUN_279__();
		wickfire = none;
	}
	// End:0x3F
	if(__NFUN_119__(DynamiteFuse, none))
	{
		__NFUN_264__(GrenadeBounce, 1, 0.0100000);
		DynamiteFuse = none;
	}
	return;
}
