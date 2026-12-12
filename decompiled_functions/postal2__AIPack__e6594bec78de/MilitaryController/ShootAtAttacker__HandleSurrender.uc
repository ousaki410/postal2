Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MilitaryController.ShootAtAttacker.HandleSurrender'
function HandleSurrender()
{
	local @NULL LookAtMe;

	// End:0x6C
	if(__NFUN_119__(InterestPawn2, none))
	{
		// End:0x65
		if(__NFUN_130__(InterestPawn2.__NFUN_303__('Police'), __NFUN_151__(InterestPawn2.Health, 0)))
		{
			// End:0x62
			if(InterestPawn.Controller.__NFUN_281__('OnTheOffensive'))
			{
				super.HandleSurrender(LookAtMe, StateChange);
			}			
		}
		else
		{
			InterestPawn2 = none;
		}
	}
	return;
}
