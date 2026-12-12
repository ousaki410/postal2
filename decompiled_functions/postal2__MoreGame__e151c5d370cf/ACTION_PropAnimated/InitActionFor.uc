Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_PropAnimated.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0xF3
	foreach C.__NFUN_313__(Class'Postal2Game.PropAnimated', UseProp, AffectedActorTag)
	{
		switch(ActionType)
		{
			// End:0x4D
			case 0:
				UseProp.__NFUN_113__('None');
				UseProp.__NFUN_113__('LoopAnims');
				// End:0xF2
				break;
			// End:0x64
			case 1:
				UseProp.PlayCurrentAnimAction();
				// End:0xF2
				break;
			// End:0x7B
			case 2:
				UseProp.FinishCurrentAnimAction();
				// End:0xF2
				break;
			// End:0x97
			case 3:
				UseProp.DesiredLoopCount = LoopCount;
				// End:0xF2
				break;
			// End:0xB3
			case 4:
				UseProp.DesiredGlobalLoopCount = LoopCount;
				// End:0xF2
				break;
			// End:0xEF
			case 5:
				UseProp.__NFUN_113__('None');
				UseProp.CopyAnimActionFrom(AnimAction);
				UseProp.__NFUN_113__('LoopAnims');
				// End:0xF2
				break;
			// End:0xFFFF
			default:
				break;
		}		
	}	
	return false;
	return;
}
