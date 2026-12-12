Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.HolidaySpawnerBase.AddController'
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
