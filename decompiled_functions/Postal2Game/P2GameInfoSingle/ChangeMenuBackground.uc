Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.ChangeMenuBackground'
function ChangeMenuBackground()
{
	local @NULL mattrig;

	// End:0x65
	if(__NFUN_119__(xManager, none))
	{
		// End:0x24
		foreach __NFUN_304__(Class'Engine.MaterialTrigger', mattrig, 'MenuBackgroundTrigger')
		{
			// End:0x24
			break;			
		}		
		// End:0x65
		if(__NFUN_119__(mattrig, none))
		{
			// End:0x55
			if(xManager.bClassicBackground)
			{
				mattrig.SetCurrentMaterialSwitch(1);				
			}
			else
			{
				mattrig.SetCurrentMaterialSwitch(0);
			}
		}
	}
	return;
}
