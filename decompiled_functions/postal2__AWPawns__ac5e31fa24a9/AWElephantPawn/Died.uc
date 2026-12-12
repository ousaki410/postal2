Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWElephantPawn.Died'
function Died()
{
	local @NULL Killer;

	// End:0x10A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(Killer, none)), Killer.bIsPlayer))
	{
		// End:0x10A
		if(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage')))
		{
			AWGameState(AWGameSP(Level.Game).TheGameState).KillElephantsScythe = 0;
			AWGameSP(Level.Game).FinStop = __NFUN_147__(23, 1);
			__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " cheattest, died, setting fin stop "), string(AWGameSP(Level.Game).FinStop)));
		}
	}
	super.Died(Killer, DamageType, HitLocation);
	return;
}
