Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.CatLauncherWeapon.AddController'
function AddController()
{
	local @NULL newcat;

	// End:0xE3
	if(__NFUN_130__(__NFUN_114__(newcat.Controller, none), __NFUN_151__(newcat.Health, 0)))
	{
		// End:0x5E
		if(__NFUN_119__(newcat.ControllerClass, none))
		{
			newcat.Controller = __NFUN_278__(newcat.ControllerClass);
		}
		// End:0xD4
		if(__NFUN_119__(newcat.Controller, none))
		{
			newcat.Controller.Possess(newcat);
			// End:0xBB
			if(__NFUN_119__(CatRocketPawn(newcat), none))
			{
				newcat.Controller.__NFUN_113__('FallingStartDervishRocket');				
			}
			else
			{
				newcat.Controller.__NFUN_113__('FallingFar');
			}
		}
		newcat.CheckForAIScript();
	}
	return;
}
