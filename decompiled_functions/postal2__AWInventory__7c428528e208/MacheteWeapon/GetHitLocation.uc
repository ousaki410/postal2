Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteWeapon.GetHitLocation'
function GetHitLocation()
{
	local @NULL Xdir;

	// End:0x2A5
	if(__NFUN_151__(hitpawn.Health, 0))
	{
		usev = __NFUN_216__(startpt, hitpawn.Location);
		usev.Z = 0.0000000;
		aimdot = __NFUN_219__(__NFUN_226__(usev), Vector(Instigator.Rotation));
		aimcross = __NFUN_220__(usev, Vector(Instigator.Rotation));
		dirdot = __NFUN_219__(__NFUN_226__(usev), Vector(hitpawn.Rotation));
		usecoords = hitpawn.GetBoneCoords('MALE01 neck');
		// End:0xEA
		if(__NFUN_177__(HitLoc.Z, __NFUN_175__(usecoords.Origin.Z, 10.0000000)))
		{
			SeverHit = 1;
			return HitLoc;			
		}
		else
		{
			usev = hitpawn.Location;
			__NFUN_185__(usev.Z, 25.0000000);
			// End:0x29C
			if(__NFUN_132__(__NFUN_132__(__NFUN_176__(HitLoc.Z, usev.Z), __NFUN_177__(aimdot, -0.9950000)), __NFUN_130__(__NFUN_177__(dirdot, __NFUN_169__(0.8000000)), __NFUN_176__(dirdot, 0.8000000))))
			{
				// End:0x209
				if(__NFUN_176__(__NFUN_171__(dirdot, aimcross.Z), float(0)))
				{
					userot = hitpawn.Rotation;
					__NFUN_162__(userot.Yaw, 16383);
					usev = __NFUN_215__(hitpawn.Location, __NFUN_213__(__NFUN_171__(float(2), hitpawn.CollisionRadius), Vector(userot)));
					HitLoc.X = usev.X;
					HitLoc.Y = usev.Y;
					SeverHit = 1;
					return HitLoc;					
				}
				else
				{
					userot = hitpawn.Rotation;
					__NFUN_161__(userot.Yaw, 16383);
					usev = __NFUN_215__(hitpawn.Location, __NFUN_213__(__NFUN_171__(float(2), hitpawn.CollisionRadius), Vector(userot)));
					HitLoc.X = usev.X;
					HitLoc.Y = usev.Y;
					SeverHit = 1;
					return HitLoc;
				}				
			}
			else
			{
				return HitLoc;
			}
		}		
	}
	else
	{
		SeverHit = 1;
		return endpt;
	}
	return;
}
