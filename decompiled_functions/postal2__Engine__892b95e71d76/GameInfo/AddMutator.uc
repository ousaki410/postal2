Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.AddMutator'
function AddMutator()
{
	local string mutname;

	mutClass = Class<Mutator>(DynamicLoadObject(mutname, Class'Core.Class'));
	// End:0x28
	if(__NFUN_114__(mutClass, none))
	{
		return;
	}
	// End:0x9A
	if(__NFUN_130__(__NFUN_123__(mutClass.default.GroupName, ""), __NFUN_119__(BaseMutator, none)))
	{
		mut = BaseMutator;
		J0x55:

		// End:0x9A [Loop If]
		if(__NFUN_119__(mut, none))
		{
			// End:0x83
			if(__NFUN_122__(mut.GroupName, mutClass.default.GroupName))
			{
				return;
			}
			mut = mut.NextMutator;
			// [Loop Continue]
			goto J0x55;
		}
	}
	mut = __NFUN_278__(mutClass);
	// End:0xB5
	if(__NFUN_114__(mut, none))
	{
		return;
	}
	mut.bUserAdded = bUserAdded;
	// End:0xE4
	if(__NFUN_114__(BaseMutator, none))
	{
		BaseMutator = mut;		
	}
	else
	{
		BaseMutator.AddMutator(mut);
	}
	return;
}
