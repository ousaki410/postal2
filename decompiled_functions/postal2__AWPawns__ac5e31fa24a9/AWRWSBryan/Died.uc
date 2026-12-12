Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWRWSBryan.Died'
function Died()
{
	local @NULL Killer;

	AWGameState(AWGameSP(Level.Game).TheGameState).BryanSurvived = 0;
	AWGameSP(Level.Game).MultCast = __NFUN_147__(5, 1);
	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " cheattest, died, setting multi cast "), string(AWGameSP(Level.Game).MultCast)));
	super(PersonPawn).Died(Killer, DamageType, HitLocation);
	return;
}
