Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.SwapHandsSkin'
function SwapHandsSkin()
{
	local @NULL DefDudeHands;

	DefDudeHands = Class'Postal2Game.P2Player'.default.DefaultHandsTexture;
	DefOldDudeHands = Class'Postal2Game.P2Player'.default.DefaultClassicHandsTexture;
	// End:0x64
	if(__NFUN_119__(P2Player(Instigator.Controller), none))
	{
		CurrentDudeHands = P2Player(Instigator.Controller).GetCurrentClothesHandsTexture();
	}
	i = 0;
	J0x6B:

	// End:0x104 [Loop If]
	if(__NFUN_150__(i, Skins.Length))
	{
		// End:0xFA
		if(__NFUN_114__(default.Skins[i], DefDudeHands))
		{
			// End:0xCC
			if(__NFUN_119__(CurrentDudeHands, none))
			{
				// End:0xB8
				if(bOldHands)
				{
					ChangeOldHandTexture(CurrentDudeHands, DefDudeHands, none);					
				}
				else
				{
					ChangeHandTexture(CurrentDudeHands, DefDudeHands, none);
				}
				// [Explicit Continue]
				goto J0xFA;
			}
			// End:0xE9
			if(bOldHands)
			{
				Skins[i] = DefOldDudeHands;
				// [Explicit Continue]
				goto J0xFA;
			}
			Skins[i] = DefDudeHands;
		}
		J0xFA:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x6B;
	}
	return;
}
