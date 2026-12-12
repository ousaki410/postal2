Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.RemoveOrbitHead'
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

	// End:0x78
	if(__NFUN_152__(orbitheads.Length, 0))
	{
		AWCowBossController(Controller).NeedMoreHeads();
	}
	return;
}
