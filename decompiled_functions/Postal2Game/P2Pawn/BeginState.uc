Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.Dying.BeginState'
simulated function BeginState()
{
	local @NULL CheckP;

	// End:0x16
	if(__NFUN_132__(bPendingDelete, bDeleteMe))
	{
		return;
	}
	// End:0x40F
	if(__NFUN_129__(bCompletedDeadSetup))
	{
		// End:0x91
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(StasisPartner, none), __NFUN_129__(StasisPartner.bDeleteMe)), __NFUN_151__(StasisPartner.Health, 0)), __NFUN_119__(LambController(StasisPartner.Controller), none)))
		{
			LambController(StasisPartner.Controller).PartnerReviveFromStasis(self);
		}
		// End:0xCB
		if(__NFUN_130__(__NFUN_119__(DamageInstigator, none), __NFUN_119__(DamageInstigator.Controller, none)))
		{
			DamageInstigator.Controller.Target = none;
		}
		// End:0x1AB
		if(DiedNormally())
		{
			// End:0x1AA
			foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, 4096.0000000, Location)
			{
				// End:0x1A9
				if(__NFUN_130__(__NFUN_119__(CheckP, self), __NFUN_119__(CheckP, none)))
				{
					personc = PersonController(CheckP.Controller);
					// End:0x163
					if(__NFUN_130__(__NFUN_119__(personc, none), personc.__NFUN_281__('WatchForViolence')))
					{
						personc.Focus = self;
						personc.ViolenceWatchDeath(self);
						// End:0x1A9
						continue;
					}
					// End:0x1A9
					if(__NFUN_119__(P2Player(CheckP.Controller), none))
					{
						P2Player(CheckP.Controller).SomeoneDied(self, P2Pawn(DamageInstigator), DyingDamageType);
					}
				}				
			}			
		}
		// End:0x1DD
		if(__NFUN_130__(bTearOff, __NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer))))
		{
			LifeSpan = 1.0000000;			
		}
		else
		{
			// End:0x21A
			if(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_Client)), __NFUN_154__(int(Level.NetMode), int(NM_ListenServer))))
			{
				__NFUN_280__(12.0000000, false);
			}
		}
		__NFUN_262__(bCollideActors, false, false);
		// End:0x260
		if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)))
		{
			bCollideWorld = true;
		}
		bInvulnerableBody = true;
		// End:0x2AB
		if(__NFUN_119__(Controller, none))
		{
			// End:0x298
			if(Controller.bIsPlayer)
			{
				Controller.PawnDied(self);				
			}
			else
			{
				Controller.__NFUN_279__();
				Controller = none;
			}
		}
		// End:0x3F2
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
		{
			// End:0x3DA
			if(__NFUN_129__(bPlayer))
			{
				// End:0x3D7
				if(bReportDeath)
				{
					// End:0x347
					if(NoDeadBodyMarker())
					{
						// End:0x344
						if(__NFUN_180__(P2GameInfo(Level.Game).BodiesLifetimeMax, float(0)))
						{
							P2GameInfo(Level.Game).AddDeadBody(self);
							__NFUN_280__(30.0000000, false);
						}						
					}
					else
					{
						myMarker = __NFUN_278__(Class'Postal2Game.DeadBodyMarker', self,, Location);
						// End:0x393
						if(__NFUN_119__(P2GameInfo(Level.Game), none))
						{
							P2GameInfo(Level.Game).AddDeadBody(self);
						}
					}
					// End:0x3D7
					if(__NFUN_181__(P2GameInfo(Level.Game).BodiesLifetimeMax, float(0)))
					{
						__NFUN_280__(P2GameInfo(Level.Game).BodiesLifetimeMax, false);
					}
				}				
			}
			else
			{
				myMarker = __NFUN_278__(Class'Postal2Game.DeadDudeMarker', self,, Location);
			}			
		}
		else
		{
			// End:0x407
			if(__NFUN_155__(int(Physics), int(14)))
			{
				__NFUN_3970__(2);
			}
		}
		bCompletedDeadSetup = true;
	}
	return;
}
