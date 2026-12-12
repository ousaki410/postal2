Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.RemoveOrbitHead'
function RemoveOrbitHead()
{
	local @NULL ghead;

	i = 0;
	J0x07:

	// End:0x58 [Loop If]
	if(__NFUN_150__(i, orbitheads.Length))
	{
		// End:0x4E
		if(__NFUN_130__(__NFUN_119__(orbitheads[i], none), __NFUN_114__(orbitheads[i], ghead)))
		{
			orbitheads.Remove(i, 1);
			// [Explicit Break]
			goto J0x58;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x58:

	return;
}
