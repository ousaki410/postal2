Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.PlayerHintDropWeapon'
function PlayerHintDropWeapon()
{
	local @NULL MyAttacker;

	// End:0x16
	if(__NFUN_129__(MyPawn.bTeamLeader))
	{
		return;
	}
	// End:0x3A
	if(__NFUN_119__(MyAttacker, none))
	{
		p2p = P2Player(MyAttacker.Controller);
	}
	// End:0x168
	if(__NFUN_119__(p2p, none))
	{
		// End:0x56
		if(bStartAllowingHints)
		{
			bAllowHints = true;
		}
		// End:0x63
		if(__NFUN_129__(bAllowHints))
		{
			return;
		}
		// End:0x157
		if(bTurnHintsOn)
		{
			p2p.bShowWeaponHints = true;
			// End:0xF9
			if(__NFUN_119__(p2p.LastWeaponSeen, none))
			{
				// End:0xCB
				if(__NFUN_152__(int(p2p.LastWeaponSeen.default.ViolenceRank), 0))
				{
					bRecheck = true;
					p2p.LastWeaponSeen = none;					
				}
				else
				{
					// End:0xF6
					if(__NFUN_114__(MyAttacker.FindInventoryType(p2p.LastWeaponSeen), none))
					{
						bRecheck = true;
					}
				}				
			}
			else
			{
				bRecheck = true;
			}
			// End:0x154
			if(bRecheck)
			{
				// End:0x148
				if(__NFUN_129__(MyAttacker.ViolentWeaponNotEquipped()))
				{
					SetLastWeaponSeen(MyAttacker, Class<P2Weapon>(MyAttacker.Weapon.Class));					
				}
				else
				{
					SetLastWeaponSeen(MyAttacker, none);
				}
			}			
		}
		else
		{
			p2p.bShowWeaponHints = false;
		}
	}
	return;
}
