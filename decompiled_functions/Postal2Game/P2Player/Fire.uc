Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.Fire'
exec function Fire()
{
	local float f;

	// End:0x21
	if(__NFUN_114__(Level.Pauser, PlayerReplicationInfo))
	{
		SetPause(false);
		return;
	}
	// End:0x146
	if(__NFUN_130__(__NFUN_119__(Pawn, none), __NFUN_119__(Pawn.Weapon, none)))
	{
		DualWieldWeapon = P2DualWieldWeapon(Pawn.Weapon);
		// End:0xCE
		if(__NFUN_130__(__NFUN_119__(DualWieldWeapon, none), DualWieldWeapon.bDualWielding))
		{
			// End:0x9A
			if(bDualWieldSwap)
			{
				DualWieldWeapon.Fire(f);				
			}
			else
			{
				// End:0xCB
				if(__NFUN_119__(DualWieldWeapon.LeftWeapon, none))
				{
					DualWieldWeapon.LeftWeapon.Fire(f);
				}
			}			
		}
		else
		{
			// End:0x129
			if(__NFUN_130__(__NFUN_119__(P2Weapon(Pawn.Weapon), none), P2Weapon(Pawn.Weapon).bContextualFireSwap))
			{
				Pawn.Weapon.AltFire(f);				
			}
			else
			{
				Pawn.Weapon.Fire(f);
			}
		}
	}
	return;
}
