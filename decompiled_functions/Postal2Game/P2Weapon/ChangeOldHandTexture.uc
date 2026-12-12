Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.ChangeOldHandTexture'
function ChangeOldHandTexture()
{
	local @NULL NewHandsTexture;

	p2p = P2Player(Instigator.Controller);
	// End:0x26
	if(__NFUN_114__(p2p, none))
	{
		return;
	}
	i = 0;
	J0x2D:

	// End:0xEB [Loop If]
	if(__NFUN_150__(i, Skins.Length))
	{
		// End:0xE1
		if(__NFUN_114__(default.Skins[i], DefHandsTexture))
		{
			j = 0;
			J0x59:

			// End:0xE1 [Loop If]
			if(__NFUN_150__(j, p2p.ReplaceHandsSkins.Length))
			{
				// End:0xBD
				if(__NFUN_114__(NewHandsTexture, p2p.ReplaceHandsSkins[j].NewSkin))
				{
					Skins[i] = p2p.ReplaceHandsSkins[j].OldSkin;
					// [Explicit Continue]
					goto J0xD7;
				}
				Skins[i] = p2p.DefaultClassicHandsTexture;
				J0xD7:

				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x59;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2D;
	}
	return;
}
