Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.PeeAll'
exec function PeeAll()
{
	local @NULL CheckP;

	// End:0x16
	if(__NFUN_129__(RecordCheater("PeeAll", true)))
	{
		return;
	}
	// End:0x30
	if(bPeeAll)
	{
		NormalizeThem(true);
		bPeeAll = false;
		return;
	}
	// End:0xE7
	foreach Outer.__NFUN_313__(Class'Postal2Game.P2Pawn', CheckP)
	{
		// End:0xE6
		if(__NFUN_119__(PersonController(CheckP.Controller), none))
		{
			// End:0x8E
			if(__NFUN_176__(CheckP.PainThreshold, 1.0000000))
			{
				CheckP.PainThreshold = 1.0000000;
			}
			// End:0xBA
			if(__NFUN_176__(CheckP.Cajones, 1.0000000))
			{
				CheckP.Cajones = 1.0000000;
			}
			CheckP.CreateInventory("Inventory.xNPCUrethraWeapon");
		}		
	}	
	bPeeAll = true;
	return;
}
