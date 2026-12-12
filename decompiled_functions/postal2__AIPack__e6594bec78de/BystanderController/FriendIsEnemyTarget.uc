Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.FriendIsEnemyTarget'
function FriendIsEnemyTarget()
{
	local @NULL Aggressor;

	// End:0x109
	if(__NFUN_119__(Aggressor, none))
	{
		// End:0x109
		if(__NFUN_130__(__NFUN_119__(Aggressor.Controller, none), __NFUN_119__(PersonController(Aggressor.Controller), none)))
		{
			per = PersonController(Aggressor.Controller);
			// End:0xA3
			if(__NFUN_130__(__NFUN_119__(per.Attacker, none), __NFUN_119__(per.Attacker.Controller, none)))
			{
				cont = per.Attacker.Controller;
			}
			// End:0x109
			if(__NFUN_119__(cont, none))
			{
				// End:0x109
				if(__NFUN_132__(__NFUN_132__(__NFUN_114__(per.Attacker, MyPawn), __NFUN_130__(cont.bIsPlayer, MyPawn.bPlayerIsFriend)), SameGang(per.Attacker)))
				{
					return true;
				}
			}
		}
	}
	return false;
	return;
}
