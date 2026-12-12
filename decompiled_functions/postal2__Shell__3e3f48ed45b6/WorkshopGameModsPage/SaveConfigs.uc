Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameModsPage.SaveConfigs'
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
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Shell.WorkshopStartGameCW MutatorList"), MutatorList));
	GetPlayerOwner().__NFUN_546__("Mutator", MutatorList, false);
	return;
}
