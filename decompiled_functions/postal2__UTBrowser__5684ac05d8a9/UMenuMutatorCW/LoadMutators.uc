Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorCW.LoadMutators'
function LoadMutators()
{
	local int NumMutatorClasses;

	NextMutator = GetPlayerOwner().GetNextInt(MutatorBaseClass, 0);
	J0x1C:

	// End:0x125 [Loop If]
	if(__NFUN_130__(__NFUN_123__(NextMutator, ""), __NFUN_150__(NumMutatorClasses, 200)))
	{
		MutatorClass = Class<Mutator>(DynamicLoadObject(NextMutator, Class'Core.Class'));
		// End:0xD5
		if(__NFUN_119__(MutatorClass, none))
		{
			i = UMenuMutatorList(Exclude.Items.Append(Class'UTBrowser.UMenuMutatorList'));
			i.MutatorClass = NextMutator;
			i.MutatorName = MutatorClass.default.FriendlyName;
			i.MutatorDescription = MutatorClass.default.Description;			
		}
		else
		{
			__NFUN_232__(__NFUN_168__("Bad mutator INT file entry:", NextMutator));
		}
		__NFUN_165__(NumMutatorClasses);
		NextMutator = GetPlayerOwner().GetNextInt(MutatorBaseClass, NumMutatorClasses);
		// [Loop Continue]
		goto J0x1C;
	}
	MutatorList = BotmatchParent.MutatorList;
	J0x139:

	// End:0x232 [Loop If]
	if(__NFUN_123__(MutatorList, ""))
	{
		j = __NFUN_126__(MutatorList, ",");
		// End:0x17A
		if(__NFUN_154__(j, -1))
		{
			NextMutator = MutatorList;
			MutatorList = "";			
		}
		else
		{
			NextMutator = __NFUN_128__(MutatorList, j);
			MutatorList = __NFUN_127__(MutatorList, __NFUN_146__(j, 1));
		}
		i = UMenuMutatorList(Exclude.Items).FindMutator(NextMutator);
		// End:0x203
		if(__NFUN_119__(i, none))
		{
			i.Remove();
			Include.Items.AppendItem(i);			
		}
		else
		{
			__NFUN_231__(__NFUN_112__("Unknown mutator in mutator list: ", NextMutator));
		}
		// [Loop Continue]
		goto J0x139;
	}
	Exclude.Sort();
	// End:0x28C
	if(__NFUN_119__(Include.Items.Next, none))
	{
		Include.SetSelectedItem(UMenuMutatorList(Include.Items.Next));		
	}
	else
	{
		// End:0x2D4
		if(__NFUN_119__(Exclude.Items.Next, none))
		{
			Exclude.SetSelectedItem(UMenuMutatorList(Exclude.Items.Next));
		}
	}
	return;
}
