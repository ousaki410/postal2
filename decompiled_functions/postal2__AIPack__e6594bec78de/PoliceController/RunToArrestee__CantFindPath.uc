Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.RunToArrestee.CantFindPath'
function CantFindPath()
{
	local @NULL Dest;

	// End:0xCE
	if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_132__(__NFUN_132__(__NFUN_254__(MyNextState, 'TellHimToFreeze'), __NFUN_254__(MyNextState, 'TellHimToDropWeapon')), __NFUN_254__(MyNextState, 'ShootAtAttacker'))))
	{
		// End:0xC3
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(MyPawn.bHasDistanceWeapon, __NFUN_119__(P2Weapon(Attacker.Weapon), none)), __NFUN_151__(int(P2Weapon(Attacker.Weapon).ViolenceRank), 0)), __NFUN_548__(MyPawn.Location, Attacker.Location)))
		{
			GotoStateSave('ShootAtAttackerDistance');			
		}
		else
		{
			GotoStateSave('WatchAttackerHighUp');
		}
	}
	return;
}
