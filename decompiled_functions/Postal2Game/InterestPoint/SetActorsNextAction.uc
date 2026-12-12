Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.InterestPoint.SetActorsNextAction'
function SetActorsNextAction()
{
	local @NULL Other;

	p2p = P2Pawn(Other);
	personc = PersonController(p2p.Controller);
	LinkToActor = FindLinkActor(personc);
	// End:0x27C
	if(__NFUN_119__(personc, none))
	{
		// End:0x76
		if(__NFUN_119__(personc.CurrentInterestPoint, none))
		{
			personc.LastInterestPoint = personc.CurrentInterestPoint;
		}
		NextPoint = InterestPoint(LinkToActor);
		// End:0xD7
		if(__NFUN_119__(NextPoint, none))
		{
			// End:0xB8
			if(__NFUN_129__(NextPoint.LinkNewUserHere()))
			{
				personc.CurrentInterestPoint = none;				
			}
			else
			{
				bAllowNextUse = true;
				personc.CurrentInterestPoint = NextPoint;
			}			
		}
		else
		{
			// End:0xFA
			if(__NFUN_119__(LinkToActor, none))
			{
				personc.CurrentInterestPoint = none;
				bAllowNextUse = true;
			}
		}
		// End:0x266
		if(bAllowNextUse)
		{
			CheckQ = QPoint(LinkToActor);
			// End:0x13A
			if(__NFUN_119__(CheckQ, none))
			{
				CheckQ.PrepForEntry(personc, Other);				
			}
			else
			{
				personc.SetEndGoal(LinkToActor, LinkToActor.CollisionRadius);
				// End:0x181
				if(personc.__NFUN_281__('LegMotionToTarget'))
				{
					personc.bPreserveMotionValues = true;
				}
				personc.SetNextState('Thinking');
			}
			switch(LinkType)
			{
				// End:0x1B8
				case 0:
					personc.GotoStateSave('WalkToInterest');
					// End:0x263
					break;
				// End:0x1D4
				case 1:
					personc.GotoStateSave('RunToInterest');
					// End:0x263
					break;
				// End:0x1F0
				case 2:
					personc.GotoStateSave('WalkToTarget');
					// End:0x263
					break;
				// End:0x20C
				case 3:
					personc.GotoStateSave('RunToTarget');
					// End:0x263
					break;
				// End:0xFFFF
				default:
					__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " ERROR: InterestPoint Link type not implemented-->Tried this one: "), string(LinkType)));
					break;
			}			
		}
		else
		{
			personc.GotoStateSave('Thinking');
			return;
		}
	}
	return;
}
