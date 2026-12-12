Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.catinv.AddController'
function AddController()
{
	local @NULL newcat;

	// End:0x9E
	if(__NFUN_130__(__NFUN_114__(newcat.Controller, none), __NFUN_151__(newcat.Health, 0)))
	{
		// End:0x5E
		if(__NFUN_119__(newcat.ControllerClass, none))
		{
			newcat.Controller = __NFUN_278__(newcat.ControllerClass);
		}
		// End:0x8F
		if(__NFUN_119__(newcat.Controller, none))
		{
			newcat.Controller.Possess(newcat);
		}
		newcat.CheckForAIScript();
	}
	return;
}
