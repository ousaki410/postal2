Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.GetCopHints'
function GetCopHints()
{
	local string str1;

	// End:0xA3
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0xA3
		if(__NFUN_130__(__NFUN_119__(p2p, none), p2p.bShowWeaponHints))
		{
			// End:0x8B
			if(bArrestableWeapon)
			{
				// End:0x7B
				if(__NFUN_119__(p2p.LastWeaponSeen, none))
				{
					str1 = DropWeaponHint1;
					str2 = DropWeaponHint2;
					return true;					
				}
				else
				{
					str1 = StandStillHint;
					return true;
				}				
			}
			else
			{
				str1 = DropWeaponHint1;
				str2 = DropWeaponHint2;
				return true;
			}
		}
	}
	return;
}
