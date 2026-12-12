Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.ChangeHandTexture'
simulated function ChangeHandTexture()
{
	local @NULL NewHandsTexture;

	// End:0x20
	if(DoSwapHands())
	{
		ChangeOldHandTexture(NewHandsTexture, DefHandsTexture, NewFootTexture);
		return;
	}
	i = 0;
	J0x27:

	// End:0x67 [Loop If]
	if(__NFUN_150__(i, Skins.Length))
	{
		// End:0x5D
		if(__NFUN_114__(default.Skins[i], DefHandsTexture))
		{
			Skins[i] = NewHandsTexture;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x27;
	}
	return;
}
