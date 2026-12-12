Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PressingAltFire'
simulated function PressingAltFire()
{
	local bool ReturnValue;

	// End:0x8C
	if(__NFUN_130__(bDualWieldSwap, __NFUN_119__(P2Weapon(Pawn.Weapon), none)))
	{
		// End:0x8C
		if(__NFUN_132__(P2Weapon(Pawn.Weapon).bContextualFireSwap, __NFUN_130__(__NFUN_119__(P2DualWieldWeapon(Pawn.Weapon), none), P2DualWieldWeapon(Pawn.Weapon).bDualWielding)))
		{
			return __NFUN_155__(int(bFire), 0);
		}
	}
	return __NFUN_155__(int(bAltFire), 0);
	return;
}
