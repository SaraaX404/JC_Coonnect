// Demo content shown until the backend serves the member and the feed. Not
// translated on purpose.
import 'package:jc_connect_app/src/features/home/domain/home_story.dart';

const mockMemberFirstName = 'Malik';
const mockMemberAvatar = 'assets/demo/avatar_malik.png';

const mockUpcomingEvents = [
  HomeStory(
    image: 'assets/demo/event_pta.png',
    tag: 'PTA • Community',
    badge: 'STEM',
    title: 'PTA & Teacher Consultation Meet',
    subtitle: '+140 Parents & Teachers going',
    meta: 'Ashenheim Hall • 26th Nov • 5:00 PM',
    eventId: '3',
  ),
  HomeStory(
    image: 'assets/demo/event_concert.png',
    tag: 'ARTS • LIVE CONCERT',
    gold: true,
    title: 'True Blue Christmas Symphony Concert',
    subtitle: 'Olympic 400m icon returns to lead the Christmas parade',
    meta: 'Karl Auditorium • 04 Dec • 6:30 PM',
    eventId: '5',
  ),
];

const mockLatestNews = [
  HomeStory(
    image: 'assets/demo/event_concert.png',
    tag: 'Community',
    title: 'Choir books the National Arena for Christmas',
    subtitle: 'Tickets open to families next week',
    meta: 'School news • 28th Nov',
  ),
  HomeStory(
    image: 'assets/demo/event_pta.png',
    tag: 'Academic',
    title: 'Robotics team heads to the FTC regional final',
    subtitle: 'Eight students qualify after the autonomous demo',
    meta: 'School news • 27th Nov',
  ),
];
