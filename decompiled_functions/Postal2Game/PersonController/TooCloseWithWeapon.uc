Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.TooCloseWithWeapon'
function TooCloseWithWeapon()
{
	local @NULL CheckMe;

	p2weap = P2Weapon(CheckMe.Weapon);
	// End:0x3D
	if(__NFUN_119__(p2weap, none))
	{
		rank = int(p2weap.ViolenceRank);		
	}
	else
	{
		return false;
	}
	// End:0x78
	if(p2weap.bMeleeWeapon)
	{
		// End:0x75
		if(bAlert)
		{
			Dist = __NFUN_171__(2.0000000, p2weap.UseMeleeDist);
		}		
	}
	else
	{
		Dist = __NFUN_174__(__NFUN_171__(2.0000000, CheckMe.CollisionRadius), float(__NFUN_144__(60, rank)));
	}
	// End:0xCC
	if(__NFUN_178__(__NFUN_225__(__NFUN_216__(CheckMe.Location, MyPawn.Location)), Dist))
	{
		return true;
	}
	return false;
	return;
}
