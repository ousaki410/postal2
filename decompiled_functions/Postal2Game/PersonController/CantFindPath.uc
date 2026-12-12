Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunToTargetIgnoreAll.CantFindPath'
function CantFindPath()
{
	local @NULL Dest;

	// End:0x76
	if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_254__(MyNextState, 'ShootAtAttacker')))
	{
		// End:0x6B
		if(__NFUN_130__(MyPawn.bHasDistanceWeapon, __NFUN_548__(MyPawn.Location, Attacker.Location)))
		{
			Focus = Attacker;
			GotoStateSave('ShootAtAttackerDistance');			
		}
		else
		{
			GotoStateSave('WatchAttackerHighUp');
		}
	}
	return;
}
