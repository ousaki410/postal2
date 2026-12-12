Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.NotifyBite'
function NotifyBite()
{
	local float ScaledBiteRadius;

	ScaledBiteRadius = __NFUN_171__(BiteRadius, GetAttackScale());
	MouthLocation = __NFUN_215__(GetMouthLocation(), Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, BiteLocationOffset));
	// End:0x147
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledBiteRadius, MouthLocation)
	{
		TargetDir = __NFUN_226__(__NFUN_216__(Victim.Location, MouthLocation));
		MinAngle = __NFUN_175__(1.0000000, __NFUN_172__(BiteAngle, 180.0000000));
		// End:0x146
		if(__NFUN_179__(__NFUN_219__(TargetDir, Vector(Pawn.Rotation)), MinAngle))
		{
			// End:0xE9
			if(ShouldUseFlail())
			{
				FlailVictim = Victim;
				// End:0xE6
				if(__NFUN_119__(FlailVictim, none))
				{
					__NFUN_113__('Flail');					
					return;
				}
				// End:0x146
				continue;
			}
			Victim.TakeDamage(int(BiteDamage), Pawn, Victim.Location, __NFUN_212__(TargetDir, BiteMomentum), BiteDamageType);
			SendPawnFlying(Victim.Location, Victim, BiteFlyVel, ScaledBiteRadius);
		}		
	}	
	return;
}
