Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.FireWeaponAt'
function FireWeaponAt()
{
	local @NULL ShootActor;

	Focus = ShootActor;
	// End:0x68
	if(__NFUN_119__(MyPawn.Weapon, none))
	{
		// End:0x3E
		if(__NFUN_129__(MyPawn.Weapon.HasAmmo()))
		{
			return false;
		}
		__NFUN_299__(MyPawn.Rotation);
		MyPawn.Weapon.BotFire(false);
	}
	return true;
	return;
}
