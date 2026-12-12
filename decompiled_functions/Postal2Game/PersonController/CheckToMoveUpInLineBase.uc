Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckToMoveUpInLineBase'
function CheckToMoveUpInLineBase()
{
	local bool ReturnValue;

	// End:0x0B
	if(CheckToLeaveQueue())
	{
		return false;
	}
	// End:0x143
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_119__(InterestPawn.Controller, none)), __NFUN_132__(__NFUN_132__(__NFUN_119__(P2Player(InterestPawn.Controller), none), InterestPawn.Controller.__NFUN_281__('WalkInQ')), InterestPawn.Controller.__NFUN_281__('WaitInQ'))))
	{
		// End:0x143
		if(__NFUN_177__(__NFUN_225__(__NFUN_216__(InterestPawn.Location, MyPawn.Location)), __NFUN_174__(PersonalSpace, MyPawn.CollisionRadius)))
		{
			CheckQ = QPoint(CurrentInterestPoint);
			SetEndPoint(__NFUN_215__(CheckQ.ProjectPointOntoQLine(InterestPawn.Location), __NFUN_213__(PersonalSpace, CheckQ.LineDirection)), CheckQ.EndMarker.CollisionRadius);
			// End:0x141
			if(__NFUN_129__(__NFUN_281__('WalkInQ')))
			{
				SetNextState(__NFUN_284__());
				GotoStateSave('WalkInQ');
			}
			return true;
		}
	}
	return false;
	return;
}
