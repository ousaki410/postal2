Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.KrotchyController.ShootAtAttacker.EvaluateAttacker'
function EvaluateAttacker()
{
	SwitchToBestWeapon();
	// End:0x7B
	if(__NFUN_179__(NonDamageTaken, NonDamageMax))
	{
		NonDamageTaken = 0.0000000;
		NonDamageMax = __NFUN_171__(3.0000000, NonDamageMax);
		FocalPoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(100), Vector(MyPawn.Rotation)));
		Focus = none;
		SetNextState('ShootAtAttacker');
		GotoStateSave('LaughAtAttacker');
	}
	return;
}
