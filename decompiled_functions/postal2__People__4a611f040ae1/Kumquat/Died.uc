Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.Kumquat.Died'
function Died()
{
	local @NULL Killer;

	// End:0x80
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.ExplodedDamage'), __NFUN_119__(P2Player(Killer), none)), P2Player(Killer).bCommitedSuicide))
	{
		// End:0x80
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			P2Player(Killer).GetEntryLevel().EvaluateAchievement(P2Player(Killer), 'ReversePsychology');
		}
	}
	super(PersonPawn).Died(Killer, DamageType, HitLocation);
	return;
}
