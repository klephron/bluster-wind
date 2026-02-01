import 'package:bluster_mobile/features/notifications/resourscess/strings.dart';
import 'package:bluster_mobile/features/notifications/ui/default_notification.dart';
import 'package:bluster_mobile/features/notifications/resourscess/notification_data.dart';
import 'package:bluster_mobile/features/notifications/ui/post_with_comments.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NotificationScreen extends StatefulWidget {
  final List<NotificationData> notifications;
  const NotificationScreen({Key? key, required this.notifications})
      : super(key: key);

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _pageController = PageController();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 45.0,
        title: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.red,
          indicatorSize: TabBarIndicatorSize.label,
          indicatorWeight: 2.0,
          tabs: [
            Tab(
                child: Text(NotificationsStrings.notifications,
                    style: getTheme().textTheme.bodyMedium)),
            Tab(
                child: Text(NotificationsStrings.comments,
                    style: getTheme().textTheme.bodyMedium)),
          ],
        ),
        titleSpacing: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
              onPressed: () {}, icon: SvgPicture.asset("assets/delete.svg"))
        ],
        leading: IconButton(
          icon: SvgPicture.asset("assets/close_icon.svg"),
          onPressed: () {
            //Todo
          },
        ),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: [
            ListView.builder(
              itemCount: widget.notifications.length,
              itemBuilder: (context, index) {
                return DefaultNotification(
                    mainInfo: widget.notifications[index].mainInfo,
                    time: widget.notifications[index].time);
              },
            ),
            const Column(
              children: [
                PostWithComments(),
              ],
            )
          ],
        ),
      ),
    );
  }
}
