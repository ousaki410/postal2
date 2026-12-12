Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.AddController'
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
