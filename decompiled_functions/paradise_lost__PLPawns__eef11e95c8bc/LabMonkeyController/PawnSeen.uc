Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.PawnSeen'
function PawnSeen()
{
	local @NULL Other;

	// End:0x1F
	if(__NFUN_132__(__NFUN_119__(Enemy, none), __NFUN_119__(AnimalPawn(Other), none)))
	{
		return;
	}
	// End:0xB8
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(Other, PostalDude)), __NFUN_151__(Other.Health, 0)), __NFUN_119__(Other, Pawn)), __NFUN_114__(LabMonkey(Other), none)), __NFUN_132__(__NFUN_114__(PostalDude, none), __NFUN_176__(__NFUN_225__(__NFUN_216__(Other.Location, PostalDude.Location)), EnemyAbandonRadius))))
	{
		Enemy = Other;
	}
	// End:0xC9
	if(__NFUN_119__(Enemy, none))
	{
		SetupToAttackEnemy();
	}
	return;
}
