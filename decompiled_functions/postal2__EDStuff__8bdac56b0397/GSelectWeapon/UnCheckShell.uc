Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GSelectWeapon.UnCheckShell'
function UnCheckShell()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x4D [Loop If]
	if(__NFUN_150__(i, Skins.Length))
	{
		// End:0x43
		if(__NFUN_114__(default.Skins[i], ShellTex))
		{
			Skins[i] = default.Skins[i];
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
