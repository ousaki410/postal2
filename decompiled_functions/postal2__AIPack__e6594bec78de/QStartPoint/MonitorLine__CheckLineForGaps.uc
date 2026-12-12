Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.MonitorLine.CheckLineForGaps'
function CheckLineForGaps()
{
	local @NULL HitLocation;

	TempPlayerPointInLine = -1;
	usercount = 0;
	// End:0xE5
	if(__NFUN_150__(CurrentOperatorI, MyOperators.Length))
	{
		HitActor = P2Pawn(MyOperators[CurrentOperatorI].InterestPawn);
		// End:0xE5
		if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_178__(__NFUN_225__(__NFUN_216__(HitActor.Location, Location)), CollisionRadius)))
		{
			FirstInLine = HitActor;
			CheckA = FirstInLine;
			// End:0xE5
			if(__NFUN_114__(MyOperators[CurrentOperatorI].Attacker, none))
			{
				// End:0xCB
				if(__NFUN_151__(UsingMeAsStand, -1))
				{
					MyOperators[CurrentOperatorI].HandleThisPerson(CheckA);					
				}
				else
				{
					MyOperators[CurrentOperatorI].HandleNextPerson(CheckA);
				}
			}
		}
	}
	// End:0x475
	foreach __NFUN_309__(Class'Postal2Game.P2Pawn', HitActor, HitLocation, HitNormal, EndLoc, StartLoc, UseExtent)
	{
		// End:0x474
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_119__(HitActor, CheckA)), __NFUN_132__(HitActor.bPlayer, __NFUN_130__(__NFUN_119__(PersonController(HitActor.Controller), none), __NFUN_114__(PersonController(HitActor.Controller).CurrentInterestPoint, self)))))
		{
			PrevA = CheckA;
			CheckA = HitActor;
			// End:0x1A9
			if(__NFUN_114__(FirstInLine, none))
			{
				FirstInLine = CheckA;
			}
			lambc = LambController(CheckA.Controller);
			aPlayer = P2Player(CheckA.Controller);
			__NFUN_165__(usercount);
			// End:0x1F8
			if(__NFUN_119__(aPlayer, none))
			{
				TempPlayerPointInLine = usercount;
			}
			// End:0x474
			if(__NFUN_132__(__NFUN_114__(lambc, none), __NFUN_130__(__NFUN_130__(__NFUN_114__(lambc.CurrentInterestPoint, self), __NFUN_129__(PersonExchangingWithCashier(lambc))), __NFUN_114__(CheckA.MyBodyFire, none))))
			{
				// End:0x27C
				if(__NFUN_119__(lambc, none))
				{
					lambc.NoticePersonBeforeYouInLine(PrevA, usercount);
					reqdist = lambc.PersonalSpace;					
				}
				else
				{
					reqdist = __NFUN_171__(3.0000000, CheckA.CollisionRadius);
				}
				// End:0x338
				if(__NFUN_114__(CheckA, FirstInLine))
				{
					StartP = Location;
					reqdist = EndMarker.CollisionRadius;
					// End:0x335
					if(__NFUN_151__(MyOperators.Length, 0))
					{
						// End:0x32F
						if(__NFUN_129__(MyOperators[CurrentOperatorI].CashierBusy()))
						{
							// End:0x30A
							foreach __NFUN_307__(Class'Postal2Game.P2Pawn', TouchingP)
							{
								CheckA = TouchingP;
								// End:0x30A
								break;								
							}							
							bBeingHelped = MyOperators[CurrentOperatorI].HandleNextPerson(CheckA);							
						}
						else
						{
							FindNextOperator();
						}
					}					
				}
				else
				{
					bBeingHelped = __NFUN_132__(__NFUN_132__(CheckA.__NFUN_281__('TalkingWithSomeoneMaster'), CheckA.__NFUN_281__('WalkToCounter')), CheckA.__NFUN_281__('WalkToCustomerStand'));
					StartP = __NFUN_215__(ProjectPointOntoQLine(PrevA.Location), __NFUN_213__(reqdist, LineDirection));
					reqdist = EndMarker.CollisionRadius;
				}
				// End:0x46E
				if(__NFUN_129__(bBeingHelped))
				{
					Dist = __NFUN_225__(__NFUN_216__(StartP, CheckA.Location));
					// End:0x46B
					if(__NFUN_177__(Dist, __NFUN_174__(reqdist, CheckA.CollisionRadius)))
					{
						// End:0x46B
						if(__NFUN_119__(lambc, none))
						{
							lambc.SetEndPoint(StartP, reqdist);
							// End:0x448
							if(lambc.__NFUN_281__('LegMotionToTarget'))
							{
								lambc.bPreserveMotionValues = true;
							}
							// End:0x46B
							if(__NFUN_129__(lambc.CheckToMoveUpInLine()))
							{
								lambc.QPointSaysMoveUpInLine();
							}
						}
					}
					// End:0x474
					continue;
				}
				FindNextOperator();
			}
		}		
	}	
	// End:0x489
	if(__NFUN_154__(usercount, 0))
	{
		bNoOneInLine = true;
	}
	ClearCutter(CheckA, bNoOneInLine);
	CurrentUserNum = usercount;
	// End:0x4E2
	if(__NFUN_129__(bPlayerValidEntry))
	{
		// End:0x4DF
		if(__NFUN_130__(__NFUN_151__(TempPlayerPointInLine, 0), __NFUN_153__(TempPlayerPointInLine, CurrentUserNum)))
		{
			bPlayerValidEntry = true;
			PlayerPointInLine = TempPlayerPointInLine;
		}		
	}
	else
	{
		// End:0x503
		if(__NFUN_150__(TempPlayerPointInLine, 1))
		{
			bPlayerValidEntry = false;
			PlayerPointInLine = -1;			
		}
		else
		{
			// End:0x519
			if(__NFUN_153__(TempPlayerPointInLine, 1))
			{
				PlayerPointInLine = TempPlayerPointInLine;
			}
		}
	}
	// End:0x532
	if(__NFUN_151__(CurrentUserNum, 0))
	{
		UpdateTime = 3.0000000;		
	}
	else
	{
		// End:0x557
		if(__NFUN_150__(CurrentOperatorI, MyOperators.Length))
		{
			MyOperators[CurrentOperatorI].ResetInterests();
		}
		UpdateTime = 7.0000000;
	}
	return;
}
