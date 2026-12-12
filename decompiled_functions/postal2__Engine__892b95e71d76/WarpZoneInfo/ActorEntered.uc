Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.WarpZoneInfo.ActorEntered'
simulated function ActorEntered()
{
	local @NULL Other;

	// End:0x241
	if(__NFUN_129__(Other.bJustTeleported))
	{
		Generate();
		// End:0x241
		if(__NFUN_119__(OtherSideActor, none))
		{
			Other.__NFUN_118__('Touch');
			Other.__NFUN_118__('UnTouch');
			L = Other.Location;
			// End:0x83
			if(__NFUN_119__(Pawn(Other), none))
			{
				R = Pawn(Other).GetViewRotation();
			}
			__NFUN_315__(L, Other.Velocity, R);
			OtherSideActor.__NFUN_314__(L, Other.Velocity, R);
			// End:0x1FF
			if(Other.__NFUN_303__('Pawn'))
			{
				Pawn(Other).bWarping = bNoTeleFrag;
				// End:0x1F5
				if(Other.__NFUN_267__(L))
				{
					// End:0x174
					if(__NFUN_154__(int(Role), int(ROLE_Authority)))
					{
						P = Level.ControllerList;
						J0x129:

						// End:0x174 [Loop If]
						if(__NFUN_119__(P, none))
						{
							// End:0x15D
							if(__NFUN_114__(P.Enemy, Other))
							{
								P.__NFUN_514__(Other);
							}
							P = P.nextController;
							// [Loop Continue]
							goto J0x129;
						}
					}
					R.Roll = 0;
					Pawn(Other).SetViewRotation(R);
					Pawn(Other).ClientSetLocation(L, R);
					// End:0x1F2
					if(__NFUN_119__(Pawn(Other).Controller, none))
					{
						Pawn(Other).Controller.MoveTimer = -1.0000000;
					}					
				}
				else
				{
					__NFUN_113__('DelayedWarp');
				}				
			}
			else
			{
				Other.__NFUN_267__(L);
				Other.__NFUN_299__(R);
			}
			Other.__NFUN_117__('Touch');
			Other.__NFUN_117__('UnTouch');
		}
	}
	return;
}
