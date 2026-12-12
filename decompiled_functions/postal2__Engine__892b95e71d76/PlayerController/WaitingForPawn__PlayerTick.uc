Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.WaitingForPawn.PlayerTick'
function PlayerTick()
{
	local float DeltaTime;

	global.PlayerTick(DeltaTime);
	// End:0x2F
	if(__NFUN_119__(Pawn, none))
	{
		Pawn.Controller = self;
		ClientReStart();		
	}
	else
	{
		// End:0x5E
		if(__NFUN_132__(__NFUN_178__(TimerRate, 0.0000000), __NFUN_177__(TimerRate, 1.0000000)))
		{
			__NFUN_280__(0.2000000, true);
			AskForPawn();
		}
	}
	return;
}
