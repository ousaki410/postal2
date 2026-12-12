Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.DropHammer'
function DropHammer()
{
	local @NULL newmac;

	// End:0xAF
	if(__NFUN_119__(StuckHammer, none))
	{
		UseLoc = StuckHammer.Location;
		RemoveHammer();
		newmac = __NFUN_278__(HammerPickupClass, Owner,, UseLoc);
		// End:0xAF
		if(__NFUN_119__(newmac, none))
		{
			newmac.bRecordAfterPickup = false;
			UseMom = __NFUN_211__(Vector(Rotation));
			__NFUN_184__(UseMom.Z, __NFUN_171__(__NFUN_195__(), float(1000)));
			UseMom = UseMom;
			newmac.TakeDamage(1, Instigator, Location, UseMom, Class'Engine.DamageType');
		}
	}
	return;
}
