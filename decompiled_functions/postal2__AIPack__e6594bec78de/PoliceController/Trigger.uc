Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x1E
	if(__NFUN_129__(bPatrolJail))
	{
		CopTrigger(Other, EventInstigator);		
	}
	else
	{
		// End:0xF7
		if(__NFUN_119__(ScriptedTrigger(Other), none))
		{
			// End:0xF4
			if(__NFUN_114__(Attacker, none))
			{
				bPreserveMotionValues = true;
				// End:0x5E
				if(__NFUN_254__(__NFUN_284__(), 'PatrolJailToTarget'))
				{
					GotoStateSave('RunPatrolJailToTarget');
					return;					
				}
				else
				{
					// End:0x7B
					if(__NFUN_254__(__NFUN_284__(), 'RunPatrolJailToTarget'))
					{
						GotoStateSave('PatrolJailToTarget');
						return;						
					}
					else
					{
						// End:0x9A
						if(__NFUN_254__(MyOldState, 'PatrolJailToTarget'))
						{
							GotoStateSave('RunPatrolJailToTarget');
							return;							
						}
						else
						{
							// End:0xB9
							if(__NFUN_254__(MyOldState, 'RunPatrolJailToTarget'))
							{
								GotoStateSave('PatrolJailToTarget');
								return;								
							}
							else
							{
								// End:0xD8
								if(__NFUN_254__(MyNextState, 'PatrolJailToTarget'))
								{
									GotoStateSave('RunPatrolJailToTarget');
									return;									
								}
								else
								{
									// End:0xF4
									if(__NFUN_254__(MyNextState, 'RunPatrolJailToTarget'))
									{
										GotoStateSave('PatrolJailToTarget');
										return;
									}
								}
							}
						}
					}
				}
			}			
		}
		else
		{
			CopTrigger(Other, EventInstigator);
		}
	}
	return;
}
