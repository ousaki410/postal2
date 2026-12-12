Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.GetReticleSettings'
simulated function GetReticleSettings()
{
	local @NULL p2p;

	// End:0xA9
	if(__NFUN_119__(Owner, none))
	{
		p2p = P2Player(Pawn(Owner).Controller);
		// End:0xA9
		if(__NFUN_119__(p2p, none))
		{
			// End:0x60
			if(__NFUN_154__(p2p.ReticleGroup, 0))
			{
				ReticleDefaultColor = p2p.GetReticleColor();				
			}
			else
			{
				ReticleDefaultColor = p2p.GetReticleColor2();
			}
			ReticleColor = ReticleDefaultColor;
			ReticleTexture = p2p.GetReticleTexture();
			ReticleSize = p2p.ReticleSize;
		}
	}
	return;
}
