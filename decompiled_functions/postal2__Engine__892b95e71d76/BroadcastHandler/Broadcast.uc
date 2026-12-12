Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.BroadcastHandler.Broadcast'
function Broadcast()
{
	local @NULL Sender;

	// End:0x19
	if(__NFUN_129__(AllowsBroadcast(Sender, __NFUN_125__(Msg))))
	{
		return;
	}
	// End:0x45
	if(__NFUN_119__(Pawn(Sender), none))
	{
		PRI = Pawn(Sender).PlayerReplicationInfo;		
	}
	else
	{
		// End:0x6E
		if(__NFUN_119__(Controller(Sender), none))
		{
			PRI = Controller(Sender).PlayerReplicationInfo;
		}
	}
	C = Level.ControllerList;
	J0x82:

	// End:0xD9 [Loop If]
	if(__NFUN_119__(C, none))
	{
		P = PlayerController(C);
		// End:0xC2
		if(__NFUN_119__(P, none))
		{
			BroadcastText(PRI, P, Msg, Type);
		}
		C = C.nextController;
		// [Loop Continue]
		goto J0x82;
	}
	return;
}
