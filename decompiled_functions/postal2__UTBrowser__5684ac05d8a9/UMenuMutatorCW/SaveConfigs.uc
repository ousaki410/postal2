Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorCW.SaveConfigs'
function SaveConfigs()
{
	local @NULL i;

	super(UWindowWindow).SaveConfigs();
	i = UMenuMutatorList(Include.Items.Next);
	J0x28:

	// End:0x92 [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x56
		if(__NFUN_122__(MutatorList, ""))
		{
			MutatorList = i.MutatorClass;			
		}
		else
		{
			MutatorList = __NFUN_112__(__NFUN_112__(MutatorList, ","), i.MutatorClass);
		}
		i = UMenuMutatorList(i.Next);
		// [Loop Continue]
		goto J0x28;
	}
	BotmatchParent.MutatorList = MutatorList;
	return;
}
