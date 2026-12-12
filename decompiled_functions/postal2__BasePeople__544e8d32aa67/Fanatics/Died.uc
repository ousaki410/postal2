Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Fanatics.Died'
function Died()
{
	local @NULL Killer;

	// End:0x7B
	if(__NFUN_114__(DamageType, Class'BaseFX.DudeSuicideDamage'))
	{
		// End:0x7B
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			P2GameInfoSingle(Level.Game).GetPlayer().GetEntryLevel().EvaluateAchievement(P2GameInfoSingle(Level.Game).GetPlayer(), 'ReversePsychology');
		}
	}
	super(PersonPawn).Died(Killer, DamageType, HitLocation);
	return;
}
