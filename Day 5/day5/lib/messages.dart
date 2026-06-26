import 'package:day5/chat_item.dart';
import 'package:flutter/material.dart';

class Messages extends StatelessWidget {
  const Messages({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Colors.green;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.settings, color: Colors.black, size: 20),
          onPressed: () {},
        ),

        actions: [
          Icon(Icons.camera_alt),
          SizedBox(width: 20),
          ElevatedButton(
            onPressed: () {},

            style: ElevatedButton.styleFrom(
              elevation: 0,

              backgroundColor: Colors.green,
            ),
            child: Icon(Icons.add, color: Colors.white),
          ),

          SizedBox(width: 20),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              'Chats',
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                SizedBox(width: 15),
                ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Color(0xffD0FECF),
                    // iconSize: 20,
                    maximumSize: Size(80, 10),
                    minimumSize: Size(10, 10),
                  ),
                  child: Text(
                    'All',
                    style: TextStyle(color: Color(0xff15603E)),
                  ),
                ),
                SizedBox(width: 10),

                ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Color.fromARGB(255, 233, 233, 233),
                  ),
                  child: Text('Unread', style: TextStyle(color: Colors.grey)),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Color.fromARGB(255, 233, 233, 233),
                  ),
                  child: Text(
                    'Favourites',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Color.fromARGB(255, 233, 233, 233),
                  ),
                  child: Text('Groups', style: TextStyle(color: Colors.grey)),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Color.fromARGB(255, 233, 233, 233),
                  ),
                  child: Icon(Icons.add, color: Colors.grey),
                ),
                SizedBox(width: 10),
              ],
            ),
          ),
          SizedBox(height: 15),
          Row(
            children: [
              SizedBox(width: 30),
              Icon(Icons.archive_outlined),
              SizedBox(width: 40),
              Text(
                'Archived',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 20),
          Expanded(
            flex: 20,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                ChatItem(
                  imagb:
                      'https://cdn.pixabay.com/photo/2016/11/14/17/39/group-1824145_1280.png',
                  imag:
                      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  name: 'devolopers Team',
                  msg: 'The project brief looks great!',
                  time: '2M AGO',
                  unread: true,
                  color: primaryColor,
                  isGroup: true,
                ),
                ChatItem(
                  imag:
                      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  name: 'Marcus Thorne',
                  msg: 'I\'ve attached the final wireframes.',
                  time: '1H AGO',
                  unread: false,
                  color: primaryColor,
                ),
                ChatItem(
                  imagb:
                      'https://cdn.pixabay.com/photo/2016/11/14/17/39/group-1824145_1280.png',
                  imag:
                      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  name: 'Design Team',
                  msg: 'Alex: Let\'s finalize the brand.',
                  time: '4H AGO',
                  unread: false,
                  color: primaryColor,
                  isGroup: true,
                ),
                ChatItem(
                  imag:
                      'https://media.istockphoto.com/id/1437816897/photo/business-woman-manager-or-human-resources-portrait-for-career-success-company-we-are-hiring.jpg?s=1024x1024&w=is&k=20&c=iGtRKCTRSvPVl3eOIpzzse5SvQFfImkV0TZuFh-74ps=',
                  name: 'Elena Rodriguez',
                  msg: 'Thanks for the quick turnaround.',
                  time: 'YESTERDAY',
                  unread: false,
                  color: primaryColor,
                ),

                ChatItem(
                  imag:
                      'https://media.istockphoto.com/id/1437816897/photo/business-woman-manager-or-human-resources-portrait-for-career-success-company-we-are-hiring.jpg?s=1024x1024&w=is&k=20&c=iGtRKCTRSvPVl3eOIpzzse5SvQFfImkV0TZuFh-74ps=',
                  name: 'Sarah Jensen',
                  msg: 'The project brief looks great!',
                  time: '2M AGO',
                  unread: true,
                  color: primaryColor,
                ),
                ChatItem(
                  imag:
                      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  name: 'Marcus Thorne',
                  msg: 'I\'ve attached the final wireframes.',
                  time: '1H AGO',
                  unread: false,
                  color: primaryColor,
                ),
                ChatItem(
                  imagb:
                      'https://cdn.pixabay.com/photo/2016/11/14/17/39/group-1824145_1280.png',
                  imag:
                      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  name: 'backend Team',
                  msg: 'Alex: Let\'s finalize the brand.',
                  time: '4H AGO',
                  unread: false,
                  color: primaryColor,
                  isGroup: true,
                ),
                ChatItem(
                  imag:
                      'https://media.istockphoto.com/id/1437816897/photo/business-woman-manager-or-human-resources-portrait-for-career-success-company-we-are-hiring.jpg?s=1024x1024&w=is&k=20&c=iGtRKCTRSvPVl3eOIpzzse5SvQFfImkV0TZuFh-74ps=',
                  name: 'Elena Rodriguez',
                  msg: 'Thanks for the quick turnaround.',
                  time: 'YESTERDAY',
                  unread: false,
                  color: primaryColor,
                ),
                ChatItem(
                  imagb:
                      'https://cdn.pixabay.com/photo/2016/11/14/17/39/group-1824145_1280.png',
                  imag:
                      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  name: 'devolopers Team',
                  msg: 'The project brief looks great!',
                  time: '2M AGO',
                  unread: true,
                  color: primaryColor,
                  isGroup: true,
                ),
                ChatItem(
                  imag:
                      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  name: 'Marcus Thorne',
                  msg: 'I\'ve attached the final wireframes.',
                  time: '1H AGO',
                  unread: false,
                  color: primaryColor,
                ),
                ChatItem(
                  imagb:
                      'https://cdn.pixabay.com/photo/2016/11/14/17/39/group-1824145_1280.png',
                  imag:
                      'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  name: 'Design Team',
                  msg: 'Alex: Let\'s finalize the brand.',
                  time: '4H AGO',
                  unread: false,
                  color: primaryColor,
                  isGroup: true,
                ),

                SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
