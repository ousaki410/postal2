Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_FindTarget.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	C.ScriptedFocus = none;
	Target = none;
	// End:0x171
	if(__NFUN_151__(TargetTag.Length, 0))
	{
		// End:0x3A
		if(bRandomize)
		{
			TargetIndex = __NFUN_167__(TargetTag.Length);
		}
		// End:0x70
		if(__NFUN_254__(TargetTag[TargetIndex], 'Player'))
		{
			C.ScriptedFocus = C.GetMyPlayer();			
		}
		else
		{
			// End:0xA5
			if(__NFUN_254__(TargetTag[TargetIndex], 'Enemy'))
			{
				C.ScriptedFocus = C.Enemy;				
			}
			else
			{
				// End:0xE4
				if(__NFUN_132__(__NFUN_254__(TargetTag[TargetIndex], 'None'), __NFUN_254__(TargetTag[TargetIndex], 'None')))
				{
					C.ScriptedFocus = none;					
				}
				else
				{
					// End:0x12F
					if(__NFUN_130__(__NFUN_114__(Target, none), __NFUN_255__(TargetTag[TargetIndex], 'None')))
					{
						// End:0x12E
						foreach C.__NFUN_304__(Class'Engine.Pawn', Target, TargetTag[TargetIndex])
						{
							// End:0x12E
							break;							
						}						
					}
					C.ScriptedFocus = Target;
				}
			}
		}
		// End:0x15B
		if(__NFUN_151__(TargetTag.Length, 0))
		{
			TargetTag.Remove(TargetIndex, 1);
		}
		// End:0x171
		if(__NFUN_114__(Target, none))
		{
			InitActionFor(C);
		}
	}
	return false;
	return;
}
