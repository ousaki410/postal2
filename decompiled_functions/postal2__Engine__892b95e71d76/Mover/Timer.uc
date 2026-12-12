Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.Timer'
simulated function Timer()
{
	// End:0x21
	if(__NFUN_218__(Velocity, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		bClientPause = false;
		return;
	}
	// End:0xB3
	if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
	{
		// End:0xA8
		if(__NFUN_154__(ClientUpdate, 0))
		{
			// End:0x8E
			if(bClientPause)
			{
				// End:0x70
				if(__NFUN_177__(__NFUN_225__(__NFUN_216__(RealPosition, Location)), float(3)))
				{
					__NFUN_267__(RealPosition);					
				}
				else
				{
					RealPosition = Location;
				}
				__NFUN_299__(RealRotation);
				bClientPause = false;				
			}
			else
			{
				// End:0xA5
				if(__NFUN_218__(RealPosition, Location))
				{
					bClientPause = true;
				}
			}			
		}
		else
		{
			bClientPause = false;
		}		
	}
	else
	{
		RealPosition = Location;
		RealRotation = Rotation;
	}
	return;
}
