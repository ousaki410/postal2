Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.AddController'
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
