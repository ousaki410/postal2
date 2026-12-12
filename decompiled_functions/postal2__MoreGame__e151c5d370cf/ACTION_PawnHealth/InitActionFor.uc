Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_PawnHealth.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x300
	foreach C.__NFUN_313__(Class'Engine.Pawn', P, PawnTag)
	{
		Health = float(P.Health);
		fpawn = FPSPawn(P);
		// End:0xB7
		if(__NFUN_114__(fpawn, none))
		{
			__NFUN_232__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "and"), string(P)), " - No FPSPawn detected, cannot perform operations with HealthMax."));
			HealthMax = Health;			
		}
		else
		{
			HealthMax = fpawn.HealthMax;
			// End:0x11F
			if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bIgnoreCrackHealth), __NFUN_119__(P2Pawn(P), none)), __NFUN_177__(P2Pawn(P).CrackAddictionTime, float(0))))
			{
				__NFUN_182__(HealthMax, P2Pawn(P).CrackMaxHealthPercentage);
			}
		}
		// End:0x173
		if(__NFUN_181__(NewHealth, float(0)))
		{
			// End:0x14A
			if(bNewHealthAsPercentOfCurrent)
			{
				Health = __NFUN_171__(NewHealth, Health);				
			}
			else
			{
				// End:0x168
				if(bNewHealthAsPercentOfMax)
				{
					Health = __NFUN_171__(NewHealth, HealthMax);					
				}
				else
				{
					Health = NewHealth;
				}
			}
		}
		// End:0x1A9
		if(__NFUN_181__(NewHealthMax, float(0)))
		{
			// End:0x19E
			if(bNewHealthMaxAsPercent)
			{
				HealthMax = __NFUN_171__(NewHealthMax, HealthMax);				
			}
			else
			{
				HealthMax = NewHealthMax;
			}
		}
		__NFUN_184__(Health, DeltaHealth);
		__NFUN_184__(HealthMax, DeltaHealthMax);
		HealthMax = __NFUN_246__(HealthMax, 1.0000000, HealthMax);
		Health = __NFUN_246__(Health, 1.0000000, HealthMax);
		// End:0x243
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bIgnoreCrackHealth), __NFUN_119__(P2Pawn(P), none)), __NFUN_177__(P2Pawn(P).CrackAddictionTime, float(0))))
		{
			__NFUN_183__(HealthMax, P2Pawn(P).CrackMaxHealthPercentage);
		}
		HealthMax = __NFUN_246__(HealthMax, 1.0000000, HealthMax);
		// End:0x2C8
		if(__NFUN_130__(__NFUN_130__(__NFUN_176__(Health, float(P.Health)), __NFUN_177__(float(P.Health), fpawn.HealthMax)), __NFUN_132__(__NFUN_177__(DeltaHealth, float(0)), __NFUN_130__(__NFUN_179__(NewHealth, 1.0000000), bNewHealthAsPercentOfMax))))
		{
			continue;			
		}
		P.Health = int(Health);
		// End:0x2FF
		if(__NFUN_119__(fpawn, none))
		{
			fpawn.SetMaxHealth(int(HealthMax));
		}		
	}	
	return false;
	return;
}
