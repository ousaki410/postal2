Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.MadCowController.Charging.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x36
	if(__NFUN_119__(Pawn(Other), none))
	{
		// End:0x33
		if(AngryBump(Other, ChargeDamage, 0.0130000))
		{
			GotoStateSave('FinishCharge');
		}		
	}
	else
	{
		AngryBump(Other, ChargeDamage, 0.0130000);
	}
	return;
}
