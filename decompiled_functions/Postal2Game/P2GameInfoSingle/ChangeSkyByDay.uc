Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.ChangeSkyByDay'
function ChangeSkyByDay()
{
	local @NULL mattrig;

	// End:0x19
	foreach __NFUN_304__(Class'Engine.MaterialTrigger', mattrig, 'SkyboxTrigger')
	{
		// End:0x19
		break;		
	}	
	// End:0x79
	if(__NFUN_119__(mattrig, none))
	{
		// End:0x59
		if(__NFUN_129__(TheGameState.bIsApocalypse))
		{
			mattrig.SetCurrentMaterialSwitch(TheGameState.CurrentDay);			
		}
		else
		{
			mattrig.SetCurrentMaterialSwitch(__NFUN_146__(TheGameState.CurrentDay, 1));
		}
	}
	return;
}
