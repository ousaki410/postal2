Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.MP5Weapon.Notify_Cock'
function Notify_Cock()
{
	// End:0x2C
	if(Instigator.IsHumanControlled())
	{
		Instigator.__NFUN_264__(cocksound, 0, 1.0000000, true);
	}
	return;
}
