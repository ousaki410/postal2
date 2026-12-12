Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GSelectWeapon.Notify_SlideBack'
function Notify_SlideBack()
{
	// End:0x2B
	if(Instigator.IsHumanControlled())
	{
		Instigator.__NFUN_264__(SlideBackSound, 2, 1.0000000, true);
	}
	return;
}
