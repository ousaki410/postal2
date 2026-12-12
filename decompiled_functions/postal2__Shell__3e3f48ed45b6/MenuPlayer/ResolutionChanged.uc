Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPlayer.ResolutionChanged'
function ResolutionChanged()
{
	local float W;

	super(UWindowWindow).ResolutionChanged(W, H);
	GlobalScale = 1.0000000;
	// End:0x4A
	if(__NFUN_177__(H, float(1199)))
	{
		CharacterWindow.SetScale(__NFUN_171__(0.0100000, GlobalScale));		
	}
	else
	{
		// End:0x79
		if(__NFUN_177__(H, float(1023)))
		{
			CharacterWindow.SetScale(__NFUN_171__(0.0130000, GlobalScale));			
		}
		else
		{
			// End:0xA8
			if(__NFUN_177__(H, float(959)))
			{
				CharacterWindow.SetScale(__NFUN_171__(0.0140000, GlobalScale));				
			}
			else
			{
				// End:0xD7
				if(__NFUN_177__(H, float(767)))
				{
					CharacterWindow.SetScale(__NFUN_171__(0.0170000, GlobalScale));					
				}
				else
				{
					// End:0x106
					if(__NFUN_177__(H, float(599)))
					{
						CharacterWindow.SetScale(__NFUN_171__(0.0210000, GlobalScale));						
					}
					else
					{
						// End:0x135
						if(__NFUN_177__(H, float(479)))
						{
							CharacterWindow.SetScale(__NFUN_171__(0.0250000, GlobalScale));							
						}
						else
						{
							// End:0x164
							if(__NFUN_177__(H, float(383)))
							{
								CharacterWindow.SetScale(__NFUN_171__(0.0280000, GlobalScale));								
							}
							else
							{
								CharacterWindow.SetScale(__NFUN_171__(0.0310000, GlobalScale));
							}
						}
					}
				}
			}
		}
	}
	return;
}
