Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.NotifyShockwave'
function NotifyShockwave()
{
	local @NULL Victim;

	StompHurtRadius(ShockwaveDamage, __NFUN_171__(ShockwaveRadius, GetAttackScale()), ShockwaveDamageType, 0.0000000, Pawn.Location);
	Pawn.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	// End:0xC0
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, __NFUN_171__(ShockwaveRadius, GetAttackScale()), Pawn.Location)
	{
		// End:0xBF
		if(__NFUN_119__(Victim, Pawn))
		{
			SendPawnFlying(Victim, ShockwaveFlyVel, __NFUN_171__(ShockwaveRadius, GetAttackScale()));
		}		
	}	
	// End:0xE4
	if(__NFUN_119__(ImpactEmitterClass, none))
	{
		__NFUN_278__(ImpactEmitterClass,,, Pawn.Location);
	}
	ShakeCameraDistanceBased(ShockwaveShakeMag);
	// End:0x142
	if(__NFUN_119__(ShockwaveClass, none))
	{
		Shockwave = __NFUN_278__(ShockwaveClass,,, Pawn.Location);
		// End:0x142
		if(__NFUN_119__(Shockwave, none))
		{
			Shockwave.InitializeShockwave(Vector(Pawn.Rotation));
		}
	}
	return;
}
