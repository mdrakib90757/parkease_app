import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parkease_app/presentation/widgets/chatScreen_widget.dart';
import '../../../core/theme/app_theme.dart';

class MessagesScreenV2 extends StatefulWidget {
  const MessagesScreenV2({super.key});

  @override
  State<MessagesScreenV2> createState() => _MessagesScreenV2State();
}

class _MessagesScreenV2State extends State<MessagesScreenV2> {
  final List<Map<String, dynamic>> _conversations = [
    {
      'name': 'রাফি হোসেন',
      'nameEn': 'Rafi Hossain',
      'role': 'Host',
      'lastMessage': 'আপনার বুকিং নিশ্চিত হয়েছে। সময়মতো আসবেন।',
      'time': '২ মিনিট আগে',
      'unread': 2,
      'isOnline': true,
      'initials': 'RH',
    },
    {
      'name': 'তানভীর আহমেদ',
      'nameEn': 'Tanvir Ahmed',
      'role': 'Host',
      'lastMessage': 'গেটে পৌঁছালে আমাকে কল করবেন।',
      'time': '১ ঘণ্টা আগে',
      'unread': 0,
      'isOnline': true,
      'initials': 'TA',
    },
    {
      'name': 'ParkEase Support',
      'nameEn': 'ParkEase Support',
      'role': 'Support',
      'lastMessage': 'আপনার সমস্যা সমাধান হয়েছে। ধন্যবাদ!',
      'time': 'গতকাল',
      'unread': 0,
      'isOnline': false,
      'initials': 'PE',
    },
    {
      'name': 'নাসরিন খানম',
      'nameEn': 'Nasrin Khanam',
      'role': 'Host',
      'lastMessage': 'পার্কিং স্পট ফাঁকা আছে, যেকোনো সময় আসতে পারেন।',
      'time': '২ দিন আগে',
      'unread': 0,
      'isOnline': false,
      'initials': 'NK',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            Expanded(child: _buildConversationList()),
          ],
        ),
      ),
      //bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'মেসেজ',
                style: GoogleFonts.notoSansBengali(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.darkNavy,
                ),
              ),
              Text(
                'Messages',
                style: GoogleFonts.nunito(
                  fontSize: 13,
                  color: AppTheme.greyText,
                ),
              ),
            ],
          ),
          Stack(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  color: AppTheme.primary,
                  size: 20,
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF3B30),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            const Icon(Icons.search_rounded, color: AppTheme.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              'কথোপকথন খুঁজুন...',
              style: GoogleFonts.notoSansBengali(
                fontSize: 13,
                color: const Color(0xFFBDBDBD),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConversationList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _conversations.length,
      itemBuilder: (context, index) {
        return _buildConversationTile(_conversations[index]);
      },
    );
  }

  Widget _buildConversationTile(Map<String, dynamic> conv) {
    final bool hasUnread = (conv['unread'] as int) > 0;

    return GestureDetector(
      onTap: () => _openChat(conv),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
          ],
        ),
        child: Row(
          children: [
            // Avatar with online dot
            Stack(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: conv['role'] == 'Support'
                        ? AppTheme.primary
                        : AppTheme.primaryLight,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      conv['initials'],
                      style: GoogleFonts.nunito(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: conv['role'] == 'Support'
                            ? Colors.white
                            : AppTheme.primary,
                      ),
                    ),
                  ),
                ),
                if (conv['isOnline'])
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2ECC71),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        conv['name'],
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 13,
                          fontWeight: hasUnread
                              ? FontWeight.w800
                              : FontWeight.w600,
                          color: AppTheme.darkNavy,
                        ),
                      ),
                      Text(
                        conv['time'],
                        style: GoogleFonts.notoSansBengali(
                          fontSize: 10,
                          color: hasUnread
                              ? AppTheme.primary
                              : AppTheme.greyText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          conv['lastMessage'],
                          style: GoogleFonts.notoSansBengali(
                            fontSize: 11,
                            color: hasUnread
                                ? AppTheme.darkText
                                : AppTheme.greyText,
                            fontWeight: hasUnread
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (hasUnread)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            color: AppTheme.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '${conv['unread']}',
                              style: GoogleFonts.nunito(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openChat(Map<String, dynamic> conv) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChatScreen(conversation: conv)),
    );
  }
}
