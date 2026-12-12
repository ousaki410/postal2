Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.Jumping.DamagePawnsOnLanding'
function DamagePawnsOnLanding()
{
	local @NULL otherpawn;

	// End:0xEE
	foreach __NFUN_312__(Class'FPSGame.FPSPawn', otherpawn, 250.0000000, Pawn.Location)
	{
		// End:0xED
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)), __NFUN_119__(otherpawn, Pawn)))
		{
			GiveUpCount = 0;
			Dir = __NFUN_215__(__NFUN_226__(__NFUN_216__(otherpawn.Location, MyPawn.Location)), __NFUN_252__());
			HitPos = __NFUN_216__(otherpawn.Location, __NFUN_213__(otherpawn.CollisionRadius, Dir));
			otherpawn.TakeDamage(PounceDamage, MyPawn, HitPos, __NFUN_213__(float(1250000), Dir), AttackDamageType);
			MakePeopleScared(Class'MoreGame.AnimalAttackMarker');
		}		
	}	
	return;
}
