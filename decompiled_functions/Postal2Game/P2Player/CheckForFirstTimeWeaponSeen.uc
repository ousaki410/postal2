Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CheckForFirstTimeWeaponSeen'
function CheckForFirstTimeWeaponSeen()
{
	local @NULL CreatorPawn;

	// End:0xA2
	if(__NFUN_130__(__NFUN_154__(WeaponFirstTimeFireInstance, 0), __NFUN_114__(CreatorPawn, MyPawn)))
	{
		// End:0x9A
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_178__(__NFUN_195__(), 0.5000000), __NFUN_119__(P2Weapon(CreatorPawn.Weapon), none)), __NFUN_151__(int(P2Weapon(CreatorPawn.Weapon).ViolenceRank), 1)), AllowTalking()))
		{
			MyPawn.Say(MyPawn.myDialog.lDude_FirstSeenWithWeapon);
		}
		WeaponFirstTimeFireInstance = 2;
	}
	return;
}
