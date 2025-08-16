import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:wave_pamkiss/config/palette.dart';
import 'package:wave_pamkiss/models/post_model.dart';

class PostCard extends StatelessWidget {
  final Post post;
  const PostCard({
    super.key,
     required this.post
     });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.0),
      padding: EdgeInsets.symmetric(vertical: 10.0),
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _PostHeader(post: post),
                SizedBox(height: 6.0),
                if (post.caption != "null" && post.caption.isNotEmpty)
              Text(post.caption),
              ],
            ),
          ),
          SizedBox(height: 6.0),
          if (post.imageUrl != "null")
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Image.asset(post.imageUrl, fit: BoxFit.cover),
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(horizontal: 12.0),
          child: _PostStats(post: post),)
          
        ],
      ),
    );
  }
}


class _PostHeader extends StatelessWidget {
  final Post post;
  const _PostHeader({
    required this.post
    });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundImage: AssetImage(post.avatarUrl),
        ),
         SizedBox(width: 10.0),
         Expanded(
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(post.userName, style: TextStyle(fontWeight: FontWeight.bold),),
              Row(
                children: [
                  Text('${post.timeago} . ', 
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12.0,
                    ),),
                  Icon(
                    Icons.public,
                    color: Colors.grey[600],
           
                  )
                ],
              )
            ],
           ),
         ),
         IconButton(onPressed: () => (print("More")
         ), icon: Icon(Icons.share_outlined))

      ],
    );
  }
}

class _PostStats extends StatelessWidget {
  final Post post;
  const _PostStats({
    required this.post
    });

  @override
  Widget build(BuildContext context) {
    return Column(
     children: [
      Row(
        children: [
        Container(
        padding: EdgeInsets.all(4.0),
        decoration: BoxDecoration(
          color: Palette.Facebookblue,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.thumb_up_alt_outlined,
        size: 10.0,
        color: Colors.white,
        ),
      ),
      SizedBox(width: 4.0),
      Expanded(
        child: Text(
          '${post.likes}',
          style: TextStyle(
            color: Colors.grey[600],
          ),
        ),
      ),
      Text(
        '${post.comments} comments',
        style: TextStyle(
          color: Colors.grey[600],
        ),
      ),
      SizedBox(width: 8.0),
      Text(
        '${post.shares} shares',
        style: TextStyle(
          color: Colors.grey[600],
        ),
      )
     ],
    ), 
    Divider(),
    Row(
      children: [
        _PostButton(
          icon: Icon(
            MdiIcons.thumbUpOutline,
            color: Colors.grey[600],
            size: 20.0,
          ),
          label: 'like',
          onTap: () => print('like'),
        ),
        _PostButton(
          icon: Icon(
            MdiIcons.commentOutline,
            color: Colors.grey[600],
            size: 20.0,
          ),
          label: 'comments',
          onTap: () => print('comments'),
        ),
        _PostButton(
          icon: Icon(
            MdiIcons.shareOutline,
            color: Colors.grey[600],
            size: 25.0,
          ),
          label: 'shares',
          onTap: () => print('shares'),
        ),
      ],
    )
   ],
    );
  }
}

class _PostButton extends StatelessWidget {
  final Icon icon;
  final String label;
  final Function onTap;

  const _PostButton({
    required this.icon,
     required this.label,
      required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.white,
        child: InkWell(
          onTap: () {},
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.0),
            height: 25.0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              icon,
              SizedBox(width: 4.0),
              Text(label),
            ],),
          ),
        
          
        ),
      ),
    );
  }
}