Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherSeekingProjectileTrad.Flying.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x161
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0x161
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2p, none), p2p.bUseRocketCameras), __NFUN_114__(p2p.ViewTarget, self)))
		{
			p2p.ModifyRocketMotion(PlayerTurnX, PlayerTurnY);
			// End:0x14F
			if(__NFUN_132__(__NFUN_181__(PlayerTurnX, 0.0000000), __NFUN_181__(PlayerTurnY, 0.0000000)))
			{
				// End:0xA5
				if(__NFUN_150__(ControlMult, 10))
				{
					__NFUN_165__(ControlMult);
				}
				usemult = __NFUN_174__(1500.0000000, __NFUN_171__(500.0000000, float(ControlMult)));
				__NFUN_182__(PlayerTurnX, usemult);
				__NFUN_182__(PlayerTurnY, usemult);
				__NFUN_229__(Rotation, X1, Y1, z1);
				__NFUN_223__(Velocity, __NFUN_215__(__NFUN_213__(PlayerTurnY, z1), __NFUN_213__(PlayerTurnX, Y1)));
				__NFUN_299__(Rotator(Velocity));
				Acceleration = __NFUN_213__(SeekingAccelerationMag, __NFUN_226__(Velocity));
				__NFUN_184__(Acceleration.Z, GravAccZ);
				__NFUN_113__('Flying', 'Controlled');
				return;				
			}
			else
			{
				// End:0x161
				if(__NFUN_151__(ControlMult, 0))
				{
					__NFUN_166__(ControlMult);
				}
			}
		}
	}
	__NFUN_299__(Rotator(Velocity));
	return;
}
