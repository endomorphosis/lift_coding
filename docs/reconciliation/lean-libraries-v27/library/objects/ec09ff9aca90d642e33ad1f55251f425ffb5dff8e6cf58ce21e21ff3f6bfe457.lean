import IPFSLogic.USCode.Workflow

set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 400000
namespace IPFSLogic.USCode.Samples
open Fiscal Reading

def p6898 : Passage := ⟨6898,
  ⟨true, false, some (IPFSLogic.USCode.Fiscal.Recipient.director), IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.subsection)), 2000000, false, 2023, IPFSLogic.USCode.Fiscal.Link.through, 2027⟩⟩
theorem literal_6898 : render p6898.clause = bytes "There are authorized to be appropriated to the Director $2,000,000 in each of fiscal years 2023 through 2027 to carry out this subsection." := rfl
theorem label_6898_2023 : Fits p6898 ⟨6898, 2023, 2000000⟩ := by decide
theorem label_6898_2024 : Fits p6898 ⟨6898, 2024, 2000000⟩ := by decide
theorem label_6898_2025 : Fits p6898 ⟨6898, 2025, 2000000⟩ := by decide
theorem label_6898_2026 : Fits p6898 ⟨6898, 2026, 2000000⟩ := by decide
theorem label_6898_2027 : Fits p6898 ⟨6898, 2027, 2000000⟩ := by decide
theorem frame_6898 : frameQuery (frame p6898) ⟨6898, 2023, 2000000⟩ := (frame_iff _ _).mpr label_6898_2023
theorem rule_6898 : Datalog.Derives (facts p6898 ⟨6898, 2023, 2000000⟩) logic .reading := (frame_datalog _ _).mp frame_6898
theorem earlier_6898 : ¬Fits p6898 ⟨6898, 2022, 2000000⟩ := by decide
theorem later_6898 : ¬Fits p6898 ⟨6898, 2028, 2000000⟩ := by decide
theorem changed_6898 : ¬Fits p6898 ⟨6898, 2023, 2000001⟩ := by decide

def p38550 : Passage := ⟨38550,
  ⟨true, false, some (IPFSLogic.USCode.Fiscal.Recipient.transportation), IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 50000000, true, 2009, IPFSLogic.USCode.Fiscal.Link.through, 2013⟩⟩
theorem literal_38550 : render p38550.clause = bytes "There are authorized to be appropriated to the Secretary of Transportation $50,000,000 for each of fiscal years 2009 through 2013 to carry out this section." := rfl
theorem label_38550_2009 : Fits p38550 ⟨38550, 2009, 50000000⟩ := by decide
theorem label_38550_2010 : Fits p38550 ⟨38550, 2010, 50000000⟩ := by decide
theorem label_38550_2011 : Fits p38550 ⟨38550, 2011, 50000000⟩ := by decide
theorem label_38550_2012 : Fits p38550 ⟨38550, 2012, 50000000⟩ := by decide
theorem label_38550_2013 : Fits p38550 ⟨38550, 2013, 50000000⟩ := by decide
theorem frame_38550 : frameQuery (frame p38550) ⟨38550, 2009, 50000000⟩ := (frame_iff _ _).mpr label_38550_2009
theorem rule_38550 : Datalog.Derives (facts p38550 ⟨38550, 2009, 50000000⟩) logic .reading := (frame_datalog _ _).mp frame_38550
theorem earlier_38550 : ¬Fits p38550 ⟨38550, 2008, 50000000⟩ := by decide
theorem later_38550 : ¬Fits p38550 ⟨38550, 2014, 50000000⟩ := by decide
theorem changed_38550 : ¬Fits p38550 ⟨38550, 2009, 50000001⟩ := by decide

def p40365 : Passage := ⟨40365,
  ⟨false, false, some (IPFSLogic.USCode.Fiscal.Recipient.trustFund), IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry true (IPFSLogic.USCode.Fiscal.Part.chapter)), 2000000, true, 2020, IPFSLogic.USCode.Fiscal.Link.through, 2029⟩⟩
theorem literal_40365 : render p40365.clause = bytes "There is authorized to be appropriated to the Trust Fund $2,000,000 for each of fiscal years 2020 through 2029 to carry out the provisions of this chapter." := rfl
theorem label_40365_2020 : Fits p40365 ⟨40365, 2020, 2000000⟩ := by decide
theorem label_40365_2021 : Fits p40365 ⟨40365, 2021, 2000000⟩ := by decide
theorem label_40365_2022 : Fits p40365 ⟨40365, 2022, 2000000⟩ := by decide
theorem label_40365_2023 : Fits p40365 ⟨40365, 2023, 2000000⟩ := by decide
theorem label_40365_2024 : Fits p40365 ⟨40365, 2024, 2000000⟩ := by decide
theorem label_40365_2025 : Fits p40365 ⟨40365, 2025, 2000000⟩ := by decide
theorem label_40365_2026 : Fits p40365 ⟨40365, 2026, 2000000⟩ := by decide
theorem label_40365_2027 : Fits p40365 ⟨40365, 2027, 2000000⟩ := by decide
theorem label_40365_2028 : Fits p40365 ⟨40365, 2028, 2000000⟩ := by decide
theorem label_40365_2029 : Fits p40365 ⟨40365, 2029, 2000000⟩ := by decide
theorem frame_40365 : frameQuery (frame p40365) ⟨40365, 2020, 2000000⟩ := (frame_iff _ _).mpr label_40365_2020
theorem rule_40365 : Datalog.Derives (facts p40365 ⟨40365, 2020, 2000000⟩) logic .reading := (frame_datalog _ _).mp frame_40365
theorem earlier_40365 : ¬Fits p40365 ⟨40365, 2019, 2000000⟩ := by decide
theorem later_40365 : ¬Fits p40365 ⟨40365, 2030, 2000000⟩ := by decide
theorem changed_40365 : ¬Fits p40365 ⟨40365, 2020, 2000001⟩ := by decide

def p50176 : Passage := ⟨50176,
  ⟨true, false, none, IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 2000000, true, 2017, IPFSLogic.USCode.Fiscal.Link.through, 2021⟩⟩
theorem literal_50176 : render p50176.clause = bytes "There are authorized to be appropriated $2,000,000 for each of fiscal years 2017 through 2021 to carry out this section." := rfl
theorem label_50176_2017 : Fits p50176 ⟨50176, 2017, 2000000⟩ := by decide
theorem label_50176_2018 : Fits p50176 ⟨50176, 2018, 2000000⟩ := by decide
theorem label_50176_2019 : Fits p50176 ⟨50176, 2019, 2000000⟩ := by decide
theorem label_50176_2020 : Fits p50176 ⟨50176, 2020, 2000000⟩ := by decide
theorem label_50176_2021 : Fits p50176 ⟨50176, 2021, 2000000⟩ := by decide
theorem frame_50176 : frameQuery (frame p50176) ⟨50176, 2017, 2000000⟩ := (frame_iff _ _).mpr label_50176_2017
theorem rule_50176 : Datalog.Derives (facts p50176 ⟨50176, 2017, 2000000⟩) logic .reading := (frame_datalog _ _).mp frame_50176
theorem earlier_50176 : ¬Fits p50176 ⟨50176, 2016, 2000000⟩ := by decide
theorem later_50176 : ¬Fits p50176 ⟨50176, 2022, 2000000⟩ := by decide
theorem changed_50176 : ¬Fits p50176 ⟨50176, 2017, 2000001⟩ := by decide

def p91013 : Passage := ⟨91013,
  ⟨false, false, some (IPFSLogic.USCode.Fiscal.Recipient.secretary), IPFSLogic.USCode.Fiscal.Placement.before (IPFSLogic.USCode.Fiscal.Purpose.grants), 1000000, true, 2020, IPFSLogic.USCode.Fiscal.Link.through, 2028⟩⟩
theorem literal_91013 : render p91013.clause = bytes "There is authorized to be appropriated to the Secretary to provide grants under this section $1,000,000 for each of fiscal years 2020 through 2028." := rfl
theorem label_91013_2020 : Fits p91013 ⟨91013, 2020, 1000000⟩ := by decide
theorem label_91013_2021 : Fits p91013 ⟨91013, 2021, 1000000⟩ := by decide
theorem label_91013_2022 : Fits p91013 ⟨91013, 2022, 1000000⟩ := by decide
theorem label_91013_2023 : Fits p91013 ⟨91013, 2023, 1000000⟩ := by decide
theorem label_91013_2024 : Fits p91013 ⟨91013, 2024, 1000000⟩ := by decide
theorem label_91013_2025 : Fits p91013 ⟨91013, 2025, 1000000⟩ := by decide
theorem label_91013_2026 : Fits p91013 ⟨91013, 2026, 1000000⟩ := by decide
theorem label_91013_2027 : Fits p91013 ⟨91013, 2027, 1000000⟩ := by decide
theorem label_91013_2028 : Fits p91013 ⟨91013, 2028, 1000000⟩ := by decide
theorem frame_91013 : frameQuery (frame p91013) ⟨91013, 2020, 1000000⟩ := (frame_iff _ _).mpr label_91013_2020
theorem rule_91013 : Datalog.Derives (facts p91013 ⟨91013, 2020, 1000000⟩) logic .reading := (frame_datalog _ _).mp frame_91013
theorem earlier_91013 : ¬Fits p91013 ⟨91013, 2019, 1000000⟩ := by decide
theorem later_91013 : ¬Fits p91013 ⟨91013, 2029, 1000000⟩ := by decide
theorem changed_91013 : ¬Fits p91013 ⟨91013, 2020, 1000001⟩ := by decide

def p92653 : Passage := ⟨92653,
  ⟨false, false, some (IPFSLogic.USCode.Fiscal.Recipient.secretary), IPFSLogic.USCode.Fiscal.Placement.before (IPFSLogic.USCode.Fiscal.Purpose.grants), 1000000, true, 2020, IPFSLogic.USCode.Fiscal.Link.through, 2028⟩⟩
theorem literal_92653 : render p92653.clause = bytes "There is authorized to be appropriated to the Secretary to provide grants under this section $1,000,000 for each of fiscal years 2020 through 2028." := rfl
theorem label_92653_2020 : Fits p92653 ⟨92653, 2020, 1000000⟩ := by decide
theorem label_92653_2021 : Fits p92653 ⟨92653, 2021, 1000000⟩ := by decide
theorem label_92653_2022 : Fits p92653 ⟨92653, 2022, 1000000⟩ := by decide
theorem label_92653_2023 : Fits p92653 ⟨92653, 2023, 1000000⟩ := by decide
theorem label_92653_2024 : Fits p92653 ⟨92653, 2024, 1000000⟩ := by decide
theorem label_92653_2025 : Fits p92653 ⟨92653, 2025, 1000000⟩ := by decide
theorem label_92653_2026 : Fits p92653 ⟨92653, 2026, 1000000⟩ := by decide
theorem label_92653_2027 : Fits p92653 ⟨92653, 2027, 1000000⟩ := by decide
theorem label_92653_2028 : Fits p92653 ⟨92653, 2028, 1000000⟩ := by decide
theorem frame_92653 : frameQuery (frame p92653) ⟨92653, 2020, 1000000⟩ := (frame_iff _ _).mpr label_92653_2020
theorem rule_92653 : Datalog.Derives (facts p92653 ⟨92653, 2020, 1000000⟩) logic .reading := (frame_datalog _ _).mp frame_92653
theorem earlier_92653 : ¬Fits p92653 ⟨92653, 2019, 1000000⟩ := by decide
theorem later_92653 : ¬Fits p92653 ⟨92653, 2029, 1000000⟩ := by decide
theorem changed_92653 : ¬Fits p92653 ⟨92653, 2020, 1000001⟩ := by decide

def p101945 : Passage := ⟨101945,
  ⟨true, false, some (IPFSLogic.USCode.Fiscal.Recipient.administrator), IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 15000000, true, 2011, IPFSLogic.USCode.Fiscal.Link.through, 2013⟩⟩
theorem literal_101945 : render p101945.clause = bytes "There are authorized to be appropriated to the Administrator $15,000,000 for each of fiscal years 2011 through 2013 to carry out this section." := rfl
theorem label_101945_2011 : Fits p101945 ⟨101945, 2011, 15000000⟩ := by decide
theorem label_101945_2012 : Fits p101945 ⟨101945, 2012, 15000000⟩ := by decide
theorem label_101945_2013 : Fits p101945 ⟨101945, 2013, 15000000⟩ := by decide
theorem frame_101945 : frameQuery (frame p101945) ⟨101945, 2011, 15000000⟩ := (frame_iff _ _).mpr label_101945_2011
theorem rule_101945 : Datalog.Derives (facts p101945 ⟨101945, 2011, 15000000⟩) logic .reading := (frame_datalog _ _).mp frame_101945
theorem earlier_101945 : ¬Fits p101945 ⟨101945, 2010, 15000000⟩ := by decide
theorem later_101945 : ¬Fits p101945 ⟨101945, 2014, 15000000⟩ := by decide
theorem changed_101945 : ¬Fits p101945 ⟨101945, 2011, 15000001⟩ := by decide

def p110808 : Passage := ⟨110808,
  ⟨false, false, some (IPFSLogic.USCode.Fiscal.Recipient.coastGuard), IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.subsection)), 2000000, true, 2006, IPFSLogic.USCode.Fiscal.Link.through, 2010⟩⟩
theorem literal_110808 : render p110808.clause = bytes "There is authorized to be appropriated to the Commandant of the Coast Guard $2,000,000 for each of fiscal years 2006 through 2010 to carry out this subsection." := rfl
theorem label_110808_2006 : Fits p110808 ⟨110808, 2006, 2000000⟩ := by decide
theorem label_110808_2007 : Fits p110808 ⟨110808, 2007, 2000000⟩ := by decide
theorem label_110808_2008 : Fits p110808 ⟨110808, 2008, 2000000⟩ := by decide
theorem label_110808_2009 : Fits p110808 ⟨110808, 2009, 2000000⟩ := by decide
theorem label_110808_2010 : Fits p110808 ⟨110808, 2010, 2000000⟩ := by decide
theorem frame_110808 : frameQuery (frame p110808) ⟨110808, 2006, 2000000⟩ := (frame_iff _ _).mpr label_110808_2006
theorem rule_110808 : Datalog.Derives (facts p110808 ⟨110808, 2006, 2000000⟩) logic .reading := (frame_datalog _ _).mp frame_110808
theorem earlier_110808 : ¬Fits p110808 ⟨110808, 2005, 2000000⟩ := by decide
theorem later_110808 : ¬Fits p110808 ⟨110808, 2011, 2000000⟩ := by decide
theorem changed_110808 : ¬Fits p110808 ⟨110808, 2006, 2000001⟩ := by decide

def p134408 : Passage := ⟨134408,
  ⟨false, false, none, IPFSLogic.USCode.Fiscal.Placement.before   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 10000000, true, 2019, IPFSLogic.USCode.Fiscal.Link.pair, 2020⟩⟩
theorem literal_134408 : render p134408.clause = bytes "There is authorized to be appropriated to carry out this section $10,000,000 for each of fiscal years 2019 and 2020." := rfl
theorem label_134408_2019 : Fits p134408 ⟨134408, 2019, 10000000⟩ := by decide
theorem label_134408_2020 : Fits p134408 ⟨134408, 2020, 10000000⟩ := by decide
theorem frame_134408 : frameQuery (frame p134408) ⟨134408, 2019, 10000000⟩ := (frame_iff _ _).mpr label_134408_2019
theorem rule_134408 : Datalog.Derives (facts p134408 ⟨134408, 2019, 10000000⟩) logic .reading := (frame_datalog _ _).mp frame_134408
theorem earlier_134408 : ¬Fits p134408 ⟨134408, 2018, 10000000⟩ := by decide
theorem later_134408 : ¬Fits p134408 ⟨134408, 2021, 10000000⟩ := by decide
theorem changed_134408 : ¬Fits p134408 ⟨134408, 2019, 10000001⟩ := by decide

def p199842 : Passage := ⟨199842,
  ⟨true, false, none, IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 15000000, true, 2004, IPFSLogic.USCode.Fiscal.Link.through, 2010⟩⟩
theorem literal_199842 : render p199842.clause = bytes "There are authorized to be appropriated $15,000,000 for each of fiscal years 2004 through 2010 to carry out this section." := rfl
theorem label_199842_2004 : Fits p199842 ⟨199842, 2004, 15000000⟩ := by decide
theorem label_199842_2005 : Fits p199842 ⟨199842, 2005, 15000000⟩ := by decide
theorem label_199842_2006 : Fits p199842 ⟨199842, 2006, 15000000⟩ := by decide
theorem label_199842_2007 : Fits p199842 ⟨199842, 2007, 15000000⟩ := by decide
theorem label_199842_2008 : Fits p199842 ⟨199842, 2008, 15000000⟩ := by decide
theorem label_199842_2009 : Fits p199842 ⟨199842, 2009, 15000000⟩ := by decide
theorem label_199842_2010 : Fits p199842 ⟨199842, 2010, 15000000⟩ := by decide
theorem frame_199842 : frameQuery (frame p199842) ⟨199842, 2004, 15000000⟩ := (frame_iff _ _).mpr label_199842_2004
theorem rule_199842 : Datalog.Derives (facts p199842 ⟨199842, 2004, 15000000⟩) logic .reading := (frame_datalog _ _).mp frame_199842
theorem earlier_199842 : ¬Fits p199842 ⟨199842, 2003, 15000000⟩ := by decide
theorem later_199842 : ¬Fits p199842 ⟨199842, 2011, 15000000⟩ := by decide
theorem changed_199842 : ¬Fits p199842 ⟨199842, 2004, 15000001⟩ := by decide

def p232854 : Passage := ⟨232854,
  ⟨true, false, none, IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 30000000, true, 2023, IPFSLogic.USCode.Fiscal.Link.through, 2027⟩⟩
theorem literal_232854 : render p232854.clause = bytes "There are authorized to be appropriated $30,000,000 for each of fiscal years 2023 through 2027 to carry out this section." := rfl
theorem label_232854_2023 : Fits p232854 ⟨232854, 2023, 30000000⟩ := by decide
theorem label_232854_2024 : Fits p232854 ⟨232854, 2024, 30000000⟩ := by decide
theorem label_232854_2025 : Fits p232854 ⟨232854, 2025, 30000000⟩ := by decide
theorem label_232854_2026 : Fits p232854 ⟨232854, 2026, 30000000⟩ := by decide
theorem label_232854_2027 : Fits p232854 ⟨232854, 2027, 30000000⟩ := by decide
theorem frame_232854 : frameQuery (frame p232854) ⟨232854, 2023, 30000000⟩ := (frame_iff _ _).mpr label_232854_2023
theorem rule_232854 : Datalog.Derives (facts p232854 ⟨232854, 2023, 30000000⟩) logic .reading := (frame_datalog _ _).mp frame_232854
theorem earlier_232854 : ¬Fits p232854 ⟨232854, 2022, 30000000⟩ := by decide
theorem later_232854 : ¬Fits p232854 ⟨232854, 2028, 30000000⟩ := by decide
theorem changed_232854 : ¬Fits p232854 ⟨232854, 2023, 30000001⟩ := by decide

def p263343 : Passage := ⟨263343,
  ⟨true, false, none, IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 5000000, true, 2004, IPFSLogic.USCode.Fiscal.Link.through, 2010⟩⟩
theorem literal_263343 : render p263343.clause = bytes "There are authorized to be appropriated $5,000,000 for each of fiscal years 2004 through 2010 to carry out this section." := rfl
theorem label_263343_2004 : Fits p263343 ⟨263343, 2004, 5000000⟩ := by decide
theorem label_263343_2005 : Fits p263343 ⟨263343, 2005, 5000000⟩ := by decide
theorem label_263343_2006 : Fits p263343 ⟨263343, 2006, 5000000⟩ := by decide
theorem label_263343_2007 : Fits p263343 ⟨263343, 2007, 5000000⟩ := by decide
theorem label_263343_2008 : Fits p263343 ⟨263343, 2008, 5000000⟩ := by decide
theorem label_263343_2009 : Fits p263343 ⟨263343, 2009, 5000000⟩ := by decide
theorem label_263343_2010 : Fits p263343 ⟨263343, 2010, 5000000⟩ := by decide
theorem frame_263343 : frameQuery (frame p263343) ⟨263343, 2004, 5000000⟩ := (frame_iff _ _).mpr label_263343_2004
theorem rule_263343 : Datalog.Derives (facts p263343 ⟨263343, 2004, 5000000⟩) logic .reading := (frame_datalog _ _).mp frame_263343
theorem earlier_263343 : ¬Fits p263343 ⟨263343, 2003, 5000000⟩ := by decide
theorem later_263343 : ¬Fits p263343 ⟨263343, 2011, 5000000⟩ := by decide
theorem changed_263343 : ¬Fits p263343 ⟨263343, 2004, 5000001⟩ := by decide

def p266129 : Passage := ⟨266129,
  ⟨false, false, some (IPFSLogic.USCode.Fiscal.Recipient.secretary), IPFSLogic.USCode.Fiscal.Placement.before (IPFSLogic.USCode.Fiscal.Purpose.grants), 18000000, true, 2020, IPFSLogic.USCode.Fiscal.Link.through, 2028⟩⟩
theorem literal_266129 : render p266129.clause = bytes "There is authorized to be appropriated to the Secretary to provide grants under this section $18,000,000 for each of fiscal years 2020 through 2028." := rfl
theorem label_266129_2020 : Fits p266129 ⟨266129, 2020, 18000000⟩ := by decide
theorem label_266129_2021 : Fits p266129 ⟨266129, 2021, 18000000⟩ := by decide
theorem label_266129_2022 : Fits p266129 ⟨266129, 2022, 18000000⟩ := by decide
theorem label_266129_2023 : Fits p266129 ⟨266129, 2023, 18000000⟩ := by decide
theorem label_266129_2024 : Fits p266129 ⟨266129, 2024, 18000000⟩ := by decide
theorem label_266129_2025 : Fits p266129 ⟨266129, 2025, 18000000⟩ := by decide
theorem label_266129_2026 : Fits p266129 ⟨266129, 2026, 18000000⟩ := by decide
theorem label_266129_2027 : Fits p266129 ⟨266129, 2027, 18000000⟩ := by decide
theorem label_266129_2028 : Fits p266129 ⟨266129, 2028, 18000000⟩ := by decide
theorem frame_266129 : frameQuery (frame p266129) ⟨266129, 2020, 18000000⟩ := (frame_iff _ _).mpr label_266129_2020
theorem rule_266129 : Datalog.Derives (facts p266129 ⟨266129, 2020, 18000000⟩) logic .reading := (frame_datalog _ _).mp frame_266129
theorem earlier_266129 : ¬Fits p266129 ⟨266129, 2019, 18000000⟩ := by decide
theorem later_266129 : ¬Fits p266129 ⟨266129, 2029, 18000000⟩ := by decide
theorem changed_266129 : ¬Fits p266129 ⟨266129, 2020, 18000001⟩ := by decide

def p289833 : Passage := ⟨289833,
  ⟨true, false, none, IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 5000000, true, 2017, IPFSLogic.USCode.Fiscal.Link.through, 2021⟩⟩
theorem literal_289833 : render p289833.clause = bytes "There are authorized to be appropriated $5,000,000 for each of fiscal years 2017 through 2021 to carry out this section." := rfl
theorem label_289833_2017 : Fits p289833 ⟨289833, 2017, 5000000⟩ := by decide
theorem label_289833_2018 : Fits p289833 ⟨289833, 2018, 5000000⟩ := by decide
theorem label_289833_2019 : Fits p289833 ⟨289833, 2019, 5000000⟩ := by decide
theorem label_289833_2020 : Fits p289833 ⟨289833, 2020, 5000000⟩ := by decide
theorem label_289833_2021 : Fits p289833 ⟨289833, 2021, 5000000⟩ := by decide
theorem frame_289833 : frameQuery (frame p289833) ⟨289833, 2017, 5000000⟩ := (frame_iff _ _).mpr label_289833_2017
theorem rule_289833 : Datalog.Derives (facts p289833 ⟨289833, 2017, 5000000⟩) logic .reading := (frame_datalog _ _).mp frame_289833
theorem earlier_289833 : ¬Fits p289833 ⟨289833, 2016, 5000000⟩ := by decide
theorem later_289833 : ¬Fits p289833 ⟨289833, 2022, 5000000⟩ := by decide
theorem changed_289833 : ¬Fits p289833 ⟨289833, 2017, 5000001⟩ := by decide

def p306640 : Passage := ⟨306640,
  ⟨false, false, some (IPFSLogic.USCode.Fiscal.Recipient.state), IPFSLogic.USCode.Fiscal.Placement.before   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 4000000, true, 2023, IPFSLogic.USCode.Fiscal.Link.through, 2027⟩⟩
theorem literal_306640 : render p306640.clause = bytes "There is authorized to be appropriated to the Secretary of State to carry out this section $4,000,000 for each of fiscal years 2023 through 2027." := rfl
theorem label_306640_2023 : Fits p306640 ⟨306640, 2023, 4000000⟩ := by decide
theorem label_306640_2024 : Fits p306640 ⟨306640, 2024, 4000000⟩ := by decide
theorem label_306640_2025 : Fits p306640 ⟨306640, 2025, 4000000⟩ := by decide
theorem label_306640_2026 : Fits p306640 ⟨306640, 2026, 4000000⟩ := by decide
theorem label_306640_2027 : Fits p306640 ⟨306640, 2027, 4000000⟩ := by decide
theorem frame_306640 : frameQuery (frame p306640) ⟨306640, 2023, 4000000⟩ := (frame_iff _ _).mpr label_306640_2023
theorem rule_306640 : Datalog.Derives (facts p306640 ⟨306640, 2023, 4000000⟩) logic .reading := (frame_datalog _ _).mp frame_306640
theorem earlier_306640 : ¬Fits p306640 ⟨306640, 2022, 4000000⟩ := by decide
theorem later_306640 : ¬Fits p306640 ⟨306640, 2028, 4000000⟩ := by decide
theorem changed_306640 : ¬Fits p306640 ⟨306640, 2023, 4000001⟩ := by decide

def p308003 : Passage := ⟨308003,
  ⟨true, false, some (IPFSLogic.USCode.Fiscal.Recipient.attorneyGeneral), IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 5000000, true, 2023, IPFSLogic.USCode.Fiscal.Link.through, 2027⟩⟩
theorem literal_308003 : render p308003.clause = bytes "There are authorized to be appropriated to the Attorney General $5,000,000 for each of fiscal years 2023 through 2027 to carry out this section." := rfl
theorem label_308003_2023 : Fits p308003 ⟨308003, 2023, 5000000⟩ := by decide
theorem label_308003_2024 : Fits p308003 ⟨308003, 2024, 5000000⟩ := by decide
theorem label_308003_2025 : Fits p308003 ⟨308003, 2025, 5000000⟩ := by decide
theorem label_308003_2026 : Fits p308003 ⟨308003, 2026, 5000000⟩ := by decide
theorem label_308003_2027 : Fits p308003 ⟨308003, 2027, 5000000⟩ := by decide
theorem frame_308003 : frameQuery (frame p308003) ⟨308003, 2023, 5000000⟩ := (frame_iff _ _).mpr label_308003_2023
theorem rule_308003 : Datalog.Derives (facts p308003 ⟨308003, 2023, 5000000⟩) logic .reading := (frame_datalog _ _).mp frame_308003
theorem earlier_308003 : ¬Fits p308003 ⟨308003, 2022, 5000000⟩ := by decide
theorem later_308003 : ¬Fits p308003 ⟨308003, 2028, 5000000⟩ := by decide
theorem changed_308003 : ¬Fits p308003 ⟨308003, 2023, 5000001⟩ := by decide

def p310370 : Passage := ⟨310370,
  ⟨false, false, some (IPFSLogic.USCode.Fiscal.Recipient.state), IPFSLogic.USCode.Fiscal.Placement.before   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 1000000, true, 2023, IPFSLogic.USCode.Fiscal.Link.through, 2027⟩⟩
theorem literal_310370 : render p310370.clause = bytes "There is authorized to be appropriated to the Secretary of State to carry out this section $1,000,000 for each of fiscal years 2023 through 2027." := rfl
theorem label_310370_2023 : Fits p310370 ⟨310370, 2023, 1000000⟩ := by decide
theorem label_310370_2024 : Fits p310370 ⟨310370, 2024, 1000000⟩ := by decide
theorem label_310370_2025 : Fits p310370 ⟨310370, 2025, 1000000⟩ := by decide
theorem label_310370_2026 : Fits p310370 ⟨310370, 2026, 1000000⟩ := by decide
theorem label_310370_2027 : Fits p310370 ⟨310370, 2027, 1000000⟩ := by decide
theorem frame_310370 : frameQuery (frame p310370) ⟨310370, 2023, 1000000⟩ := (frame_iff _ _).mpr label_310370_2023
theorem rule_310370 : Datalog.Derives (facts p310370 ⟨310370, 2023, 1000000⟩) logic .reading := (frame_datalog _ _).mp frame_310370
theorem earlier_310370 : ¬Fits p310370 ⟨310370, 2022, 1000000⟩ := by decide
theorem later_310370 : ¬Fits p310370 ⟨310370, 2028, 1000000⟩ := by decide
theorem changed_310370 : ¬Fits p310370 ⟨310370, 2023, 1000001⟩ := by decide

def p424466 : Passage := ⟨424466,
  ⟨false, false, none, IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 1000000, true, 2022, IPFSLogic.USCode.Fiscal.Link.through, 2026⟩⟩
theorem literal_424466 : render p424466.clause = bytes "There is authorized to be appropriated $1,000,000 for each of fiscal years 2022 through 2026 to carry out this section." := rfl
theorem label_424466_2022 : Fits p424466 ⟨424466, 2022, 1000000⟩ := by decide
theorem label_424466_2023 : Fits p424466 ⟨424466, 2023, 1000000⟩ := by decide
theorem label_424466_2024 : Fits p424466 ⟨424466, 2024, 1000000⟩ := by decide
theorem label_424466_2025 : Fits p424466 ⟨424466, 2025, 1000000⟩ := by decide
theorem label_424466_2026 : Fits p424466 ⟨424466, 2026, 1000000⟩ := by decide
theorem frame_424466 : frameQuery (frame p424466) ⟨424466, 2022, 1000000⟩ := (frame_iff _ _).mpr label_424466_2022
theorem rule_424466 : Datalog.Derives (facts p424466 ⟨424466, 2022, 1000000⟩) logic .reading := (frame_datalog _ _).mp frame_424466
theorem earlier_424466 : ¬Fits p424466 ⟨424466, 2021, 1000000⟩ := by decide
theorem later_424466 : ¬Fits p424466 ⟨424466, 2027, 1000000⟩ := by decide
theorem changed_424466 : ¬Fits p424466 ⟨424466, 2022, 1000001⟩ := by decide

def p426978 : Passage := ⟨426978,
  ⟨true, false, none, IPFSLogic.USCode.Fiscal.Placement.after   (IPFSLogic.USCode.Fiscal.Purpose.carry false (IPFSLogic.USCode.Fiscal.Part.section)), 10000000, true, 2017, IPFSLogic.USCode.Fiscal.Link.through, 2021⟩⟩
theorem literal_426978 : render p426978.clause = bytes "There are authorized to be appropriated $10,000,000 for each of fiscal years 2017 through 2021 to carry out this section." := rfl
theorem label_426978_2017 : Fits p426978 ⟨426978, 2017, 10000000⟩ := by decide
theorem label_426978_2018 : Fits p426978 ⟨426978, 2018, 10000000⟩ := by decide
theorem label_426978_2019 : Fits p426978 ⟨426978, 2019, 10000000⟩ := by decide
theorem label_426978_2020 : Fits p426978 ⟨426978, 2020, 10000000⟩ := by decide
theorem label_426978_2021 : Fits p426978 ⟨426978, 2021, 10000000⟩ := by decide
theorem frame_426978 : frameQuery (frame p426978) ⟨426978, 2017, 10000000⟩ := (frame_iff _ _).mpr label_426978_2017
theorem rule_426978 : Datalog.Derives (facts p426978 ⟨426978, 2017, 10000000⟩) logic .reading := (frame_datalog _ _).mp frame_426978
theorem earlier_426978 : ¬Fits p426978 ⟨426978, 2016, 10000000⟩ := by decide
theorem later_426978 : ¬Fits p426978 ⟨426978, 2022, 10000000⟩ := by decide
theorem changed_426978 : ¬Fits p426978 ⟨426978, 2017, 10000001⟩ := by decide

end IPFSLogic.USCode.Samples

#print axioms IPFSLogic.USCode.Samples.literal_6898
#print axioms IPFSLogic.USCode.Samples.label_6898_2023
#print axioms IPFSLogic.USCode.Samples.label_6898_2024
#print axioms IPFSLogic.USCode.Samples.label_6898_2025
#print axioms IPFSLogic.USCode.Samples.label_6898_2026
#print axioms IPFSLogic.USCode.Samples.label_6898_2027
#print axioms IPFSLogic.USCode.Samples.frame_6898
#print axioms IPFSLogic.USCode.Samples.rule_6898
#print axioms IPFSLogic.USCode.Samples.earlier_6898
#print axioms IPFSLogic.USCode.Samples.later_6898
#print axioms IPFSLogic.USCode.Samples.changed_6898
#print axioms IPFSLogic.USCode.Samples.literal_38550
#print axioms IPFSLogic.USCode.Samples.label_38550_2009
#print axioms IPFSLogic.USCode.Samples.label_38550_2010
#print axioms IPFSLogic.USCode.Samples.label_38550_2011
#print axioms IPFSLogic.USCode.Samples.label_38550_2012
#print axioms IPFSLogic.USCode.Samples.label_38550_2013
#print axioms IPFSLogic.USCode.Samples.frame_38550
#print axioms IPFSLogic.USCode.Samples.rule_38550
#print axioms IPFSLogic.USCode.Samples.earlier_38550
#print axioms IPFSLogic.USCode.Samples.later_38550
#print axioms IPFSLogic.USCode.Samples.changed_38550
#print axioms IPFSLogic.USCode.Samples.literal_40365
#print axioms IPFSLogic.USCode.Samples.label_40365_2020
#print axioms IPFSLogic.USCode.Samples.label_40365_2021
#print axioms IPFSLogic.USCode.Samples.label_40365_2022
#print axioms IPFSLogic.USCode.Samples.label_40365_2023
#print axioms IPFSLogic.USCode.Samples.label_40365_2024
#print axioms IPFSLogic.USCode.Samples.label_40365_2025
#print axioms IPFSLogic.USCode.Samples.label_40365_2026
#print axioms IPFSLogic.USCode.Samples.label_40365_2027
#print axioms IPFSLogic.USCode.Samples.label_40365_2028
#print axioms IPFSLogic.USCode.Samples.label_40365_2029
#print axioms IPFSLogic.USCode.Samples.frame_40365
#print axioms IPFSLogic.USCode.Samples.rule_40365
#print axioms IPFSLogic.USCode.Samples.earlier_40365
#print axioms IPFSLogic.USCode.Samples.later_40365
#print axioms IPFSLogic.USCode.Samples.changed_40365
#print axioms IPFSLogic.USCode.Samples.literal_50176
#print axioms IPFSLogic.USCode.Samples.label_50176_2017
#print axioms IPFSLogic.USCode.Samples.label_50176_2018
#print axioms IPFSLogic.USCode.Samples.label_50176_2019
#print axioms IPFSLogic.USCode.Samples.label_50176_2020
#print axioms IPFSLogic.USCode.Samples.label_50176_2021
#print axioms IPFSLogic.USCode.Samples.frame_50176
#print axioms IPFSLogic.USCode.Samples.rule_50176
#print axioms IPFSLogic.USCode.Samples.earlier_50176
#print axioms IPFSLogic.USCode.Samples.later_50176
#print axioms IPFSLogic.USCode.Samples.changed_50176
#print axioms IPFSLogic.USCode.Samples.literal_91013
#print axioms IPFSLogic.USCode.Samples.label_91013_2020
#print axioms IPFSLogic.USCode.Samples.label_91013_2021
#print axioms IPFSLogic.USCode.Samples.label_91013_2022
#print axioms IPFSLogic.USCode.Samples.label_91013_2023
#print axioms IPFSLogic.USCode.Samples.label_91013_2024
#print axioms IPFSLogic.USCode.Samples.label_91013_2025
#print axioms IPFSLogic.USCode.Samples.label_91013_2026
#print axioms IPFSLogic.USCode.Samples.label_91013_2027
#print axioms IPFSLogic.USCode.Samples.label_91013_2028
#print axioms IPFSLogic.USCode.Samples.frame_91013
#print axioms IPFSLogic.USCode.Samples.rule_91013
#print axioms IPFSLogic.USCode.Samples.earlier_91013
#print axioms IPFSLogic.USCode.Samples.later_91013
#print axioms IPFSLogic.USCode.Samples.changed_91013
#print axioms IPFSLogic.USCode.Samples.literal_92653
#print axioms IPFSLogic.USCode.Samples.label_92653_2020
#print axioms IPFSLogic.USCode.Samples.label_92653_2021
#print axioms IPFSLogic.USCode.Samples.label_92653_2022
#print axioms IPFSLogic.USCode.Samples.label_92653_2023
#print axioms IPFSLogic.USCode.Samples.label_92653_2024
#print axioms IPFSLogic.USCode.Samples.label_92653_2025
#print axioms IPFSLogic.USCode.Samples.label_92653_2026
#print axioms IPFSLogic.USCode.Samples.label_92653_2027
#print axioms IPFSLogic.USCode.Samples.label_92653_2028
#print axioms IPFSLogic.USCode.Samples.frame_92653
#print axioms IPFSLogic.USCode.Samples.rule_92653
#print axioms IPFSLogic.USCode.Samples.earlier_92653
#print axioms IPFSLogic.USCode.Samples.later_92653
#print axioms IPFSLogic.USCode.Samples.changed_92653
#print axioms IPFSLogic.USCode.Samples.literal_101945
#print axioms IPFSLogic.USCode.Samples.label_101945_2011
#print axioms IPFSLogic.USCode.Samples.label_101945_2012
#print axioms IPFSLogic.USCode.Samples.label_101945_2013
#print axioms IPFSLogic.USCode.Samples.frame_101945
#print axioms IPFSLogic.USCode.Samples.rule_101945
#print axioms IPFSLogic.USCode.Samples.earlier_101945
#print axioms IPFSLogic.USCode.Samples.later_101945
#print axioms IPFSLogic.USCode.Samples.changed_101945
#print axioms IPFSLogic.USCode.Samples.literal_110808
#print axioms IPFSLogic.USCode.Samples.label_110808_2006
#print axioms IPFSLogic.USCode.Samples.label_110808_2007
#print axioms IPFSLogic.USCode.Samples.label_110808_2008
#print axioms IPFSLogic.USCode.Samples.label_110808_2009
#print axioms IPFSLogic.USCode.Samples.label_110808_2010
#print axioms IPFSLogic.USCode.Samples.frame_110808
#print axioms IPFSLogic.USCode.Samples.rule_110808
#print axioms IPFSLogic.USCode.Samples.earlier_110808
#print axioms IPFSLogic.USCode.Samples.later_110808
#print axioms IPFSLogic.USCode.Samples.changed_110808
#print axioms IPFSLogic.USCode.Samples.literal_134408
#print axioms IPFSLogic.USCode.Samples.label_134408_2019
#print axioms IPFSLogic.USCode.Samples.label_134408_2020
#print axioms IPFSLogic.USCode.Samples.frame_134408
#print axioms IPFSLogic.USCode.Samples.rule_134408
#print axioms IPFSLogic.USCode.Samples.earlier_134408
#print axioms IPFSLogic.USCode.Samples.later_134408
#print axioms IPFSLogic.USCode.Samples.changed_134408
#print axioms IPFSLogic.USCode.Samples.literal_199842
#print axioms IPFSLogic.USCode.Samples.label_199842_2004
#print axioms IPFSLogic.USCode.Samples.label_199842_2005
#print axioms IPFSLogic.USCode.Samples.label_199842_2006
#print axioms IPFSLogic.USCode.Samples.label_199842_2007
#print axioms IPFSLogic.USCode.Samples.label_199842_2008
#print axioms IPFSLogic.USCode.Samples.label_199842_2009
#print axioms IPFSLogic.USCode.Samples.label_199842_2010
#print axioms IPFSLogic.USCode.Samples.frame_199842
#print axioms IPFSLogic.USCode.Samples.rule_199842
#print axioms IPFSLogic.USCode.Samples.earlier_199842
#print axioms IPFSLogic.USCode.Samples.later_199842
#print axioms IPFSLogic.USCode.Samples.changed_199842
#print axioms IPFSLogic.USCode.Samples.literal_232854
#print axioms IPFSLogic.USCode.Samples.label_232854_2023
#print axioms IPFSLogic.USCode.Samples.label_232854_2024
#print axioms IPFSLogic.USCode.Samples.label_232854_2025
#print axioms IPFSLogic.USCode.Samples.label_232854_2026
#print axioms IPFSLogic.USCode.Samples.label_232854_2027
#print axioms IPFSLogic.USCode.Samples.frame_232854
#print axioms IPFSLogic.USCode.Samples.rule_232854
#print axioms IPFSLogic.USCode.Samples.earlier_232854
#print axioms IPFSLogic.USCode.Samples.later_232854
#print axioms IPFSLogic.USCode.Samples.changed_232854
#print axioms IPFSLogic.USCode.Samples.literal_263343
#print axioms IPFSLogic.USCode.Samples.label_263343_2004
#print axioms IPFSLogic.USCode.Samples.label_263343_2005
#print axioms IPFSLogic.USCode.Samples.label_263343_2006
#print axioms IPFSLogic.USCode.Samples.label_263343_2007
#print axioms IPFSLogic.USCode.Samples.label_263343_2008
#print axioms IPFSLogic.USCode.Samples.label_263343_2009
#print axioms IPFSLogic.USCode.Samples.label_263343_2010
#print axioms IPFSLogic.USCode.Samples.frame_263343
#print axioms IPFSLogic.USCode.Samples.rule_263343
#print axioms IPFSLogic.USCode.Samples.earlier_263343
#print axioms IPFSLogic.USCode.Samples.later_263343
#print axioms IPFSLogic.USCode.Samples.changed_263343
#print axioms IPFSLogic.USCode.Samples.literal_266129
#print axioms IPFSLogic.USCode.Samples.label_266129_2020
#print axioms IPFSLogic.USCode.Samples.label_266129_2021
#print axioms IPFSLogic.USCode.Samples.label_266129_2022
#print axioms IPFSLogic.USCode.Samples.label_266129_2023
#print axioms IPFSLogic.USCode.Samples.label_266129_2024
#print axioms IPFSLogic.USCode.Samples.label_266129_2025
#print axioms IPFSLogic.USCode.Samples.label_266129_2026
#print axioms IPFSLogic.USCode.Samples.label_266129_2027
#print axioms IPFSLogic.USCode.Samples.label_266129_2028
#print axioms IPFSLogic.USCode.Samples.frame_266129
#print axioms IPFSLogic.USCode.Samples.rule_266129
#print axioms IPFSLogic.USCode.Samples.earlier_266129
#print axioms IPFSLogic.USCode.Samples.later_266129
#print axioms IPFSLogic.USCode.Samples.changed_266129
#print axioms IPFSLogic.USCode.Samples.literal_289833
#print axioms IPFSLogic.USCode.Samples.label_289833_2017
#print axioms IPFSLogic.USCode.Samples.label_289833_2018
#print axioms IPFSLogic.USCode.Samples.label_289833_2019
#print axioms IPFSLogic.USCode.Samples.label_289833_2020
#print axioms IPFSLogic.USCode.Samples.label_289833_2021
#print axioms IPFSLogic.USCode.Samples.frame_289833
#print axioms IPFSLogic.USCode.Samples.rule_289833
#print axioms IPFSLogic.USCode.Samples.earlier_289833
#print axioms IPFSLogic.USCode.Samples.later_289833
#print axioms IPFSLogic.USCode.Samples.changed_289833
#print axioms IPFSLogic.USCode.Samples.literal_306640
#print axioms IPFSLogic.USCode.Samples.label_306640_2023
#print axioms IPFSLogic.USCode.Samples.label_306640_2024
#print axioms IPFSLogic.USCode.Samples.label_306640_2025
#print axioms IPFSLogic.USCode.Samples.label_306640_2026
#print axioms IPFSLogic.USCode.Samples.label_306640_2027
#print axioms IPFSLogic.USCode.Samples.frame_306640
#print axioms IPFSLogic.USCode.Samples.rule_306640
#print axioms IPFSLogic.USCode.Samples.earlier_306640
#print axioms IPFSLogic.USCode.Samples.later_306640
#print axioms IPFSLogic.USCode.Samples.changed_306640
#print axioms IPFSLogic.USCode.Samples.literal_308003
#print axioms IPFSLogic.USCode.Samples.label_308003_2023
#print axioms IPFSLogic.USCode.Samples.label_308003_2024
#print axioms IPFSLogic.USCode.Samples.label_308003_2025
#print axioms IPFSLogic.USCode.Samples.label_308003_2026
#print axioms IPFSLogic.USCode.Samples.label_308003_2027
#print axioms IPFSLogic.USCode.Samples.frame_308003
#print axioms IPFSLogic.USCode.Samples.rule_308003
#print axioms IPFSLogic.USCode.Samples.earlier_308003
#print axioms IPFSLogic.USCode.Samples.later_308003
#print axioms IPFSLogic.USCode.Samples.changed_308003
#print axioms IPFSLogic.USCode.Samples.literal_310370
#print axioms IPFSLogic.USCode.Samples.label_310370_2023
#print axioms IPFSLogic.USCode.Samples.label_310370_2024
#print axioms IPFSLogic.USCode.Samples.label_310370_2025
#print axioms IPFSLogic.USCode.Samples.label_310370_2026
#print axioms IPFSLogic.USCode.Samples.label_310370_2027
#print axioms IPFSLogic.USCode.Samples.frame_310370
#print axioms IPFSLogic.USCode.Samples.rule_310370
#print axioms IPFSLogic.USCode.Samples.earlier_310370
#print axioms IPFSLogic.USCode.Samples.later_310370
#print axioms IPFSLogic.USCode.Samples.changed_310370
#print axioms IPFSLogic.USCode.Samples.literal_424466
#print axioms IPFSLogic.USCode.Samples.label_424466_2022
#print axioms IPFSLogic.USCode.Samples.label_424466_2023
#print axioms IPFSLogic.USCode.Samples.label_424466_2024
#print axioms IPFSLogic.USCode.Samples.label_424466_2025
#print axioms IPFSLogic.USCode.Samples.label_424466_2026
#print axioms IPFSLogic.USCode.Samples.frame_424466
#print axioms IPFSLogic.USCode.Samples.rule_424466
#print axioms IPFSLogic.USCode.Samples.earlier_424466
#print axioms IPFSLogic.USCode.Samples.later_424466
#print axioms IPFSLogic.USCode.Samples.changed_424466
#print axioms IPFSLogic.USCode.Samples.literal_426978
#print axioms IPFSLogic.USCode.Samples.label_426978_2017
#print axioms IPFSLogic.USCode.Samples.label_426978_2018
#print axioms IPFSLogic.USCode.Samples.label_426978_2019
#print axioms IPFSLogic.USCode.Samples.label_426978_2020
#print axioms IPFSLogic.USCode.Samples.label_426978_2021
#print axioms IPFSLogic.USCode.Samples.frame_426978
#print axioms IPFSLogic.USCode.Samples.rule_426978
#print axioms IPFSLogic.USCode.Samples.earlier_426978
#print axioms IPFSLogic.USCode.Samples.later_426978
#print axioms IPFSLogic.USCode.Samples.changed_426978
