Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.ChangeSkyByDay'
function ChangeSkyByDay()
{
	local @NULL mattrig;

	// End:0x24
	if(IsSecondWeek())
	{
		Day = __NFUN_147__(TheGameState.CurrentDay, 7);		
	}
	else
	{
		// End:0x48
		if(IsWeekend())
		{
			Day = __NFUN_147__(TheGameState.CurrentDay, 5);			
		}
		else
		{
			Day = TheGameState.CurrentDay;
		}
	}
	// End:0x75
	foreach __NFUN_304__(Class'Engine.MaterialTrigger', mattrig, 'SkyboxTrigger')
	{
		// End:0x75
		break;		
	}	
	// End:0xC3
	if(__NFUN_119__(mattrig, none))
	{
		// End:0xAC
		if(__NFUN_129__(TheGameState.bIsApocalypse))
		{
			mattrig.SetCurrentMaterialSwitch(Day);			
		}
		else
		{
			mattrig.SetCurrentMaterialSwitch(__NFUN_146__(Day, 1));
		}
	}
	return;
}
