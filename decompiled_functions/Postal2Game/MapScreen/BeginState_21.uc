Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.NewHaters4.BeginState'
function BeginState()
{
	gs.CurrentHaters[HaterIndex].Revealed = 1;
	HaterIndex = FindNewHaters(HaterIndex);
	// End:0x74
	if(__NFUN_155__(HaterIndex, -1))
	{
		// End:0x58
		if(bGoFast)
		{
			DelayedGotoState(FastTime, 'NewHaters2');			
		}
		else
		{
			DelayedGotoState(__NFUN_174__(float(LongDudeLineTime), HaterBetweenTime), 'NewHaters2');
		}		
	}
	else
	{
		// End:0xB7
		if(__NFUN_122__(PostRevealSendToURL, ""))
		{
			ShowTrail();
			// End:0xA2
			if(bGoFast)
			{
				DelayedGotoState(FastTime, 'CheckReadyForHome');				
			}
			else
			{
				DelayedGotoState(float(LongDudeLineTime), 'CheckReadyForHome');
			}			
		}
		else
		{
			// End:0xD3
			if(bGoFast)
			{
				DelayedGotoState(FastTime, 'RevealSendPlayer');				
			}
			else
			{
				DelayedGotoState(__NFUN_174__(float(LongDudeLineTime), HaterBetweenTime), 'RevealSendPlayer');
			}
		}
	}
	return;
}
