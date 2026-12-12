Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2TriggerVolume.IsRelevant'
function IsRelevant()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_129__(bInitiallyActive))
	{
		return false;
	}
	switch(TriggerType)
	{
		// End:0x40
		case 5:
			return __NFUN_130__(__NFUN_119__(Pawn(Other), none), Pawn(Other).IsHumanControlled());
		// End:0x85
		case 0:
			return __NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_132__(Pawn(Other).IsPlayerPawn(), Pawn(Other).WasPlayerPawn()));
		// End:0xA1
		case 2:
			return __NFUN_258__(Other.Class, ClassProximityType);
		// End:0xA8
		case 3:
			return true;
		// End:0xDA
		case 4:
			return __NFUN_130__(__NFUN_119__(Projectile(Other), none), __NFUN_179__(Projectile(Other).Damage, DamageThreshold));
		// End:0xFFFF
		default:
			return;
			break;
	}
}
