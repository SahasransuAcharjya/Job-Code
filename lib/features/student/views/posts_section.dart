import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../models/user_model.dart';
import '../../../services/mock_data_service.dart';
import '../../../utils/extensions.dart';

class PostsSection extends StatefulWidget {
  final bool showCreatePost;

  const PostsSection({
    super.key,
    this.showCreatePost = true,
  });

  @override
  _PostsSectionState createState() => _PostsSectionState();
}

class _PostsSectionState extends State<PostsSection> {
  final List<Post> _posts = MockDataService.getPosts();
  final TextEditingController _postController = TextEditingController();
  
  @override
  void dispose() {
    _postController.dispose();
    super.dispose();
  }
  
  void _createPost() {
    if (_postController.text.isEmpty) return;
    
    // In a real app, we would send this to a server
    setState(() {
      _posts.insert(
        0,
        Post(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          userId: '1', // Current user ID
          userName: 'John Smith', // Current user name
          userPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
          content: _postController.text,
          createdAt: DateTime.now(),
          images: [],
          likes: [],
          comments: [],
        ),
      );
      _postController.clear();
    });
    
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Post created successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }
  
  void _likePost(String postId) {
    setState(() {
      final postIndex = _posts.indexWhere((post) => post.id == postId);
      if (postIndex != -1) {
        final post = _posts[postIndex];
        if (post.likes.contains('1')) {
          post.likes.remove('1');
        } else {
          post.likes.add('1');
        }
      }
    });
  }
  
  void _addComment(String postId, String comment) {
    if (comment.isEmpty) return;
    
    setState(() {
      final postIndex = _posts.indexWhere((post) => post.id == postId);
      if (postIndex != -1) {
        _posts[postIndex].comments.add(
          Comment(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            userId: '1', // Current user ID
            userName: 'John Smith', // Current user name
            userPhotoUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
            content: comment,
            createdAt: DateTime.now(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.showCreatePost) _buildCreatePostCard(),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _posts.length,
          itemBuilder: (context, index) {
            return _buildPostCard(_posts[index]);
          },
        ),
      ],
    );
  }
  
  Widget _buildCreatePostCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _postController,
                    decoration: const InputDecoration(
                      hintText: 'Share your achievements or updates...',
                      border: InputBorder.none,
                    ),
                    maxLines: null,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {
                    // Add image functionality
                  },
                  icon: const Icon(Icons.image),
                  label: const Text('Add Image'),
                ),
                ElevatedButton(
                  onPressed: _createPost,
                  child: const Text('Post'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPostCard(Post post) {
    final bool isLiked = post.likes.contains('1'); // Check if current user liked the post
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(post.userPhotoUrl),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.deepGray,
                        ),
                      ),
                      Text(
                        post.createdAt.timeAgo(),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.deepGray.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () {
                    // Show post options
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              post.content,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.deepGray,
              ),
            ),
          ),
          if (post.images.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  post.images.first,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Text(
                  '${post.likes.length} likes',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.deepGray.withOpacity(0.7),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  '${post.comments.length} comments',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.deepGray.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () => _likePost(post.id),
                  icon: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    color: isLiked ? AppColors.coral : null,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: isLiked ? AppColors.coral : null,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    // Show comment section
                  },
                  icon: const Icon(Icons.comment_outlined),
                  label: const Text('Comment'),
                ),
                TextButton.icon(
                  onPressed: () {
                    // Share post
                  },
                  icon: const Icon(Icons.share),
                  label: const Text('Share'),
                ),
              ],
            ),
          ),
          if (post.comments.isNotEmpty) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Comments',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.deepGray,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: post.comments.length,
                    itemBuilder: (context, index) {
                      final comment = post.comments[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundImage: NetworkImage(comment.userPhotoUrl),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      comment.userName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: AppColors.deepGray,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      comment.content,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: AppColors.deepGray,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      comment.createdAt.timeAgo(),
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.deepGray.withOpacity(0.7),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Write a comment...',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (value) => _addComment(post.id, value),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  color: AppColors.tealBlue,
                  onPressed: () {
                    // Get the comment text and post it
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
