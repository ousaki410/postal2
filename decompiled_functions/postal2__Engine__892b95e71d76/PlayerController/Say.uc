Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.Say'
exec function Say()
{
	local string Msg;

	// End:0xE3
	if(__NFUN_130__(PlayerReplicationInfo.bAdmin, __NFUN_122__(__NFUN_128__(Msg, 1), "#")))
	{
		Msg = __NFUN_234__(Msg, __NFUN_147__(__NFUN_125__(Msg), 1));
		C = Level.ControllerList;
		J0x4F:

		// End:0xE1 [Loop If]
		if(__NFUN_119__(C, none))
		{
			// End:0xCA
			if(C.__NFUN_303__('PlayerController'))
			{
				PlayerController(C).ClearProgressMessages();
				PlayerController(C).SetProgressTime(5.0000000);
				PlayerController(C).SetProgressMessage(0, Msg, Class'Engine.Canvas'.static.MakeColor(200, 0, 0));
			}
			C = C.nextController;
			// [Loop Continue]
			goto J0x4F;
		}
		return;
	}
	Level.Game.Broadcast(self, Msg, 'Say');
	return;
}
