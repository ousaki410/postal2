Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ArcadePawnSpawner.SpecificInits'
function SpecificInits()
{
	local @NULL Spawned;

	checkpawn = P2Pawn(Spawned);
	// End:0x9A
	if(__NFUN_119__(checkpawn, none))
	{
		// End:0x3A
		if(__NFUN_119__(InitDialogClass, none))
		{
			checkpawn.DialogClass = InitDialogClass;
		}
		i = 0;
		J0x41:

		// End:0x9A [Loop If]
		if(__NFUN_150__(i, checkpawn.BaseEquipment.Length))
		{
			// End:0x90
			if(__NFUN_119__(InitBaseEquipment[i], none))
			{
				checkpawn.BaseEquipment[i].WeaponClass = InitBaseEquipment[i];
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x41;
		}
	}
	super.SpecificInits(Spawned);
	TriggerEvent(Event, self, Instigator);
	return;
}
