Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.ChangeName'
function ChangeName()
{
	local @NULL Other;

	// End:0x0E
	if(__NFUN_122__(S, ""))
	{
		return;
	}
	Other.PlayerReplicationInfo.SetPlayerName(S);
	// End:0xD5
	if(__NFUN_130__(bNameChange, __NFUN_119__(PlayerController(Other), none)))
	{
		C = Level.ControllerList;
		J0x5A:

		// End:0xD5 [Loop If]
		if(__NFUN_119__(C, none))
		{
			// End:0xBE
			if(__NFUN_130__(__NFUN_119__(PlayerController(C), none), __NFUN_119__(Viewport(PlayerController(C).Player), none)))
			{
				PlayerController(C).ReceiveLocalizedMessage(Class'Engine.GameMessage', 2, Other.PlayerReplicationInfo);
			}
			C = C.nextController;
			// [Loop Continue]
			goto J0x5A;
		}
	}
	return;
}
