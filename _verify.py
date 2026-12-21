import pathlib, re, sys
sys.stdout.reconfigure(encoding='utf-8')
base = pathlib.Path(r'scripture\lib\services')
files = {n: (base/n).read_text(encoding='utf-8') for n in ['prayers_data.dart','prayer_collection.dart','novena_collection.dart']}
alltext = '\n'.join(files.values())
ids = re.findall(r"id:\s*'([^']+)'", alltext)
print('total ids', len(ids), 'unique', len(set(ids)))
dup = [i for i in set(ids) if ids.count(i) > 1]
print('duplicate ids:', dup)
for name in ['litany_precious_blood','litany_holy_name','litany_all_saints','pompeian_rosary','souls_purgatory','padre_pio','infant_jesus','our_lady_of_health','assumption']:
    print(name, ids.count(name))
print('litanies total (ids starting litany_):', sum(1 for i in ids if i.startswith('litany_')))
print('novena ids count check via NovenaData occurrences:', alltext.count('NovenaData('))
print('_stJosephLitanyHr occurrences:', alltext.count('_stJosephLitanyHr'))
print('_loretoLitanyHr occurrences:', alltext.count('_loretoLitanyHr'))
print('_litanyInfantJesusHr occurrences:', alltext.count('_litanyInfantJesusHr'))
print('_litanyOurLadyOfHealthHr occurrences:', alltext.count('_litanyOurLadyOfHealthHr'))
print('pompeian spreads petition:', files['novena_collection.dart'].count('..._pompeianPetitionDays'))
print('pompeian spreads thanksgiving:', files['novena_collection.dart'].count('..._pompeianThanksgivingDays'))
cyr = re.findall(r'[\u0400-\u04FF]', alltext)
print('cyrillic chars:', len(cyr))
print('leftover Jude instruction:', alltext.count('Krunica ili litanije'))
print('Anthony day instruction count (expected 9):', alltext.count('Sad se izmoli krunica i litanije svetom Antunu'))
for h in ['LITANIJE SVETOM JOSIPU','LITANIJE SVETOM ANTUNU','LITANIJE SVETOM JUDI TADEJU','LITANIJE DJETETU ISUSU','LITANIJE GOSPI OD ZDRAVLJA','LITANIJE BLAŽENOJ']:
    print(h, alltext.count(h))
