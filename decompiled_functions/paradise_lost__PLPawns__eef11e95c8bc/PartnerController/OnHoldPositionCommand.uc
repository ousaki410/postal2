Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.OnHoldPositionCommand'
function OnHoldPositionCommand()
{
	local @NULL HoldLocation;

	CurrentCommand = PendingCommand;
	PendingCommand = 0;
	PartnerPawn(Pawn).PlayDialog_AcceptCommand();
	// End:0x4A
	if(IsPointReachable(HoldLocation))
	{
		HoldPositionLocation = HoldLocation;
		__NFUN_113__('MoveToHoldPosition');		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(string(self), ": HoldPosition is unreachable"));
	}
	return;
}
