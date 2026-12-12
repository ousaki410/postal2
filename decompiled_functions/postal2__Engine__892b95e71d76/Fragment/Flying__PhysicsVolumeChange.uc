Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Fragment.Flying.PhysicsVolumeChange'
singular simulated function PhysicsVolumeChange()
{
	local @NULL NewVolume;

	// End:0x8F
	if(NewVolume.bWaterVolume)
	{
		Velocity = __NFUN_213__(0.2000000, Velocity);
		// End:0x75
		if(bFirstHit)
		{
			bFirstHit = false;
			bRotateToDesired = true;
			bFixedRotationDir = false;
			DesiredRotation.Pitch = 0;
			DesiredRotation.Yaw = int(__NFUN_171__(__NFUN_195__(), float(65536)));
			DesiredRotation.Roll = 0;
		}
		RotationRate = __NFUN_288__(0.2000000, RotationRate);
		__NFUN_113__('Dying');
	}
	return;
}
