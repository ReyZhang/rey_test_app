import 'package:flutter/widgets.dart';
import 'package:rey_test_app/pages/main/tab_item.dart';
import 'package:rey_test_app/r.dart';

class StaticData {
  StaticData._();

  static List<dynamic> trips = [
    {
      "name": "Bali, Indonesia",
      "image": R.assetsImagesBaliIndonesia,
      "rented_props_count": 100,
    },
    {
      "name": "Toyko, Japan",
      "image": R.assetsImagesTokyoCity,
      "rented_props_count": 234363,
    },
    {
      "name": "Sydney, Australia",
      "image": R.assetsImagesSydneyCity,
      "rented_props_count": 9124,
    },
    {
      "name": "New York, United States",
      "image": R.assetsImagesNewYorkCity,
      "rented_props_count": 2541098,
    },
  ];

  static List<dynamic> live_styles = [
    {"name": "Outdoor living", "image": "https://picsum.photos/600/400.jpg"},
    {"name": "Japanese housing", "image": "https://picsum.photos/600/400.jpg"},
    {
      "name": "Scandinavian minimalism",
      "image": "https://picsum.photos/600/400.jpg",
    },
    {"name": "Industrial loft", "image": "https://picsum.photos/600/400.jpg"},
    {"name": "French country", "image": "https://picsum.photos/600/400.jpg"},
    {
      "name": "Coastal beach house",
      "image": "https://picsum.photos/600/400.jpg",
    },
    {
      "name": "Mediterranean villa",
      "image": "https://picsum.photos/600/400.jpg",
    },
  ];

  static List<dynamic> other_experiences = [
    {"name": "Learn the culture", "image": "https://picsum.photos/500/500.jpg"},
    {"name": "Online events", "image": "https://picsum.photos/500/500.jpg"},
  ];

  static List<TabItem> tabItem = [
    //home
    TabItem(
      icon: Image.asset(R.assetsImagesTabTabHome, width: 24, height: 24),
      activeIcon: Image.asset(
        R.assetsImagesTabTabHomeSelect,
        width: 24,
        height: 24,
      ),
      title: "Home",
    ),

    //explore
    TabItem(
      icon: Image.asset(R.assetsImagesTabTabExplore, width: 24, height: 24),
      activeIcon: Image.asset(
        R.assetsImagesTabTabExploreSelect,
        width: 24,
        height: 24,
      ),
      title: "Explore",
    ),

    //chat
    TabItem(
      icon: Image.asset(R.assetsImagesTabTabChat, width: 24, height: 24),
      activeIcon: Image.asset(
        R.assetsImagesTabTabChatSelect,
        width: 24,
        height: 24,
      ),
      title: "Chat",
    ),

    //Saved
    TabItem(
      icon: Image.asset(R.assetsImagesTabTabSaved, width: 24, height: 24),
      activeIcon: Image.asset(
        R.assetsImagesTabTabSavedSelect,
        width: 24,
        height: 24,
      ),
      title: "Saved",
    ),

    //profile
    TabItem(
      icon: Image.asset(R.assetsImagesTabTabProfile, width: 24, height: 24),
      activeIcon: Image.asset(
        R.assetsImagesTabTabProfileSelect,
        width: 24,
        height: 24,
      ),
      title: "Profile",
    ),
  ];

  static List<dynamic> messages = [
    {
      "name": "Kari Rasmussen",
      "message": "Thanks for contacting me!",
      "avatar": R.assetsImagesAvatarAvatar1,
      "unread": 2,
      "createtime": '15:23',
      "checkCount": 0,
    },
    {
      "name": "Anita Cruz",
      "message": "Your payment was accepted.",
      "avatar": R.assetsImagesAvatarAvatar2,
      "unread": 0,
      "createtime": 'Yesterday',
      "checkCount": 0,
    },
    {
      "name": "Noah Pierre",
      "message": "It was great experience!",
      "avatar": R.assetsImagesAvatarAvatar3,
      "unread": 0,
      "createtime": '11/10/2021',
      "checkCount": 0,
    },
    {
      "name": "Lucy Bond",
      "message": "How much does it cost?",
      "avatar": R.assetsImagesAvatarAvatar4,
      "unread": 0,
      "createtime": '11/10/2021',
      "checkCount": 2,
    },
    {
      "name": "Louise Vuitton",
      "message": "Sure, man!",
      "avatar": R.assetsImagesAvatarAvatar5,
      "unread": 0,
      "createtime": '11/10/2021',
      "checkCount": 1,
    },
  ];

  static List<dynamic> menus = [
    {
      "name": "Personal details",
      "icon": R.assetsImagesMenuMenuPerson,
    },
    {
      "name": "Settings",
      "icon": R.assetsImagesMenuMenuSetting,
    },
    {
      "name": "Payment details",
      "icon": R.assetsImagesMenuMenuPayment,
    },
    {
      "name": "FAQ",
      "icon": R.assetsImagesMenuMenuFaq,
    },
    {
      "name": "Switch to hosting",
      "icon": R.assetsImagesMenuMenuSwitch,
    },
  ];
}
