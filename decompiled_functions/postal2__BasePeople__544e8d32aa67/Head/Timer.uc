Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.Timer'
function Timer()
{
	local float lookamount;

	// End:0x4D
	if(bKillTalk)
	{
		AnimBlendParams(2, 0.0000000, 0.1000000);
		bKillTalk = false;
		// End:0x4D
		if(bReplicateAnimations)
		{
			// End:0x46
			if(__NFUN_155__(int(MyMood), int(0)))
			{
				SimAnimChannel = 1;				
			}
			else
			{
				SimAnimChannel = 0;
			}
		}
	}
	// End:0xB0
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(MyMood), int(4)), __NFUN_154__(int(MyMood), int(2))), __NFUN_154__(int(MyMood), int(1))), __NFUN_154__(int(MyMood), int(7))), __NFUN_154__(int(MyMood), int(3))))
	{
		bDoBlink = false;		
	}
	else
	{
		bDoBlink = true;
		randcheck = __NFUN_167__(10);
		// End:0xEB
		if(__NFUN_150__(randcheck, 2))
		{
			EyeState = byte(randcheck);
			AnimBlendParams(3, 0.0000000);			
		}
		else
		{
			lookamount = __NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.6000000), 0.2000000);
			looktime = __NFUN_172__(__NFUN_195__(), float(2));
			// End:0x142
			if(__NFUN_150__(randcheck, 4))
			{
				EyeState = byte(randcheck);
				PlayLookLeft(__NFUN_175__(1.0000000, looktime), lookamount);				
			}
			else
			{
				// End:0x175
				if(__NFUN_150__(randcheck, 6))
				{
					EyeState = byte(randcheck);
					PlayLookRight(__NFUN_175__(1.0000000, looktime), lookamount);					
				}
				else
				{
					// End:0x1A8
					if(__NFUN_150__(randcheck, 8))
					{
						EyeState = byte(randcheck);
						PlayLookDown(__NFUN_175__(1.0000000, looktime), lookamount);						
					}
					else
					{
						// End:0x1D8
						if(__NFUN_150__(randcheck, 9))
						{
							EyeState = byte(randcheck);
							PlayLookUp(__NFUN_175__(1.0000000, looktime), lookamount);
						}
					}
				}
			}
		}
	}
	// End:0x20A
	if(bDoBlink)
	{
		EyeState = 10;
		AnimBlendParams(4, 1.0000000);
		__NFUN_259__('bLink', 1.0000000, 0.0000000, 4);
	}
	__NFUN_280__(1.5000000, false);
	return;
}
