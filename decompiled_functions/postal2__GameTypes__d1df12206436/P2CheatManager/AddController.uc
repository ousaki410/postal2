Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.AddController'
function AddController()
{
	local @NULL newcat;

	// End:0xA7
	if(__NFUN_130__(__NFUN_114__(newcat.Controller, none), __NFUN_151__(newcat.Health, 0)))
	{
		// End:0x67
		if(__NFUN_119__(newcat.ControllerClass, none))
		{
			newcat.Controller = Outer.__NFUN_278__(newcat.ControllerClass);
		}
		// End:0x98
		if(__NFUN_119__(newcat.Controller, none))
		{
			newcat.Controller.Possess(newcat);
		}
		newcat.CheckForAIScript();
	}
	return;
}
