Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.QueryCurrentMutators'
function QueryCurrentMutators()
{
	local @NULL Request;

	// End:0x15B
	if(__NFUN_123__(Request.GetVariable("AddMutator", ""), ""))
	{
		Count = Request.GetVariableCount("ExcludeMutatorsSelect");
		i = 0;
		J0x57:

		// End:0x158 [Loop If]
		if(__NFUN_150__(i, Count))
		{
			// End:0x14E
			if(__NFUN_119__(ExcludeMutators, none))
			{
				TempItem = ExcludeMutators.DeleteElement(ExcludeMutators, Request.GetVariableNumber("ExcludeMutatorsSelect", i));
				// End:0x102
				if(__NFUN_119__(TempItem, none))
				{
					TempItem.bJustMoved = true;
					// End:0xEB
					if(__NFUN_114__(IncludeMutators, none))
					{
						IncludeMutators = TempItem;						
					}
					else
					{
						IncludeMutators.AddElement(TempItem);
					}
					// [Explicit Continue]
					goto J0x14E;
				}
				__NFUN_231__(__NFUN_112__("Exclude mutator not found: ", Request.GetVariableNumber("ExcludeMutatorsSelect", i)));
			}
			J0x14E:

			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x57;
		}		
	}
	else
	{
		// End:0x2BB
		if(__NFUN_123__(Request.GetVariable("DelMutator", ""), ""))
		{
			Count = Request.GetVariableCount("IncludeMutatorsSelect");
			i = 0;
			J0x1B2:

			// End:0x2B8 [Loop If]
			if(__NFUN_150__(i, Count))
			{
				// End:0x2AE
				if(__NFUN_119__(IncludeMutators, none))
				{
					TempItem = IncludeMutators.DeleteElement(IncludeMutators, Request.GetVariableNumber("IncludeMutatorsSelect", i));
					// End:0x262
					if(__NFUN_119__(TempItem, none))
					{
						TempItem.bJustMoved = true;
						// End:0x246
						if(__NFUN_114__(ExcludeMutators, none))
						{
							ExcludeMutators = TempItem;							
						}
						else
						{
							ExcludeMutators.AddSortedElement(ExcludeMutators, TempItem);
						}
						// [Explicit Continue]
						goto J0x2AE;
					}
					__NFUN_231__(__NFUN_112__("Include mutator not found: ", Request.GetVariableNumber("IncludeMutatorsSelect", i)));
				}
				J0x2AE:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x1B2;
			}			
		}
		else
		{
			// End:0x357
			if(__NFUN_123__(Request.GetVariable("AddAllMutators", ""), ""))
			{
				J0x2E3:

				// End:0x354 [Loop If]
				if(__NFUN_119__(ExcludeMutators, none))
				{
					TempItem = ExcludeMutators.DeleteElement(ExcludeMutators);
					// End:0x351
					if(__NFUN_119__(TempItem, none))
					{
						TempItem.bJustMoved = true;
						// End:0x33D
						if(__NFUN_114__(IncludeMutators, none))
						{
							IncludeMutators = TempItem;							
						}
						else
						{
							IncludeMutators.AddElement(TempItem);
						}
					}
					// [Loop Continue]
					goto J0x2E3;
				}				
			}
			else
			{
				// End:0x3F5
				if(__NFUN_123__(Request.GetVariable("DelAllMutators", ""), ""))
				{
					J0x37F:

					// End:0x3F5 [Loop If]
					if(__NFUN_119__(IncludeMutators, none))
					{
						TempItem = IncludeMutators.DeleteElement(IncludeMutators);
						// End:0x3F2
						if(__NFUN_119__(TempItem, none))
						{
							TempItem.bJustMoved = true;
							// End:0x3D9
							if(__NFUN_114__(ExcludeMutators, none))
							{
								ExcludeMutators = TempItem;								
							}
							else
							{
								ExcludeMutators.AddSortedElement(ExcludeMutators, TempItem);
							}
						}
						// [Loop Continue]
						goto J0x37F;
					}
				}
			}
		}
	}
	Response.Subst("ExcludeMutatorsOptions", GenerateMutatorListSelect(ExcludeMutators));
	Response.Subst("IncludeMutatorsOptions", GenerateMutatorListSelect(IncludeMutators));
	Response.Subst("PostAction", CurrentMutatorsPage);
	Response.IncludeUHTM(__NFUN_112__(CurrentMutatorsPage, htm));
	return;
}
