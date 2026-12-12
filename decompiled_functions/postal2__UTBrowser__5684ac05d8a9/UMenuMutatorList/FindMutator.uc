Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorList.FindMutator'
function FindMutator()
{
	local string FindMutatorClass;

	i = UMenuMutatorList(Next);
	J0x10:

	// End:0x55 [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x39
		if(__NFUN_124__(i.MutatorClass, FindMutatorClass))
		{
			return i;
		}
		i = UMenuMutatorList(i.Next);
		// [Loop Continue]
		goto J0x10;
	}
	return none;
	return;
}
