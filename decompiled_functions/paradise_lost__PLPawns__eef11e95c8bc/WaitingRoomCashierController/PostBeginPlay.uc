Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.WaitingRoomCashierController.PostBeginPlay'
event PostBeginPlay()
{
	local @NULL UseBoard;

	usedist = 1000000.0000000;
	// End:0x77
	foreach __NFUN_313__(Class'PLBase.NowServingBoard', UseBoard)
	{
		// End:0x76
		if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Pawn.Location, UseBoard.Location)), usedist))
		{
			usedist = __NFUN_225__(__NFUN_216__(Pawn.Location, UseBoard.Location));
			MyBoard = UseBoard;
		}		
	}	
	// End:0xE0
	if(__NFUN_114__(MyBoard, none))
	{
		__NFUN_232__(__NFUN_168__(string(self), "HAS NO WAITING ROOM BOARD!!!!!==================================================="));		
	}
	else
	{
		__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "initialized using waiting room board"), string(MyBoard)));
	}
	return;
}
