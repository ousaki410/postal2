Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.ReduceArmor'
function ReduceArmor()
{
	local float ArmorDamage;

	super(P2Pawn).ReduceArmor(ArmorDamage, HitLocation);
	// End:0x8F
	if(__NFUN_130__(__NFUN_130__(__NFUN_177__(ArmorDamage, float(0)), __NFUN_119__(P2Player(Controller), none)), __NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer))))
	{
		__NFUN_278__(Class<KevlarInv>(P2Player(Controller).HudArmorClass).default.EffectClass, self,, HitLocation);
	}
	return;
}
