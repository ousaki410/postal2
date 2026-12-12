Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.HammerGetsStuck'
function HammerGetsStuck()
{
	local @NULL butteffects;

	StuckHammer = __NFUN_278__(HammerStuckClass, self,, Location);
	AttachToBone(StuckHammer, 'Bip01 pelvis');
	// End:0x6E
	if(__NFUN_119__(ButtHitClass, none))
	{
		butteffects = __NFUN_278__(ButtHitClass, self);
		butteffects.__NFUN_264__(ButtHitSound,,,, 100.0000000, GetRandPitch());
		AttachToBone(butteffects, 'Bip01 pelvis');
	}
	PlayButHittMoo();
	// End:0x88
	foreach __NFUN_313__(Class'GameTypes.AWPlayer', P)
	{
		// End:0x88
		break;		
	}	
	P.CowButtHit();
	__NFUN_165__(AWGameState(P2GameInfoSingle(Level.Game).TheGameState).LostSledgeInCow);
	// End:0x100
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		P.GetEntryLevel().EvaluateAchievement(P, 'BovineProstateInspector');
	}
	return;
}
