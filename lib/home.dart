import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import 'massage.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    void showBottomSheet() {
      showModalBottomSheet(
          context: context,
          backgroundColor: Colors.greenAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          builder: (context) => Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Icon(Icons.check_box, color: Colors.blue),
                      Text('Hey! Thanks for connecting. 😊',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ))
                    ],
                  ),
                ],
              ),
            ),
          ));
    }

    void showalArtDialog(){
      showDialog(
          barrierDismissible: false,
          context: context, builder: (context)=> AlertDialog(
        title: Text('Hi! have a good day'),
        content: const Text(
        'Tourism is the act of traveling to different places to explore, relax, and experience new cultures around the world.',
        style: TextStyle(
          fontSize: 15,
          height: 1.5,
        ),
        softWrap: true, // ← এইটা যোগ করুন
        overflow: TextOverflow.visible, // ← এইটা যোগ করুন
      ),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('cancel')),
          ElevatedButton(onPressed: (){}, child: Text('Confirm'))
        ],
      ) );
    }
    void showalArtDialogphp(){
      showDialog(
          barrierDismissible: false,
          context: context, builder: (context)=> AlertDialog(
        title: Text('Hi! have a good day'),
        content: const Text(
          'The tourism industry creates jobs, supports local businesses, and contributes to the economy of a country. From hotels and restaurants to transportation and souvenir shops, tourism generates income for millions.',
          style: TextStyle(
            fontSize: 15,
            height: 1.5,
          ),
          softWrap: true,
          overflow: TextOverflow.visible,
        ),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('cancel')),
          ElevatedButton(onPressed: (){}, child: Text('Confirm'))
        ],
      ) );
    }
  return ScreenUtilInit(
  designSize: const Size(360, 690),
  minTextAdapt: true,
  splitScreenMode: true,
  builder: (_ , child) {
  return SafeArea(
    child: Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          Center(
            child: Container(
              height: .90.sh,
              width: .95.sw,
              color: Colors.grey.shade300,
              child:
              Column(
                children: [
                Expanded(
                  child: MasonryGridView.count(
                  crossAxisCount: 1,
                  mainAxisSpacing: 1,
                  crossAxisSpacing: 1,
                  itemCount: 1,
                  itemBuilder: (context, index) {
                    return Card(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            height: 130,
                            width: 130,
                            decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(100),
                              image: DecorationImage(
                                image: NetworkImage(
                                    'https://www.pinkvilla.com/pics/500x500/1958165339_john-abraham_202503.jpg'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Text('John Doe',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Colors.black54,
                              )),
                          Text('Flutter Developer',
                              style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.grey)),
                          SizedBox(height: 20,),
                          Text('Passionate about creating user-friendly and engaging digital experiences.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black54)),
                          Divider(
                            thickness: 2,
                            color: Colors.grey.shade300,
                            indent: 20,
                            endIndent: 20,
                          ),

                          Container(
                            padding: const EdgeInsets.only(left: 35.0),
                            child: Row(
                              children: [
                                Icon(Icons.email_outlined, size: 20, color: Colors.grey.shade700),
                                const SizedBox(width: 12),
                                Text(
                                  'john.doe@example.com',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey.shade800,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.only(left: 35.0),
                            child: Row(
                              children: [
                                Icon(Icons.phone_outlined, size: 20, color: Colors.grey.shade700),
                                const SizedBox(width: 12),
                                Text(
                                  '+123 456 7890',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey.shade800,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  showBottomSheet();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 32,
                                    vertical: 14,
                                  ),
                                  elevation: 3,
                                  minimumSize: const Size(120, 48),
                                ),
                                child: const Text(
                                  'Follow',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 12),
                              OutlinedButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=> Massage()));
                                },
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.black54,
                                  side: BorderSide(
                                    color: Colors.grey.shade400,
                                    width: 1.5,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 32,
                                    vertical: 14,
                                  ),
                                  minimumSize: const Size(120, 48),
                                ),
                                child: const Text(
                                  'Message',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          )

                        ],
                      ),
                    );
                  },
                  ),
                ),
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                thickness: 2,
                                color: Colors.grey,
                                indent: 20,
                                endIndent: 20,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.w),
                              child: Text(
                                'Interests',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                thickness: 2,
                                color: Colors.grey,
                                indent: 20,
                                endIndent: 20,
                              ),
                            ),
                          ],
                        ),
                        Card(
                          child: Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        
                                        Padding(
                                          padding: const EdgeInsets.all(10.0), 
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(12),
                                            child: Image.network(
                                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-z6DJrK9jT7znv2pq3wjHeRmwOijzfND4jQPGa_wi-q7dTUD8CXnMhPU&s=10',
                                              height: 150,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Travel',
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text('Exploring new places around the world'),
                                              SizedBox(height: 8),
                                              SizedBox(
                                                width: double.infinity,
                                                child: OutlinedButton(
                                                  onPressed: () {
                                                    showalArtDialog();
                                                  },
                                                  style: OutlinedButton.styleFrom(
                                                    foregroundColor: Colors.blue,
                                                    side: BorderSide(
                                                      color: Colors.grey.shade400,
                                                      width: 1.5,
                                                    ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    padding: const EdgeInsets.symmetric(
                                                      vertical: 14,
                                                      horizontal: 20,
                                                    ),
                                                  ),
                                                  child: const Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Text(
                                                        'View More',
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w600,
                                                        ),
                                                      ),
                                                      SizedBox(width: 8),
                                                      Icon(
                                                        Icons.arrow_forward,
                                                        size: 18,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 20,)
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 5),
                                Expanded(
                                  child: Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(12),
                                            child: Image.network(
                                              'https://asterisklens.com/wp-content/uploads/2023/04/banner-min-963x642.jpg',
                                              height: 150,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Photography',
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text('Capturing moments through the lens'),
                                              SizedBox(height: 8),
                                              SizedBox(
                                                width: double.infinity,
                                                child: OutlinedButton(
                                                  onPressed: () {
                                                    showalArtDialogphp();
                                                  },
                                                  style: OutlinedButton.styleFrom(
                                                    foregroundColor: Colors.blue,
                                                    side: BorderSide(
                                                      color: Colors.grey.shade400,
                                                      width: 1.5,
                                                    ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    padding: const EdgeInsets.symmetric(
                                                      vertical: 14,
                                                      horizontal: 20,
                                                    ),
                                                  ),
                                                  child: const Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Text(
                                                        'View More',
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.w600,
                                                        ),
                                                      ),
                                                      SizedBox(width: 8),
                                                      Icon(
                                                        Icons.arrow_forward,
                                                        size: 18,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                          
                                              ),
                                              SizedBox(height: 20,)
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );

  },);
  }
  }
