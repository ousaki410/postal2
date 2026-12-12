Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.LostSnaggedActor'
function LostSnaggedActor()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x50 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0x46
		if(__NFUN_114__(CaughtActors[i].Actor, Other))
		{
			CaughtActors[i].bLost = true;
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
