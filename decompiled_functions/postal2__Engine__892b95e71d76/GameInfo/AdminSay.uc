Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.AdminSay'
exec function AdminSay()
{
	local string Msg;

	C = Level.ControllerList;
	J0x14:

	// End:0xA6 [Loop If]
	if(__NFUN_119__(C, none))
	{
		// End:0x8F
		if(C.__NFUN_303__('PlayerController'))
		{
			PlayerController(C).ClearProgressMessages();
			PlayerController(C).SetProgressTime(6.0000000);
			PlayerController(C).SetProgressMessage(0, Msg, Class'Engine.Canvas'.static.MakeColor(255, 255, 255));
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
