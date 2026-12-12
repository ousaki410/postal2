Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerInput.CheckForDoubleClickMove'
function CheckForDoubleClickMove()
{
	local float DeltaTime;

	// End:0x24
	if(__NFUN_154__(int(Outer.DoubleClickDir), int(5)))
	{
		DoubleClickMove = 5;		
	}
	else
	{
		DoubleClickMove = 0;
	}
	// End:0x24E
	if(__NFUN_177__(DoubleClickTime, 0.0000000))
	{
		// End:0x192
		if(__NFUN_150__(int(Outer.DoubleClickDir), int(5)))
		{
			OldDoubleClick = Outer.DoubleClickDir;
			Outer.DoubleClickDir = 0;
			// End:0xA1
			if(__NFUN_130__(bEdgeForward, bWasForward))
			{
				Outer.DoubleClickDir = 3;				
			}
			else
			{
				// End:0xC9
				if(__NFUN_130__(bEdgeBack, bWasBack))
				{
					Outer.DoubleClickDir = 4;					
				}
				else
				{
					// End:0xF1
					if(__NFUN_130__(bEdgeLeft, bWasLeft))
					{
						Outer.DoubleClickDir = 1;						
					}
					else
					{
						// End:0x116
						if(__NFUN_130__(bEdgeRight, bWasRight))
						{
							Outer.DoubleClickDir = 2;
						}
					}
				}
			}
			// End:0x146
			if(__NFUN_154__(int(Outer.DoubleClickDir), int(0)))
			{
				Outer.DoubleClickDir = OldDoubleClick;				
			}
			else
			{
				// End:0x17E
				if(__NFUN_155__(int(Outer.DoubleClickDir), int(OldDoubleClick)))
				{
					DoubleClickTimer = __NFUN_174__(DoubleClickTime, __NFUN_171__(0.5000000, DeltaTime));					
				}
				else
				{
					DoubleClickMove = Outer.DoubleClickDir;
				}
			}
		}
		// End:0x1E5
		if(__NFUN_154__(int(Outer.DoubleClickDir), int(6)))
		{
			__NFUN_185__(DoubleClickTimer, DeltaTime);
			// End:0x1E2
			if(__NFUN_176__(DoubleClickTimer, -0.3500000))
			{
				Outer.DoubleClickDir = 0;
				DoubleClickTimer = DoubleClickTime;
			}			
		}
		else
		{
			// End:0x24E
			if(__NFUN_130__(__NFUN_155__(int(Outer.DoubleClickDir), int(0)), __NFUN_155__(int(Outer.DoubleClickDir), int(5))))
			{
				__NFUN_185__(DoubleClickTimer, DeltaTime);
				// End:0x24E
				if(__NFUN_176__(DoubleClickTimer, float(0)))
				{
					Outer.DoubleClickDir = 0;
					DoubleClickTimer = DoubleClickTime;
				}
			}
		}
	}
	return DoubleClickMove;
	return;
}
