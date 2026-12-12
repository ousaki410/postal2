Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_MoveToPoint.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0xCB
	if(bLookAtDestination)
	{
		// End:0x38
		if(__NFUN_254__(DestinationTag, 'Enemy'))
		{
			C.ScriptedFocus = C.Enemy;			
		}
		else
		{
			// End:0x6B
			if(__NFUN_132__(__NFUN_254__(DestinationTag, 'None'), __NFUN_254__(DestinationTag, 'None')))
			{
				C.ScriptedFocus = none;				
			}
			else
			{
				// End:0xAA
				if(__NFUN_130__(__NFUN_114__(ViewTarget, none), __NFUN_255__(DestinationTag, 'None')))
				{
					// End:0xA9
					foreach C.__NFUN_304__(Class'Engine.Actor', ViewTarget, DestinationTag)
					{
						// End:0xA9
						break;						
					}					
				}
				// End:0xB7
				if(__NFUN_114__(ViewTarget, none))
				{
					return false;
				}
				C.ScriptedFocus = ViewTarget;
			}
		}
	}
	return super.InitActionFor(C);
	return;
}
