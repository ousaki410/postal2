Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ChangeSetHand'
function ChangeSetHand()
{
	local string S;

	// End:0x1E
	if(__NFUN_124__(S, "Left"))
	{
		Handedness = -1.0000000;		
	}
	else
	{
		// End:0x3D
		if(__NFUN_124__(S, "Right"))
		{
			Handedness = 1.0000000;			
		}
		else
		{
			// End:0x5D
			if(__NFUN_124__(S, "Center"))
			{
				Handedness = 0.0000000;				
			}
			else
			{
				// End:0x7A
				if(__NFUN_124__(S, "Hidden"))
				{
					Handedness = 2.0000000;
				}
			}
		}
	}
	SetHand();
	return;
}
