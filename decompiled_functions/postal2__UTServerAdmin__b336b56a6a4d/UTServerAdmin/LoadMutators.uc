Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.LoadMutators'
function LoadMutators()
{
	local int NumMutatorClasses;

	ExcludeMutators = none;
	Level.GetNextIntDesc("Engine.Mutator", 0, NextMutator, NextDesc);
	J0x31:

	// End:0x129 [Loop If]
	if(__NFUN_130__(__NFUN_123__(NextMutator, ""), __NFUN_150__(NumMutatorClasses, 50)))
	{
		TempItem = new (none) Class'UTServerAdmin.ListItem';
		k = __NFUN_126__(NextDesc, ",");
		// End:0x90
		if(__NFUN_154__(k, -1))
		{
			TempItem.Tag = NextDesc;			
		}
		else
		{
			TempItem.Tag = __NFUN_128__(NextDesc, k);
		}
		TempItem.Data = NextMutator;
		// End:0xD8
		if(__NFUN_114__(ExcludeMutators, none))
		{
			ExcludeMutators = TempItem;			
		}
		else
		{
			ExcludeMutators.AddSortedElement(ExcludeMutators, TempItem);
		}
		__NFUN_165__(NumMutatorClasses);
		Level.GetNextIntDesc("Engine.Mutator", NumMutatorClasses, NextMutator, NextDesc);
		// [Loop Continue]
		goto J0x31;
	}
	IncludeMutators = none;
	M = Level.Game.BaseMutator.NextMutator;
	J0x156:

	// End:0x20B [Loop If]
	if(__NFUN_119__(M, none))
	{
		TempItem = ExcludeMutators.DeleteElement(ExcludeMutators, string(M.Class));
		// End:0x1C6
		if(__NFUN_119__(TempItem, none))
		{
			// End:0x1AF
			if(__NFUN_114__(IncludeMutators, none))
			{
				IncludeMutators = TempItem;				
			}
			else
			{
				IncludeMutators.AddElement(TempItem);
			}			
		}
		else
		{
			__NFUN_231__(__NFUN_168__("Unknown Mutator in use: ", string(M.Class)));
		}
		M = M.NextMutator;
		// [Loop Continue]
		goto J0x156;
	}
	return;
}
