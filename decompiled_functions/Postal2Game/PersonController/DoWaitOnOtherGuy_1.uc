Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LegMotionToTarget.DoWaitOnOtherGuy'
function DoWaitOnOtherGuy()
{
	local name WaitState;

	bPreserveMotionValues = true;
	// End:0x57
	if(__NFUN_181__(lookcross, float(0)))
	{
		// End:0x3E
		if(__NFUN_176__(lookcross, float(0)))
		{
			MyPawn.PlayEyesLookLeftAnim(1.0000000, 0.5000000);			
		}
		else
		{
			MyPawn.PlayEyesLookRightAnim(1.0000000, 0.5000000);
		}
	}
	GotoStateSave(WaitState);
	return;
}
