Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Dialog.GetValidNumber'
function GetValidNumber()
{
	local int Min;

	// End:0x27
	if(__NFUN_132__(__NFUN_154__(Max, 0), __NFUN_151__(Max, 900)))
	{
		Max = 900;
	}
	usenum = __NFUN_146__(Min, __NFUN_167__(__NFUN_146__(__NFUN_147__(Max, Min), 1)));
	// End:0x5A
	if(__NFUN_154__(usenum, 0))
	{
		usenum = 1;		
	}
	else
	{
		// End:0x69
		if(__NFUN_152__(usenum, 5))
		{			
		}
		else
		{
			// End:0x8E
			if(__NFUN_130__(__NFUN_151__(usenum, 5), __NFUN_152__(usenum, 20)))
			{
				usenum = 10;				
			}
			else
			{
				// End:0xA5
				if(__NFUN_150__(usenum, 40))
				{
					usenum = 20;					
				}
				else
				{
					// End:0xBC
					if(__NFUN_150__(usenum, 60))
					{
						usenum = 40;						
					}
					else
					{
						// End:0xD3
						if(__NFUN_150__(usenum, 80))
						{
							usenum = 60;							
						}
						else
						{
							// End:0xEA
							if(__NFUN_150__(usenum, 100))
							{
								usenum = 80;								
							}
							else
							{
								// End:0x101
								if(__NFUN_150__(usenum, 200))
								{
									usenum = 100;									
								}
								else
								{
									// End:0x11B
									if(__NFUN_150__(usenum, 300))
									{
										usenum = 200;										
									}
									else
									{
										// End:0x138
										if(__NFUN_150__(usenum, 400))
										{
											usenum = 300;											
										}
										else
										{
											// End:0x155
											if(__NFUN_150__(usenum, 500))
											{
												usenum = 400;												
											}
											else
											{
												usenum = 500;
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	return usenum;
	return;
}
