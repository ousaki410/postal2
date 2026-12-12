Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AIScript.SpawnControllerFor'
function SpawnControllerFor()
{
	local @NULL P;

	// End:0x3B
	if(__NFUN_114__(ControllerClass, none))
	{
		// End:0x21
		if(__NFUN_114__(P.ControllerClass, none))
		{
			return;
		}
		C = __NFUN_278__(P.ControllerClass);		
	}
	else
	{
		C = __NFUN_278__(ControllerClass);
	}
	C.MyScript = self;
	C.Possess(P);
	return;
}
