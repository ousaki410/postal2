Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.InterestIsAnnoyingUs'
function InterestIsAnnoyingUs()
{
	local @NULL Other;

	// End:0x75
	if(__NFUN_114__(Attacker, none))
	{
		// End:0x30
		if(__NFUN_119__(P2Pawn(Other), none))
		{
			CheckForIntruder(P2Pawn(Other), StateChange);
		}
		// End:0x75
		if(__NFUN_155__(int(StateChange), 1))
		{
			InterestActor = Other;
			// End:0x5B
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			// End:0x6E
			if(bMild)
			{
				__NFUN_113__('GetAnnoyedWithInterest');				
			}
			else
			{
				__NFUN_113__('GetAngryWithInterest');
			}
		}
	}
	return;
}
