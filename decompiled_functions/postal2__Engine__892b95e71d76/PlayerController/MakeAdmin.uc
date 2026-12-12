Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.MakeAdmin'
function MakeAdmin()
{
	// End:0xB6
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(AdminManager, none), __NFUN_119__(Level, none)), __NFUN_119__(Level.Game, none)), __NFUN_119__(Level.Game.AccessControl, none)))
	{
		// End:0x8C
		if(__NFUN_114__(Level.Game.AccessControl.AdminClass, none))
		{
			__NFUN_231__("AdminClass is None");			
		}
		else
		{
			AdminManager = new Level.Game.AccessControl.AdminClass;
		}
	}
	return;
}
