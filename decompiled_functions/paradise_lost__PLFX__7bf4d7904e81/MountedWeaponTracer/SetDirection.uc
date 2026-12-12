Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MountedWeaponTracer.SetDirection'
simulated function SetDirection()
{
	local @NULL Dir;

	super.SetDirection(Dir, Dist);
	// End:0x72
	if(bNPCMountedWeaponUser)
	{
		Emitters[0].LifetimeRange.Min = __NFUN_172__(Dist, NPCTracerSpeed);
		Emitters[0].LifetimeRange.Max = __NFUN_172__(Dist, NPCTracerSpeed);
		ParticleVelocity = __NFUN_212__(Dir, NPCTracerSpeed);		
	}
	else
	{
		Emitters[0].LifetimeRange.Min = __NFUN_172__(Dist, TracerSpeed);
		Emitters[0].LifetimeRange.Max = __NFUN_172__(Dist, TracerSpeed);
		ParticleVelocity = __NFUN_212__(Dir, TracerSpeed);
	}
	Emitters[0].StartVelocityRange.X.Min = ParticleVelocity.X;
	Emitters[0].StartVelocityRange.X.Max = ParticleVelocity.X;
	Emitters[0].StartVelocityRange.Y.Min = ParticleVelocity.Y;
	Emitters[0].StartVelocityRange.Y.Max = ParticleVelocity.Y;
	Emitters[0].StartVelocityRange.Z.Min = ParticleVelocity.Z;
	Emitters[0].StartVelocityRange.Z.Max = ParticleVelocity.Z;
	return;
}
