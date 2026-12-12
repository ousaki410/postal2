Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckWipeFace'
function CheckWipeFace()
{
	local byte StateChange;

	// End:0x38
	if(MyPawn.HeadIsDripping())
	{
		StateChange = 1;
		// End:0x2D
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		GotoStateSave('WipeFace');
	}
	return;
}
