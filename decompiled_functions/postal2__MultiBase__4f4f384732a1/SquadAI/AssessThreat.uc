Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.AssessThreat'
function AssessThreat()
{
	local @NULL B;

	NewStrength = B.RelativeStrength(NewThreat);
	ThreatValue = NewStrength;
	Dist = __NFUN_225__(__NFUN_216__(NewThreat.Location, B.Pawn.Location));
	// End:0xC8
	if(__NFUN_176__(Dist, float(2000)))
	{
		__NFUN_184__(ThreatValue, 0.2000000);
		// End:0x8E
		if(__NFUN_176__(Dist, float(1500)))
		{
			__NFUN_184__(ThreatValue, 0.2000000);
		}
		// End:0xAB
		if(__NFUN_176__(Dist, float(1000)))
		{
			__NFUN_184__(ThreatValue, 0.2000000);
		}
		// End:0xC8
		if(__NFUN_176__(Dist, float(500)))
		{
			__NFUN_184__(ThreatValue, 0.2000000);
		}
	}
	// End:0xDB
	if(bThreatVisible)
	{
		__NFUN_184__(ThreatValue, float(1));
	}
	// End:0x217
	if(__NFUN_130__(__NFUN_119__(NewThreat, B.Enemy), __NFUN_119__(B.Enemy, none)))
	{
		// End:0x122
		if(__NFUN_129__(bThreatVisible))
		{
			__NFUN_185__(ThreatValue, float(5));			
		}
		else
		{
			// End:0x153
			if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, B.LastSeenTime), float(2)))
			{
				__NFUN_184__(ThreatValue, float(1));
			}
		}
		// End:0x1A2
		if(__NFUN_177__(Dist, __NFUN_171__(0.7000000, __NFUN_225__(__NFUN_216__(B.Enemy.Location, B.Pawn.Location)))))
		{
			__NFUN_185__(ThreatValue, 0.2500000);
		}
		__NFUN_185__(ThreatValue, 0.2000000);
		// End:0x217
		if(__NFUN_130__(__NFUN_130__(B.IsHunting(), __NFUN_176__(NewStrength, 0.2000000)), __NFUN_176__(__NFUN_175__(Level.TimeSeconds, __NFUN_245__(B.LastSeenTime, B.AcquireTime)), 2.5000000)))
		{
			__NFUN_185__(ThreatValue, 0.3000000);
		}
	}
	ThreatValue = ModifyThreat(ThreatValue, NewThreat, bThreatVisible, B);
	// End:0x256
	if(NewThreat.IsHumanControlled())
	{
		__NFUN_184__(ThreatValue, 0.2500000);
	}
	return ThreatValue;
	return;
}
