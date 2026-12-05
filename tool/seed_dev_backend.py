# Dummy data for the local backend's Jamaica College school (`make seed`).
# Adds only what is missing, through the backend's own services; never
# updates, deletes or changes the schema. Extend it, never clear data.
from datetime import date
from apps.schools.models import School
from apps.users.models import SchoolUser
from apps.academics import services as academics
from apps.academics.models import AcademicTrack, AcademicYear, Department, Grade, House, SchoolClass, Subject, YearStatus
from apps.groups.models import Group, GroupKind
from apps.members.models import StudentEnrollment, StudentProfile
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
    # Education shows terms with their dates ("Term 2 opens Jan 8"): add missing terms
    # and fill only dates that are still empty.
    if not current.terms.exists():
        academics.update_academic_year(current, actor_id=actor_id, term_count=3)
        added.append("terms")
    start = current.start_date.year
    dates = {1: (date(start, 9, 1), date(start, 12, 18)), 2: (date(start + 1, 1, 8), date(start + 1, 4, 2)),
             3: (date(start + 1, 4, 22), date(start + 1, 7, 15))}
    for term in current.terms.filter(start_date__isnull=True, term_number__in=dates):
        term.start_date, term.end_date = dates[term.term_number]
        term.save(update_fields=["start_date", "end_date", "updated_at"])
        added.append(f"dates for {term.name}")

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

    # Education: which grades offer each subject, core or elective, exam board. Only
    # subjects with no grades yet get them (fills the new columns, never overwrites).
    lower, upper, sixth = range(7, 12), range(10, 12), range(12, 14)
    education = [
        ("Mathematics", "MATH", "core", lower, "CXC CSEC",
         "Mathematics builds number sense, algebra, geometry and statistics. Students work toward the CXC CSEC exam in Grade 11."),
        ("English Language", "ENGL", "core", lower, "CXC CSEC",
         "Reading, writing and speaking for every purpose, toward the CXC CSEC English A exam."),
        ("Communication Studies", "COMM", "core", sixth, "CXC CAPE", "Language, communication and research skills for sixth form."),
        ("Information Technology", "IT", "elective", upper, "CXC CSEC", "Problem solving, programming and productivity tools."),
        ("Electronic Document Prep & Management", "EDPM", "elective", upper, "CXC CSEC", "Creating and managing documents in the modern office."),
        ("Biology", "BIO", "elective", upper, "CXC CSEC", "Living things, from cells to ecosystems."),
        ("Human & Social Biology", "HSB", "elective", upper, "CXC CSEC", "The human body, health and society."),
        ("Chemistry", "CHEM", "elective", upper, "CXC CSEC", "Matter, reactions and the chemistry of everyday life."),
        ("Physics", "PHYS", "elective", upper, "CXC CSEC", "Forces, energy, waves and electricity."),
        ("History", "HIST", "elective", upper, "CXC CSEC", "Caribbean history and the forces that shaped it."),
        ("Spanish", "SPAN", "elective", upper, "CXC CSEC", "Speaking, reading and writing Spanish."),
        ("Principles of Business", "POB", "elective", upper, "CXC CSEC", "How businesses start, run and grow."),
        ("Geography", "GEOG", "elective", range(7, 12), "CXC CSEC", "People, places and the environment."),
        ("Physical Education", "PE", "elective", range(7, 10), "", "Fitness, games and healthy living."),
    ]
    for name, code, category, years, board, about in education:
        subject = Subject.objects.filter(name=name).first()
        if subject is None:
            subject = Subject.objects.create(name=name, code=code); added.append(f"subject {name}")
        if not subject.grades.exists():
            academics.update_subject(subject, actor_id=actor_id, grades=[grades[n] for n in years],
                                     category=category, exam_board=board, description=about)
            added.append(f"grades for {name}")

    # Students with no class this year join 10A, so Education has a grade to show.
    ten_a = SchoolClass.objects.get(academic_year=current, name="10A")
    for profile in StudentProfile.objects.exclude(enrollments__academic_year=current):
        StudentEnrollment.objects.create(student=profile, academic_year=current, school_class=ten_a)
        added.append(f"enrolment {profile.student_number}")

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

    # Published events a few days ahead of whenever this runs, so the app's
    # default list (events not ended yet) always has something. One is
    # cancelled, one full with a waitlist, one asks for donations.
    from datetime import datetime, time, timedelta
    from zoneinfo import ZoneInfo
    from apps.events import services as events
    from apps.events.models import Event, Location
    tz = ZoneInfo(school.timezone or "America/Jamaica")
    def at(days, hour, minute=0):
        return datetime.combine(date.today() + timedelta(days=days), time(hour, minute), tz)
    venues = {}
    for name, address in [("Ashenheim Annex STEM Lab", "Main campus"), ("Karl Hendrickson Auditorium", "Main campus"),
                          ("Ashenheim Hall", "Main campus"), ("Science Block Laboratories", "Science Block"),
                          ("JC Playing Field", "Hope Road"), ("Manning Theatre", "Main campus")]:
        venues[name] = Location.objects.filter(name=name).first() or Location.objects.create(name=name, address=address)
    category = {c.name: c for c in EventCategory.objects.all()}
    tech = Department.objects.get(name="Technology")
    # Services take the user id (not the membership id) as the actor.
    admin = SchoolUser.objects.filter(member_type__in=["staff", "admin"], status="active").first()
    actor_id = admin.user_id
    seeds = [
        dict(title="FTC Robotics Autonomous Demo", category=category["STEM"], location=venues["Ashenheim Annex STEM Lab"],
             starts_at=at(2, 10), ends_at=at(2, 13), capacity=120, is_donation_funded=True, funding_goal_minor=20_000_000,
             funding_description="Robotics kits, arena setup & competition entry fees.",
             description="Join the Jamaica College Robotics team as they unveil the 2025-2026 competition chassis in live "
                         "autonomous navigation mode. Experience fast-paced scrimmage rounds, autonomous path-planning demos, "
                         "and hands-on coding telemetry with our national champions before regional qualifiers."),
        dict(title="Sixth Form Career Mentorship Breakfast", category=category["Alumni"],
             location=venues["Karl Hendrickson Auditorium"], starts_at=at(3, 8), ends_at=at(3, 10, 30),
             description="Connect with JC Old Boys working across technology, medicine, business and the creative industries."),
        dict(title="PTA & Teacher Consultation Meet", category=category["PTA"], location=venues["Ashenheim Hall"],
             starts_at=at(4, 17), ends_at=at(4, 19, 30),
             description="A dedicated afternoon for parents and teachers to meet, share updates and plan student support."),
        dict(title="True Blue Football Fixture", category=category["Football"], location=venues["JC Playing Field"],
             starts_at=at(6, 14), ends_at=at(6, 17), capacity=1, waitlist_enabled=True,
             description="Support the team from the stands as Jamaica College hosts the annual True Blue fixture."),
        dict(title="True Blue Christmas Concert", category=category["Live Concert"], location=venues["Manning Theatre"],
             starts_at=at(10, 18), ends_at=at(10, 20),
             description="An evening of music and community before the Christmas break."),
        dict(title="Annual STEM & Science Camp", category=category["STEM"], location=venues["Science Block Laboratories"],
             starts_at=at(14, 9), ends_at=at(14, 14), is_donation_funded=True, funding_goal_minor=50_000_000,
             funding_description="Lab consumables and camp lunches.",
             description="Interactive exhibits, student experiments and hands-on activities for the whole JC community."),
    ]
    for data in seeds:
        if Event.objects.filter(title=data["title"]).exists():
            continue
        event = events.create_event(actor_id=actor_id, organizer_department=tech, **data)
        events.publish_event(event, actor_id=actor_id, notify=False)
        added.append(f"event {event.title}")
        if event.title == "True Blue Christmas Concert":
            events.cancel_event(event, actor_id=actor_id, reason="Venue unavailable",
                                message="Manning Theatre is under repair; we will share a new date soon.")
        if event.title == "True Blue Football Fixture":
            events.join_event(event, actor_id=actor_id)
        if event.title == "FTC Robotics Autonomous Demo":
            for body in ["Pleased with the sensor PID tuning this week. Come early for front-row arena seating!",
                         "Proud to see JC leading in robotics."]:
                events.add_comment(event, actor_id=actor_id, body=body)

print("added:", len(added)); print(", ".join(added))
