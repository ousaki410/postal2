Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.ClassicHandsCheckboxChanged'
function ClassicHandsCheckboxChanged()
{
	// End:0x109
	if(bInitialized)
	{
		CheckboxChange("Postal2Game.xPatchManager bClassicHands", ClassicHandsCheckbox.GetValue(), InfoTitle, OldskoolCrapText, __NFUN_130__(ClassicHandsCheckbox.GetValue(), __NFUN_132__(__NFUN_132__(NoAWWeaponsCheckbox.GetValue(), AllowExceptionsCheckbox.GetValue()), GetGameSingle().IsWeekend())));
		// End:0x109
		if(__NFUN_119__(GetPlayerOwner().Pawn.Weapon, none))
		{
			P2Weapon(GetPlayerOwner().Pawn.Weapon).SetRightHandedMesh();
			P2Weapon(GetPlayerOwner().Pawn.Weapon).PlayIdleAnim();
		}
	}
	return;
}
