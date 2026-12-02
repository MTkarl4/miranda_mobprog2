
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewsFeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? avatarUrl;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.imageUrl,
    this.avatarUrl,
  });

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 8.h,
      ),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // PROFILE HEADER
            Row(
              children: [
                CircleAvatar(
                  radius: 22.r,
                  backgroundImage: widget.avatarUrl != null
                      ? NetworkImage(widget.avatarUrl!)
                      : null,
                  child: widget.avatarUrl == null
                      ? const Icon(Icons.person)
                      : null,
                ),

                SizedBox(width: 10.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            widget.date,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 11.sp,
                            ),
                          ),
                          SizedBox(width: 5.w),
                          Icon(
                            Icons.public,
                            size: 13.sp,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.more_horiz,
                  color: Colors.grey,
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // POST CONTENT
            Text(
              widget.postContent,
              style: TextStyle(fontSize: 13.sp),
            ),

            SizedBox(height: 8.h),

            const Text(
              '#hashtag',
              style: TextStyle(
                color: Colors.blue,
              ),
            ),

            SizedBox(height: 10.h),

            // POST IMAGE
            if (widget.hasImage)
              Container(
                width: double.infinity,
                height: 210.h,
                color: Colors.grey.shade200,
                child: widget.imageUrl != null
                    ? Image.network(
                        widget.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) {
                          return const Center(
                            child: Icon(
                              Icons.image,
                              size: 50,
                              color: Colors.grey,
                            ),
                          );
                        },
                      )
                    : const Center(
                        child: Icon(
                          Icons.image,
                          size: 50,
                          color: Colors.grey,
                        ),
                      ),
              ),

            SizedBox(height: 10.h),

            // REACTIONS AND COUNTS
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: Colors.blue,
                  size: 17,
                ),
                const Icon(
                  Icons.favorite,
                  color: Colors.red,
                  size: 17,
                ),
                SizedBox(width: 5.w),
                Text(
                  '$likes',
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const Spacer(),

                const Text(
                  '42 Comments  5 Shares',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const Divider(height: 20),

            // LIKE COMMENT SHARE BUTTONS
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      isLiked = !isLiked;
                      likes += isLiked ? 1 : -1;
                    });
                  },
                  icon: Icon(
                    Icons.thumb_up,
                    color: isLiked
                        ? Colors.blue
                        : Colors.grey,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: isLiked
                          ? Colors.blue
                          : Colors.grey,
                    ),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.comment_outlined,
                    color: Colors.grey,
                  ),
                  label: const Text(
                    'Comment',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),

                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share_outlined,
                    color: Colors.grey,
                  ),
                  label: const Text(
                    'Share',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),

            const Divider(height: 10),

            // COMMENT INPUT
            Row(
              children: [
                CircleAvatar(
                  radius: 17.r,
                  child: const Icon(
                    Icons.person,
                    size: 18,
                  ),
                ),

                SizedBox(width: 8.w),

                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding:
                          EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
