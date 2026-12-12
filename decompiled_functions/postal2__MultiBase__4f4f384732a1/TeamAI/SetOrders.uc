Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.SetOrders'
function SetOrders()
{
	local @NULL B;

	// End:0x28
	if(__NFUN_119__(HoldSpot(B.GoalScript), none))
	{
		B.FreeScript();
	}
	// End:0xB6
	if(__NFUN_254__(NewOrders, 'hold'))
	{
		PutBotOnSquadLedBy(OrderGiver, B);
		B.GoalScript = PlayerController(OrderGiver).ViewTarget.__NFUN_278__(Class'MultiBase.HoldSpot');
		// End:0xB3
		if(__NFUN_154__(int(PlayerController(OrderGiver).ViewTarget.Physics), int(11)))
		{
			B.GoalScript.__NFUN_3970__(11);
		}		
	}
	else
	{
		// End:0xD3
		if(__NFUN_254__(NewOrders, 'Defend'))
		{
			PutOnDefense(B);			
		}
		else
		{
			// End:0xF0
			if(__NFUN_254__(NewOrders, 'attack'))
			{
				PutOnOffense(B);				
			}
			else
			{
				// End:0x11E
				if(__NFUN_254__(NewOrders, 'Follow'))
				{
					B.FreeScript();
					PutBotOnSquadLedBy(OrderGiver, B);
				}
			}
		}
	}
	return;
}
