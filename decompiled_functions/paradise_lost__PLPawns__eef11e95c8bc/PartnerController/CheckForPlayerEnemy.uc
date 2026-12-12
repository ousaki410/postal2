Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.CheckForPlayerEnemy'
function CheckForPlayerEnemy()
{
	local @NULL FPSP;

	FPSP = FPSPawn(Player);
	// End:0xA8
	if(__NFUN_154__(int(CurrentCommand), int(2)))
	{
		ThreatFindOrigin = __NFUN_215__(Pawn.Location, Pawn.EyePosition());
		// End:0xA4
		foreach __NFUN_312__(Class'FPSGame.FPSPawn', FPSP, ThreatFindRadius, ThreatFindOrigin)
		{
			// End:0xA3
			if(__NFUN_132__(__NFUN_132__(IsHostileRWSGuy(FPSP), __NFUN_130__(bInHostileTerritory, IsArmed(FPSP))), IsPotentialThreatToPlayer(FPSP)))
			{
				SetAttackTarget(FPSP);
			}			
		}				
	}
	else
	{
		// End:0x100
		if(__NFUN_132__(__NFUN_130__(__NFUN_119__(FPSP, none), __NFUN_119__(FPSP.DamageInstigator, none)), __NFUN_130__(__NFUN_119__(PlayerController, none), __NFUN_119__(PlayerController.Enemy, none))))
		{
			SetAttackTarget(PlayerController.Enemy);
		}
		// End:0x1A0
		if(__NFUN_119__(Player, none))
		{
			ThreatFindOrigin = __NFUN_215__(Player.Location, Player.EyePosition());
			// End:0x19F
			foreach __NFUN_312__(Class'FPSGame.FPSPawn', FPSP, ThreatFindRadius, ThreatFindOrigin)
			{
				// End:0x19E
				if(__NFUN_132__(__NFUN_132__(IsHostileRWSGuy(FPSP), __NFUN_130__(bInHostileTerritory, IsArmed(FPSP))), __NFUN_132__(IsPotentialThreatToPlayer(FPSP), IsPotentialThreatToSelf(FPSP))))
				{
					SetAttackTarget(FPSP);
				}				
			}			
		}
	}
	return;
}
