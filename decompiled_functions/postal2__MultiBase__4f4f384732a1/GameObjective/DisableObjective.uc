Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GameObjective.DisableObjective'
function DisableObjective()
{
	local @NULL Instigator;

	// End:0x78
	if(__NFUN_123__(DestructionMessage, ""))
	{
		// End:0x55
		if(__NFUN_122__(DestructionMessage, default.DestructionMessage))
		{
			DestructionMessage = __NFUN_168__(TeamGame(Level.Game).Teams[int(DefenderTeamIndex)].TeamName, DestructionMessage);
		}
		Level.Game.Broadcast(self, DestructionMessage, 'CriticalEvent');
	}
	// End:0xAC
	if(bTeamControlled)
	{
		DefenderTeamIndex = byte(Instigator.PlayerReplicationInfo.Team.TeamIndex);		
	}
	else
	{
		bDisabled = true;
	}
	TriggerEvent(Event, self, Instigator);
	// End:0xF8
	if(bAccruePoints)
	{
		Level.Game.ScoreObjective(Instigator.PlayerReplicationInfo, 0);		
	}
	else
	{
		Level.Game.ScoreObjective(Instigator.PlayerReplicationInfo, Score);
	}
	MpPlayerReplicationInfo(Instigator.PlayerReplicationInfo).Squad.FindNewObjective();
	DefenseSquad.FindNewObjective();
	return;
}
