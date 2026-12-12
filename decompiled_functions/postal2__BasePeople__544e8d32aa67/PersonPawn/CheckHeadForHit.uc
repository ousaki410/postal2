Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.CheckHeadForHit'
function CheckHeadForHit()
{
	local @NULL HitLocation;

	// End:0x0D
	if(__NFUN_114__(myHead, none))
	{
		return false;
	}
	// End:0x34
	if(bEasyHit)
	{
		userad = __NFUN_171__(2.5000000, myHead.CollisionHeight);		
	}
	else
	{
		userad = myHead.CollisionHeight;
	}
	ZDist = __NFUN_175__(HitLocation.Z, __NFUN_174__(myHead.Location.Z, float(5)));
	// End:0x89
	if(__NFUN_177__(ZDist, __NFUN_169__(userad)))
	{
		return true;		
	}
	else
	{
		return false;
	}
	return;
}
