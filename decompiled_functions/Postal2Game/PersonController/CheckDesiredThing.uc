Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckDesiredThing'
function CheckDesiredThing()
{
	local @NULL DesireMaker;

	mydesirerand = __NFUN_195__();
	// End:0x2E
	if(__NFUN_114__(blip, Class'Postal2Game.MoneyMarker'))
	{
		myrealdesire = MyPawn.Greed;		
	}
	else
	{
		// End:0x54
		if(__NFUN_114__(blip, Class'Postal2Game.DonutMarker'))
		{
			myrealdesire = MyPawn.DonutLove;			
		}
		else
		{
			return;
		}
	}
	// End:0x15C
	if(__NFUN_130__(__NFUN_119__(DesireMaker, none), CanSeePoint(MyPawn, DesireMaker.Location)))
	{
		// End:0x15C
		if(__NFUN_176__(mydesirerand, myrealdesire))
		{
			// End:0x117
			if(__NFUN_130__(__NFUN_114__(blip, Class'Postal2Game.DonutMarker'), MyPawn.__NFUN_303__('Police')))
			{
				// End:0x117
				if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
				{
					__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.CopsLuredByDonuts);
				}
			}
			Focus = DesireMaker;
			// End:0x147
			if(Class<DesiredThingMarker>(blip).default.bRunToDesire)
			{
				GotoStateSave('InvestigateDesiredThingRun');				
			}
			else
			{
				GotoStateSave('InvestigateDesiredThing');
			}
			StateChange = 1;
			return;
		}
	}
	return;
}
