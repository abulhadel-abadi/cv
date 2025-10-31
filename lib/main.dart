
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CVScreen(),
    );
  }
}

class CVScreen extends StatelessWidget {
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            // الهيدر باللون الأزرق
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.blue[800]!, Colors.blue[600]!],
                ),
                borderRadius: BorderRadius.only(

                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // الصورة الدائرية
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),

                    child: ClipOval(
                      child: Container(
                        color: Colors.grey[300],
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  const Text(
                    'عبدالله عادل عبادي',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,

                    ),
                  ),
                  SizedBox(height: 5),
                  const Text(
                    'مطور تطبيقات جوال',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 20),
            
            // بطاقة معلومات الاتصال
            Padding(
              padding: 

EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // العنوان
                      Row(
                        children: [
                          Icon(Icons.contact_phone, color: Colors.blue[700]),
                          SizedBox(width: 10),

                          Text(
                            'معلومات التواصل',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[700],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      
                      // البريد الإلكتروني
                      ListTile(
                        leading: Icon(Icons.email, color: Colors.grey[600]),

                        title: const Text(
                          'abdullah.adeel@example.com',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                      
                      Divider(height: 1, color: Colors.grey[300]),
                      
                      // رقم الهاتف
                      ListTile(
                        leading: Icon(Icons.phone, color: Colors.grey[600]),
                        title: const Text(
                          '778494669',
                          style: 

TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // بطاقة المهارات
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(

                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // العنوان
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.orange),
                          SizedBox(width: 10),
                          Text(
                            'المهارات التقنية',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,

                              color: Colors.blue[700],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      
                      // المهارات في أعمدة
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildSkillItem('Flutter'),
                                

_buildSkillItem('Dart'),
                                _buildSkillItem('Firebase'),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildSkillItem('UI/UX'),
                                _buildSkillItem('Git'),
                                _buildSkillItem('REST API'),
                              ],
                            ),
                          ),

                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // بطاقة المشاريع
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: 

BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // العنوان
                      Row(
                        children: [
                          Icon(Icons.work, color: Colors.green),
                          SizedBox(width: 10),
                          Text(
                            'المشاريع الشخصية',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: 

Colors.blue[700],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      
                      // قائمة المشاريع
                      _buildProjectItem('تطبيق متجر إلكتروني', 'Flutter, Firebase'),
                      SizedBox(height: 10),
                      _buildProjectItem('تطبيق الطقس', 'REST API, Dart'),
                      SizedBox(height: 10),
                      _buildProjectItem('تطبيق المهام', 'SQLite, Provider'),
                    ],
                  ),
                ),

              ),
            ),
            
            SizedBox(height: 20),
            
            // بطاقة الهوايات
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(

                    children: [
                      // العنوان
                      Row(
                        children: [
                          Icon(Icons.sports_esports, color: Colors.purple),
                          SizedBox(width: 10),
                          Text(
                            'الهوايات',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[700],
                            ),
                          ),
                        ],

                      ),
                      SizedBox(height: 15),
                      
                      // الهوايات
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _buildHobbyChip('القراءة'),
                          _buildHobbyChip('البرمجة'),
                          _buildHobbyChip('السباحة'),
                          _buildHobbyChip('السفر'),
                          _buildHobbyChip('التصوير'),
                        ],
                      ),

                    ],
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
  
 
  Widget _buildSkillItem(String skill) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Row(

        children: [
          const Icon(Icons.check_circle, size: 16, color: Colors.green),
          SizedBox(width: 8),
          Text(skill),
        ],
      ),
    );
  }
  
  
  Widget _buildProjectItem(String title, String tech) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),

        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 5),
          Text(
            tech,
            style: TextStyle(
              color: Colors.grey[600],

              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
  
  // دالة لإنشاء شريط هواية
  Widget _buildHobbyChip(String hobby) {
    return Chip(
      label: Text(hobby),
      backgroundColor: Colors.blue[50],
      labelStyle: TextStyle(color: Colors.blue[700]),
    );
  }
}