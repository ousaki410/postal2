Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.HeadRemoved'
function HeadRemoved()
{
	local @NULL Gweap;

	// End:0xBB
	if(__NFUN_119__(AWDude(Pawn), none))
	{
		__NFUN_166__(AWDude(Pawn).GaryHeads);
		// End:0xBB
		if(__NFUN_152__(AWDude(Pawn).GaryHeads, 0))
		{
			Gweap = GaryHeadWeapon(AWDude(Pawn).FindInventoryType(GWeapClass));
			// End:0xA7
			if(__NFUN_119__(Gweap, none))
			{
				// End:0x98
				if(__NFUN_119__(GaryHeadWeapon(Pawn.Weapon), none))
				{
					Gweap.RemoveMe();					
				}
				else
				{
					Gweap.RemoveMe2();
				}
			}
			P2HUD(myHUD).StopGaryEffects();
		}
	}
	return;
}
