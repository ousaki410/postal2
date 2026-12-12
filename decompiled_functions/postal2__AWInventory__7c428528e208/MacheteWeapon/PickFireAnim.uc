Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteWeapon.PickFireAnim'
simulated function PickFireAnim()
{
	local name ReturnValue;

	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(float(2), X), UseMeleeDist));
	HitActor = __NFUN_277__(HitLoc, HitNormal, EndTrace, StartTrace, true);
	// End:0x15C
	if(__NFUN_130__(__NFUN_119__(PersonPawn(HitActor), none), __NFUN_151__(PersonPawn(HitActor).Health, 0)))
	{
		usev = __NFUN_216__(HitLoc, HitActor.Location);
		usecoords = HitActor.GetBoneCoords('MALE01 neck');
		// End:0x101
		if(__NFUN_177__(HitLoc.Z, usecoords.Origin.Z))
		{
			bSideways = true;			
		}
		else
		{
			// End:0x11B
			if(__NFUN_176__(usev.Z, float(0)))
			{
				bSideways = true;
			}
		}
		// End:0x140
		if(bSideways)
		{
			// End:0x137
			if(__NFUN_155__(__NFUN_167__(2), 0))
			{
				return 'Shoot1Left';				
			}
			else
			{
				return 'Shoot1Right';
			}			
		}
		else
		{
			// End:0x153
			if(__NFUN_155__(__NFUN_167__(2), 0))
			{
				return 'Shoot1Down1';				
			}
			else
			{
				return 'Shoot1Down2';
			}
		}		
	}
	else
	{
		i = __NFUN_167__(4);
		switch(i)
		{
			// End:0x177
			case 0:
				return 'Shoot1Down1';
			// End:0x181
			case 1:
				return 'Shoot1Down2';
			// End:0x18C
			case 2:
				return 'Shoot1Left';
			// End:0x197
			case 3:
				return 'Shoot1Right';
			// End:0xFFFF
			default:
				break;
			}
	}
	return;
}
