Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.ObjectPool.AllocateObject'
simulated function AllocateObject()
{
	local Class ObjectClass;

	ObjectIndex = 0;
	J0x07:

	// End:0x5F [Loop If]
	if(__NFUN_150__(ObjectIndex, Objects.Length))
	{
		// End:0x55
		if(__NFUN_114__(Objects[ObjectIndex].Class, ObjectClass))
		{
			Result = Objects[ObjectIndex];
			Objects.Remove(ObjectIndex, 1);
			// [Explicit Break]
			goto J0x5F;
		}
		__NFUN_165__(ObjectIndex);
		// [Loop Continue]
		goto J0x07;
	}
	J0x5F:

	// End:0x7D
	if(__NFUN_114__(Result, none))
	{
		Result = new (Outer) ObjectClass;
	}
	return Result;
	return;
}
