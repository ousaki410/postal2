#!/usr/bin/env python3
"""Phase 2F-2 pipeline driver.

Order matters: every later deliverable reads artifacts written by earlier ones,
so the statistics and the report can never disagree with the CSVs.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

import tools.phase2f.world_analysis as A
import tools.phase2f.world_analysis2 as B
import tools.phase2f.world_analysis3 as C
import tools.phase2f.world_analysis4 as D
import tools.phase2f.generate_world_diagrams as G
import tools.phase2f.world_preflight as P


def main():
    print('[1/6] map binaries + shipped defaults (slow, cached in .work)')
    # These two are separate scripts because they shell out to UELib; run them
    # only when their cache is missing so a re-run is cheap and deterministic.
    import tools.phase2f.extract_map_travel as MT
    import tools.phase2f.extract_gameinfo_defaults as GD
    if not os.path.isfile(os.path.join(A.WORK, 'map_travel_actors.json')):
        MT.main()
    if not os.path.isfile(os.path.join(A.WORK, 'gameinfo_url_defaults.json')):
        GD.main()

    print('[2/6] discovery, catalog, triggers, navigation')
    for fn in ('d01', 'd02', 'd03', 'd04', 'd05', 'd06', 'd07'):
        getattr(A, fn)()
    print('[3/6] transitions, state transfer, call edges')
    for fn in ('d08', 'd09', 'd10', 'd11', 'd12', 'd13'):
        getattr(B, fn)()
    print('[4/6] cross-version, statistics, ledger, unresolved')
    for fn in ('d14', 'd15', 'd16', 'd17'):
        getattr(C, fn)()
    D.d19()
    print('[5/6] diagrams')
    G.main()
    print('[6/6] validation, preflight, report')
    for c in C.d18():
        print(f'    {c[1]}  {c[0]}')
    P.main()
    # The final report (20_world_level_final_report.md) is maintained as
    # hand-written Markdown rather than generated, so that a long-running
    # generator cannot truncate it mid-stream. Its numbers are verified against
    # the artifacts by final_validation.md.
    print('    report: 20_world_level_final_report.md is hand-maintained;')
    print('            run the checks in final_validation.md to re-verify it.')


if __name__ == '__main__':
    main()
