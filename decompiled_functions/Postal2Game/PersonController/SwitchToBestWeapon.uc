Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SwitchToBestWeapon'
exec function SwitchToBestWeapon()
{
	local float usedist;

	// End:0x1B
	if(MyPawn.bMissingLimbs)
	{
		DoDeathCrawlAway(true);
		return;
	}
	// End:0x27F
	if(__NFUN_130__(__NFUN_177__(MyPawn.WeapChangeDist, float(0)), __NFUN_119__(Attacker, none)))
	{
		usedist = __NFUN_225__(__NFUN_216__(MyPawn.Location, Attacker.Location));
		// End:0x12C
		if(__NFUN_132__(__NFUN_114__(MyPawn.Weapon, none), __NFUN_154__(int(P2Weapon(MyPawn.Weapon).ViolenceRank), 0)))
		{
			// End:0xF1
			if(__NFUN_177__(usedist, MyPawn.WeapChangeDist))
			{
				SwitchToThisWeapon(int(MyPawn.FarWeap.default.InventoryGroup), int(MyPawn.FarWeap.default.GroupOffset));				
			}
			else
			{
				SwitchToThisWeapon(int(MyPawn.CloseWeap.default.InventoryGroup), int(MyPawn.CloseWeap.default.GroupOffset));
			}			
		}
		else
		{
			// End:0x1C8
			if(__NFUN_130__(__NFUN_177__(usedist, __NFUN_171__(1.2000000, MyPawn.WeapChangeDist)), __NFUN_132__(__NFUN_114__(MyPawn.Weapon, none), __NFUN_119__(MyPawn.Weapon.Class, MyPawn.FarWeap))))
			{
				SwitchToThisWeapon(int(MyPawn.FarWeap.default.InventoryGroup), int(MyPawn.FarWeap.default.GroupOffset));				
			}
			else
			{
				// End:0x261
				if(__NFUN_130__(__NFUN_176__(usedist, __NFUN_171__(0.8000000, MyPawn.WeapChangeDist)), __NFUN_132__(__NFUN_114__(MyPawn.Weapon, none), __NFUN_119__(MyPawn.Weapon.Class, MyPawn.CloseWeap))))
				{
					SwitchToThisWeapon(int(MyPawn.CloseWeap.default.InventoryGroup), int(MyPawn.CloseWeap.default.GroupOffset));
				}
			}
		}
		WorkFloat = __NFUN_172__(MyPawn.GetTwitch(), float(3));		
	}
	else
	{
		// End:0x28E
		if(DecideToPickBestWeapon())
		{
			super(Controller).SwitchToBestWeapon();
		}
		WorkFloat = __NFUN_172__(MyPawn.GetTwitch(), float(3));
	}
	return;
}
