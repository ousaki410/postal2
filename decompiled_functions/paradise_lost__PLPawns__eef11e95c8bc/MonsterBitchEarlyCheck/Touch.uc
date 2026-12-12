Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchEarlyCheck.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x3A
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Owner, none), __NFUN_114__(Pawn(Owner), none)), __NFUN_114__(Pawn(Owner).Controller, none)))
	{
		return;
	}
	// End:0x120
	if(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_114__(MonsterBitch(Owner), none), __NFUN_114__(MonsterBitch(Owner).GreatEye, none)), MonsterBitch(Owner).GreatEye.bDeleteMe), __NFUN_132__(__NFUN_114__(Other.Class, MonsterBitchController(Pawn(Owner).Controller).Spit_Rock_Class), __NFUN_114__(Other.Class, MonsterBitchController(Pawn(Owner).Controller).Spit_Car_Class))))
	{
		DelayedHitActor.Insert(0, 1);
		DelayedHitActor[0] = Other;
		// End:0x11D
		if(__NFUN_153__(DelayedHitActor.Length, 1))
		{
			__NFUN_280__(0.1000000, false);
		}		
	}
	else
	{
		// End:0x199
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Projectile(Other), none), __NFUN_119__(Pawn(Other.Owner).Controller, none)), __NFUN_119__(PlayerController(Pawn(Other.Owner).Controller), none)))
		{
			MonsterBitch(Owner).ProjectileComing(Other);			
		}
		else
		{
			// End:0x1C2
			if(__NFUN_119__(AWCatPawn(Other), none))
			{
				MonsterBitch(Owner).DervishComing(Other);
			}
		}
	}
	return;
}
