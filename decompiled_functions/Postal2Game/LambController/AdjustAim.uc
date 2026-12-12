Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.AdjustAim'
function AdjustAim()
{
	local @NULL FiredAmmunition;

	// End:0x11
	if(__NFUN_114__(Enemy, none))
	{
		return Rotation;
	}
	TargetPoint = Enemy.Location;
	hitline = __NFUN_216__(TargetPoint, projStart);
	fdist = __NFUN_225__(hitline);
	// End:0x7A
	if(__NFUN_176__(fdist, Pawn.SightRadius))
	{
		disterror = __NFUN_172__(fdist, Pawn.SightRadius);		
	}
	else
	{
		disterror = 1.0000000;
	}
	pterror = __NFUN_171__(__NFUN_171__(disterror, float(3)), Enemy.CollisionRadius);
	pthalf = __NFUN_172__(pterror, float(2));
	__NFUN_184__(TargetPoint.X, __NFUN_175__(__NFUN_171__(pterror, __NFUN_195__()), pthalf));
	__NFUN_184__(TargetPoint.Y, __NFUN_175__(__NFUN_171__(pterror, __NFUN_195__()), pthalf));
	__NFUN_184__(TargetPoint.Z, __NFUN_175__(__NFUN_171__(pterror, __NFUN_195__()), pthalf));
	hitline = __NFUN_216__(TargetPoint, projStart);
	checkrot = Rotator(hitline);
	return checkrot;
	return;
}
