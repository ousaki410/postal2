Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.SetupMuzzleFlashEmitter'
simulated function SetupMuzzleFlashEmitter()
{
	// End:0x7B
	if(__NFUN_130__(IsFirstPersonView(), bSpawnMuzzleFlash))
	{
		// End:0x3D
		if(__NFUN_130__(bAltFiring, __NFUN_119__(MFClass[1], none)))
		{
			PlayFireEffects(MFClass[1], 1);			
		}
		else
		{
			// End:0x6D
			if(__NFUN_130__(__NFUN_154__(int(MFType), 1), __NFUN_119__(MFClass[2], none)))
			{
				PlayFireEffects(MFClass[2], 2);				
			}
			else
			{
				PlayFireEffects(MFClass[0], 0);
			}
		}
	}
	return;
}
