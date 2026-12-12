Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPGameInfo.ChangeSkyByDay'
function ChangeSkyByDay()
{
	local @NULL mattrig;

	// End:0x13
	if(IsWeekend())
	{
		Day = 1;		
	}
	else
	{
		Day = TheGameState.CurrentDay;
	}
	// End:0x40
	foreach __NFUN_304__(Class'Engine.MaterialTrigger', mattrig, 'SkyboxTrigger')
	{
		// End:0x40
		break;		
	}	
	// End:0x8E
	if(__NFUN_119__(mattrig, none))
	{
		// End:0x77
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
