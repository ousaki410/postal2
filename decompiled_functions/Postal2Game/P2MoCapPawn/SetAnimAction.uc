Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetAnimAction'
simulated event SetAnimAction()
{
	local name NewAction;

	AnimAction = NewAction;
	// End:0x58
	if(__NFUN_254__(AnimAction, 'sg_pull_pin'))
	{
		WeaponBlendTime = 0.0500000;
		AnimBlendParams(13, 1.0000000, 0.0000000, 0.0000000, 'MALE01 spine1');
		__NFUN_259__(NewAction, 1.0000000, 0.1000000, 13);		
	}
	else
	{
		// End:0x7C
		if(__NFUN_254__(AnimAction, 's_suicide2'))
		{
			__NFUN_259__(AnimAction, 1.5000000, 0.1500000);			
		}
		else
		{
			// End:0xA1
			if(__NFUN_254__(AnimAction, GetAnimKick()))
			{
				__NFUN_259__(AnimAction, 1.5000000, 0.1500000);				
			}
			else
			{
				// End:0xB9
				if(__NFUN_254__(AnimAction, 'BurnMe'))
				{
					SwapToBurnVictim();					
				}
				else
				{
					// End:0xD1
					if(__NFUN_254__(AnimAction, 'FollowMe'))
					{
						DoFollowMe();						
					}
					else
					{
						// End:0xE6
						if(__NFUN_254__(AnimAction, 'StayHere'))
						{
							DoStayHere();
						}
					}
				}
			}
		}
	}
	return;
}
