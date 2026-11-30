# Dummy data for the local backend's Jamaica College school (`make seed`).
# Adds only what is missing, through the backend's own services; never
# updates, deletes or changes the schema. Extend it, never clear data.
from datetime import date
from apps.schools.models import School
from apps.users.models import SchoolUser
from apps.academics import services as academics
from apps.academics.models import AcademicTrack, AcademicYear, Department, Grade, House, SchoolClass, Subject, YearStatus
from apps.groups.models import Group, GroupKind
from apps.events.models import EventCategory, CategoryGroup
from common.tenancy.context import tenant_context

school = School.objects.get(name="Jamaica College")
added = []
with tenant_context(school):
    actor = SchoolUser.objects.filter(member_type="staff").first() or SchoolUser.objects.first()
    actor_id = actor.pk

    year = AcademicYear.objects.filter(name="2026-2027").first()
    if year is None:
        year = academics.create_academic_year(actor_id=actor_id, name="2026-2027",
            start_date=date(2026, 9, 1), end_date=date(2027, 7, 15), term_count=3)
        added.append("year 2026-2027")
    if not AcademicYear.objects.filter(status=YearStatus.CURRENT).exists():
        academics.set_current_year(year.pk, actor_id=actor_id)
        added.append("current year")
    current = AcademicYear.objects.get(status=YearStatus.CURRENT)

    levels = {7: "lower_school", 8: "lower_school", 9: "lower_school", 10: "upper_school",
              11: "upper_school", 12: "sixth_form", 13: "sixth_form"}
    grades = {}
    for n, level in levels.items():
        g = Grade.objects.filter(name=f"Grade {n}").first()
        if g is None:
            g = Grade.objects.create(name=f"Grade {n}", code=f"G{n}", level=level, sort_order=n)
            added.append(g.name)
        grades[n] = g

    for name, code in [("General", "GEN"), ("Science", "SCI"), ("Business", "BUS"), ("Humanities", "HUM"), ("Technical", "TECH")]:
        if not AcademicTrack.objects.filter(name=name).exists():
            academics.create_track(actor_id=actor_id, grades=[grades[n] for n in range(10, 14)], name=name, code=code)
            added.append(f"track {name}")

    for n, g in grades.items():
        for letter in "ABCD":
            name = f"{n}{letter}"
            if not SchoolClass.objects.filter(academic_year=current, name=name).exists():
                academics.create_class(actor_id=actor_id, academic_year=current, grade=g, name=name,
                                       capacity=32, room=f"Room {n}{letter}")
                added.append(f"class {name}")

    for name, colour, motto in [("Bell", "#1E40AF", "Ring true"), ("Hobbs", "#B91C1C", "Strength in unity"),
                                ("Ricketts", "#047857", "Onward and upward"), ("Simms", "#7C3AED", "Fortis et liber")]:
        if not House.objects.filter(name=name).exists():
            academics.create_house(actor_id=actor_id, name=name, colour=colour, motto=motto)
            added.append(f"house {name}")

    for name in ["Mathematics", "Sciences", "Languages", "Humanities", "Business", "Physical Education", "Technology"]:
        if not Department.objects.filter(name=name).exists():
            Department.objects.create(name=name); added.append(f"dept {name}")

    for name, code in [("Mathematics", "MATH"), ("English Language", "ENGL"), ("English Literature", "LIT"),
                       ("Biology", "BIO"), ("Chemistry", "CHEM"), ("Physics", "PHYS"), ("History", "HIST"),
                       ("Geography", "GEOG"), ("Spanish", "SPAN"), ("French", "FREN"),
                       ("Information Technology", "IT"), ("Principles of Business", "POB"), ("Physical Education", "PE")]:
        if not Subject.objects.filter(name=name).exists():
            Subject.objects.create(name=name, code=code); added.append(f"subject {name}")

    for name, kind in [("Chess Club", GroupKind.CLUB), ("Debate Society", GroupKind.CLUB), ("Robotics Club", GroupKind.CLUB),
                       ("Drama Club", GroupKind.CLUB), ("Key Club", GroupKind.CLUB),
                       ("Football", GroupKind.SPORT), ("Cricket", GroupKind.SPORT), ("Athletics", GroupKind.SPORT),
                       ("Basketball", GroupKind.SPORT), ("Swimming", GroupKind.SPORT)]:
        if not Group.objects.filter(name=name).exists():
            Group.objects.create(name=name, kind=kind); added.append(f"group {name}")

    for name, group in [("Football", CategoryGroup.SPORTS), ("Athletics", CategoryGroup.SPORTS), ("STEM", CategoryGroup.ACADEMIC),
                        ("Live Concert", CategoryGroup.ARTS_CULTURE), ("PTA", CategoryGroup.COMMUNITY), ("Alumni", CategoryGroup.COMMUNITY)]:
        if not EventCategory.objects.filter(name=name).exists():
            EventCategory.objects.create(name=name, category_group=group); added.append(f"category {name}")

print("added:", len(added)); print(", ".join(added))
