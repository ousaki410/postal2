Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.TalkingWithSomeoneMaster.TalkSome'
function TalkSome()
{
	local @NULL Line;

	// End:0x16
	if(__NFUN_114__(Speaker, none))
	{
		Speaker = MyPawn;
	}
	SayTime = Speaker.Say(Line, bImportantDialog);
	// End:0x61
	if(__NFUN_178__(SayTime, 1.0000000))
	{
		userate = __NFUN_174__(1.0000000, __NFUN_175__(1.0000000, SayTime));		
	}
	else
	{
		// End:0x92
		if(__NFUN_176__(SayTime, 10.0000000))
		{
			userate = __NFUN_175__(1.0000000, __NFUN_172__(SayTime, __NFUN_171__(float(2), 10.0000000)));			
		}
		else
		{
			userate = 0.5000000;
		}
	}
	// End:0xC2
	if(bIsGreeting)
	{
		P2MoCapPawn(Speaker).PlayHelloGesture(userate);		
	}
	else
	{
		// End:0xE2
		if(bIsTaking)
		{
			P2MoCapPawn(Speaker).PlayTakeGesture();			
		}
		else
		{
			// End:0x102
			if(bIsGiving)
			{
				P2MoCapPawn(Speaker).PlayGiveGesture();				
			}
			else
			{
				P2MoCapPawn(Speaker).PlayTalkingGesture(userate);
			}
		}
	}
	__NFUN_184__(SayTime, __NFUN_195__());
	return;
}
