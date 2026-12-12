Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.BlockMelee'
function BlockMelee()
{
	local @NULL MeleeAttacker;

	// End:0x148
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(Health, 0), __NFUN_129__(bDeleteMe)), bHasViolentWeapon), __NFUN_114__(MyBodyFire, none)), __NFUN_129__(bIsCrouched)), __NFUN_129__(bIsDeathCrawling)), __NFUN_129__(bIsKnockedOut)), __NFUN_176__(__NFUN_195__(), BlockMeleeFreq)), __NFUN_119__(P2Weapon(Weapon), none)), __NFUN_132__(__NFUN_154__(int(P2Weapon(Weapon).GetFiringStyle()), int(4)), __NFUN_154__(int(P2Weapon(Weapon).GetFiringStyle()), int(5)))))
	{
		Rot = Vector(Rotation);
		Dir = __NFUN_216__(MeleeAttacker.Location, Location);
		Dir.Z = 0.0000000;
		Dir = __NFUN_226__(Dir);
		dot1 = __NFUN_219__(Rot, Dir);
		// End:0x148
		if(__NFUN_177__(dot1, 0.0500000))
		{
			// End:0x148
			if(__NFUN_119__(PersonController(Controller), none))
			{
				PersonController(Controller).PerfomBlockMelee(MeleeAttacker);
			}
		}
	}
	return;
}
