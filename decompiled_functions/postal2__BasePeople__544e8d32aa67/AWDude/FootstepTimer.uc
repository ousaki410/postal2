Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.FootstepTimer'
simulated function FootstepTimer()
{
	local float vol;

	// End:0x16E
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		bPlayingFootstepSound = false;
		// End:0x16E
		if(__NFUN_154__(int(Physics), int(1)))
		{
			UsePitch = 1.0000000;
			// End:0x5E
			if(__NFUN_132__(bIsWalking, bIsCrouched))
			{
				vol = 0.0300000;				
			}
			else
			{
				vol = 0.1000000;
			}
			// End:0xD2
			if(__NFUN_132__(__NFUN_114__(Controller, none), __NFUN_130__(__NFUN_119__(PlayerController(Controller), none), __NFUN_114__(Viewport(PlayerController(Controller).Player), none))))
			{
				vol = 1.0000000;
				UsePitch = 0.9000000;
				userad = 200.0000000;
				bOtherMp = true;				
			}
			else
			{
				UsePitch = 1.0000000;
				// End:0x11C
				if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
				{
					userad = 100.0000000;					
				}
				else
				{
					userad = 20.0000000;
				}
			}
			// End:0x16E
			if(__NFUN_177__(__NFUN_225__(Velocity), float(0)))
			{
				// End:0x159
				if(__NFUN_129__(bOtherMp))
				{
					PlayFootstep(vol, userad, UsePitch);					
				}
				else
				{
					PlayFootstep(vol, userad, UsePitch);
				}
			}
		}
	}
	return;
}
