Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFSquadAI.ModifyThreat'
function ModifyThreat()
{
	local float Current;

	// End:0xEF
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(NewThreat.PlayerReplicationInfo, none), __NFUN_119__(NewThreat.PlayerReplicationInfo.HasFlag, none)), bThreatVisible))
	{
		// End:0xDF
		if(__NFUN_132__(__NFUN_132__(__NFUN_176__(__NFUN_225__(__NFUN_216__(B.Pawn.Location, NewThreat.Location)), float(1500)), B.Pawn.Weapon.bSniping), __NFUN_176__(__NFUN_225__(__NFUN_216__(NewThreat.Location, EnemyFlag.HomeBase.Location)), float(2000))))
		{
			return __NFUN_174__(Current, float(6));			
		}
		else
		{
			return __NFUN_174__(Current, 1.5000000);
		}		
	}
	else
	{
		// End:0x111
		if(NewThreat.IsHumanControlled())
		{
			return __NFUN_174__(Current, 0.5000000);			
		}
		else
		{
			return Current;
		}
	}
	return;
}
