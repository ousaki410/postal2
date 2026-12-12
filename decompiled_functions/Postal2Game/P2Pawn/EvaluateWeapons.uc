Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.EvaluateWeapons'
function EvaluateWeapons()
{
	local @NULL Inv;

	Inv = Inventory;
	bHasViolentWeapon = false;
	bHasDistanceWeapon = false;
	J0x1B:

	// End:0x90 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		weapinv = P2Weapon(Inv);
		// End:0x79
		if(__NFUN_119__(weapinv, none))
		{
			// End:0x5F
			if(__NFUN_151__(int(weapinv.ViolenceRank), 0))
			{
				bHasViolentWeapon = true;
			}
			// End:0x79
			if(weapinv.bMeleeWeapon)
			{
				bHasDistanceWeapon = true;
			}
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x1B;
	}
	return;
}
