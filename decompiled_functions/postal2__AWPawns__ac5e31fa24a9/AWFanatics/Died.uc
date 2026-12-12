Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWFanatics.Died'
function Died()
{
	local @NULL Killer;

	// End:0x68
	if(__NFUN_114__(DamageType, Class'BaseFX.DudeSuicideDamage'))
	{
		// End:0x68
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			P2GameInfoSingle(Level.Game).GetPlayer().GetEntryLevel().EvaluateAchievement(P2Player(Killer), 'ReversePsychology');
		}
	}
	super(PersonPawn).Died(Killer, DamageType, HitLocation);
	return;
}
