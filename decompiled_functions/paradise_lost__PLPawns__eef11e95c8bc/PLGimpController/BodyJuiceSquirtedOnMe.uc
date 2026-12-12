Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLGimpController.BodyJuiceSquirtedOnMe'
function BodyJuiceSquirtedOnMe()
{
	local @NULL Other;

	// End:0x73
	if(__NFUN_155__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
	{
		InterestPawn = Other;
		// End:0x52
		if(bPuke)
		{
			GetAngryFromDamage(10.0000000);
			MakeMoreAlert();
			CheckToPuke(, true);			
		}
		else
		{
			// End:0x73
			if(__NFUN_129__(__NFUN_281__('DanceWhenPissedOn')))
			{
				SetNextState(__NFUN_284__());
				GotoStateSave('DanceWhenPissedOn');
			}
		}
	}
	return;
}
