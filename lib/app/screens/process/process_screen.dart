import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'streak_screen.dart';


void main() {
  runApp(ProcessApp());
}

class ProcessApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Process Screen',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Segoe UI',
      ),
      home: ProcessScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProcessScreen extends StatefulWidget {
  @override
  _ProcessScreenState createState() => _ProcessScreenState();
}

class _ProcessScreenState extends State<ProcessScreen> {
  bool _animateProgress = false;
  bool _animateStreak = false;

  @override
  void initState() {
    super.initState();
    // Kích hoạt animation sau khi widget được dựng
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _animateProgress = true;
      });
    });
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _animateStreak = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Center(
                  child: Column(
                    children: [
                      Text(
                        '📚 Process Screen',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              blurRadius: 4,
                              color: Colors.black.withOpacity(0.3),
                              offset: Offset(2, 2),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Theo dõi tiến độ học tập của bạn',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),

                // Dashboard content
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildSubjectProgressCard(),
                        SizedBox(height: 16),
                        _buildTodayStatsCard(),
                        SizedBox(height: 16),
                        _buildMonthlyChartCard(context),
                        SizedBox(height: 16),
                        _buildTimeDistributionCard(),
                        SizedBox(height: 16),
                        _buildStreakCard(context),
                        SizedBox(height: 16),
                        _buildWeeklyGoalsCard(),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildSubjectProgressCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bar_chart, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  '📊 Tiến Độ Môn Học',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16),
            _buildProgressItem('Toán học', 0.85, Colors.red),
            SizedBox(height: 12),
            _buildProgressItem('Ngữ văn', 0.72, Colors.teal),
            SizedBox(height: 12),
            _buildProgressItem('Tiếng Anh', 0.91, Colors.blue),
            SizedBox(height: 12),
            _buildProgressItem('Khoa học tự nhiên', 0.68, Colors.pink),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressItem(String subject, double progress, Color color,
      {String chapter = '', Map<String, dynamic>? metrics}) {
    return GestureDetector(
      onTap: () {
        _showSubjectDetail(context, subject, progress, color, chapter, metrics);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(subject),
              Text('${(progress * 100).round()}%'),
            ],
          ),
          SizedBox(height: 4),
          Stack(
            children: [
              Container(
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              AnimatedContainer(
                duration: Duration(milliseconds: 800),
                curve: Curves.easeOut,
                height: 12,
                width: _animateProgress ? progress * MediaQuery
                    .of(context)
                    .size
                    .width - 64 : 0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.7)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showSubjectDetail(BuildContext context, String subject, double progress,
      Color color, String chapter, Map<String, dynamic>? metrics) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          builder: (_, controller) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                controller: controller,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 60,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(subject, style: TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(chapter, style: TextStyle(
                        fontSize: 16, color: Colors.grey[700])),
                    SizedBox(height: 20),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 20,
                      backgroundColor: Colors.grey[200],
                      color: color,
                    ),
                    SizedBox(height: 8),
                    Text("${(progress * 100).round()}%", style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 20),
                    if (metrics != null)
                      Column(
                        children: metrics.entries.map((e) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(e.key, style: TextStyle(fontSize: 16)),
                                Text(e.value.toString(), style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    SizedBox(height: 20),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        Chip(label: Text("🏆 Xuất sắc"), backgroundColor: Colors
                            .green[300]),
                        Chip(label: Text("⚡ Streak 7 ngày"),
                            backgroundColor: Colors.green[200]),
                        Chip(label: Text("🎯 Hoàn thành mục tiêu"),
                            backgroundColor: Colors.green[100]),
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTodayStatsCard() {
    return GestureDetector(
      onTap: () {
        _showTodayStatsDetail(context);
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.today, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    '📈 Thống Kê Hôm Nay',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: [
                  _buildStatItem('12', 'Bài tập hoàn thành'),
                  _buildStatItem('2.5h', 'Thời gian học'),
                  _buildStatItem('8', 'Bài học mới'),
                  _buildStatItem('95%', 'Độ chính xác'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showTodayStatsDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          builder: (_, controller) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                controller: controller,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 60,
                        height: 6,
                        margin: EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),

                    Text(
                      "Chi Tiết Hôm Nay",
                      style: TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),

                    // Biểu đồ với animation
                    Container(
                      height: 220,
                      child: BarChart(
                        BarChartData(
                          maxY: 3,
                          borderData: FlBorderData(show: false),
                          gridData: FlGridData(
                              show: true, horizontalInterval: 1),
                          titlesData: FlTitlesData(
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  final labels = [
                                    "Sáng",
                                    "Trưa",
                                    "Chiều",
                                    "Tối"
                                  ];
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(labels[value.toInt()],
                                        style: TextStyle(fontSize: 12)),
                                  );
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: 1,
                                getTitlesWidget: (val, meta) =>
                                    Text("${val.toInt()}h",
                                        style: TextStyle(fontSize: 11)),
                              ),
                            ),
                          ),
                          barGroups: [
                            BarChartGroupData(x: 0, barRods: [
                              BarChartRodData(
                                toY: 1.2,
                                gradient: LinearGradient(colors: [
                                  Colors.blue.shade400,
                                  Colors.blue.shade200
                                ]),
                                width: 22,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ]),
                            BarChartGroupData(x: 1, barRods: [
                              BarChartRodData(
                                toY: 0.8,
                                gradient: LinearGradient(colors: [
                                  Colors.green.shade400,
                                  Colors.green.shade200
                                ]),
                                width: 22,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ]),
                            BarChartGroupData(x: 2, barRods: [
                              BarChartRodData(
                                toY: 1.5,
                                gradient: LinearGradient(colors: [
                                  Colors.orange.shade400,
                                  Colors.orange.shade200
                                ]),
                                width: 22,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ]),
                            BarChartGroupData(x: 3, barRods: [
                              BarChartRodData(
                                toY: 2.0,
                                gradient: LinearGradient(colors: [
                                  Colors.purple.shade400,
                                  Colors.purple.shade200
                                ]),
                                width: 22,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ]),
                          ],
                        ),
                        swapAnimationDuration: Duration(milliseconds: 800),
                        swapAnimationCurve: Curves.easeOutCubic,
                      ),
                    ),

                    SizedBox(height: 20),
                    Text("📌 Hoạt động nổi bật",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),

                    // Hoạt động có animation
                    AnimatedList(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      initialItemCount: 4,
                      itemBuilder: (context, index, animation) {
                        final activities = [
                          {
                            "text": "✔ Hoàn thành 5 bài tập Toán",
                            "time": "08:30"
                          },
                          {"text": "📖 Học 2 chương Ngữ Văn", "time": "10:00"},
                          {
                            "text": "🎧 Luyện nghe tiếng Anh 30 phút",
                            "time": "14:00"
                          },
                          {"text": "📝 Làm đề kiểm tra thử", "time": "20:00"},
                        ];
                        final item = activities[index];
                        return SizeTransition(
                          sizeFactor: animation,
                          child: _buildActivityItem(
                              item["text"]!, item["time"]!),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildActivityItem(String text, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Colors.green, size: 20),
          SizedBox(width: 8),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14))),
          Text(time, style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF667EEA)),
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyChartCard(BuildContext context) {
    return GestureDetector(
      onTap: () => _showMonthlyDetail(context),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.bar_chart, color: Colors.deepPurple),
                  SizedBox(width: 8),
                  Text(
                    "📚 Bài học trong tháng",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 200,
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(show: true),
                    borderData: FlBorderData(show: true),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: true, interval: 5),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            switch (value.toInt()) {
                              case 0:
                                return const Text("Tuần 1");
                              case 1:
                                return const Text("Tuần 2");
                              case 2:
                                return const Text("Tuần 3");
                              case 3:
                                return const Text("Tuần 4");
                            }
                            return const Text("");
                          },
                        ),
                      ),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        spots: [
                          FlSpot(0, 12),
                          FlSpot(1, 15),
                          FlSpot(2, 18),
                          FlSpot(3, 22),
                        ],
                        isCurved: true,
                        color: Colors.red,
                        barWidth: 3,
                        dotData: FlDotData(show: true),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            colors: [
                              Colors.red.withOpacity(0.3),
                              Colors.transparent,
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildTimeDistributionCard() {
    return GestureDetector(
      onTap: () => _showTimeDistributionDetail(context),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.pie_chart, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    '⏰ Phân Bổ Thời Gian Học Tập',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Container(
                height: 200,
                child: PieChart(
                  PieChartData(
                    sections: [
                      PieChartSectionData(
                        value: 35,
                        color: Colors.red,
                        title: '35%',
                        radius: 60,
                        titleStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      PieChartSectionData(
                        value: 25,
                        color: Colors.teal,
                        title: '25%',
                        radius: 60,
                        titleStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      PieChartSectionData(
                        value: 30,
                        color: Colors.blue,
                        title: '30%',
                        radius: 60,
                        titleStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      PieChartSectionData(
                        value: 10,
                        color: Colors.pink,
                        title: '10%',
                        radius: 60,
                        titleStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                    centerSpaceRadius: 40,
                  ),
                ),
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildChartLegend(Colors.red, 'Toán học'),
                  _buildChartLegend(Colors.teal, 'Ngữ văn'),
                  _buildChartLegend(Colors.blue, 'Tiếng Anh'),
                  _buildChartLegend(Colors.pink, 'Khoa học'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildChartLegend(Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          color: color,
        ),
        SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildStreakCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => StreakScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation,
                child) {
              const begin = Offset(1.0, 0.0); // từ bên phải
              const end = Offset.zero;
              const curve = Curves.ease;

              var tween = Tween(begin: begin, end: end)
                  .chain(CurveTween(curve: curve));

              return SlideTransition(
                position: animation.drive(tween),
                child: child,
              );
            },
          ),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.local_fire_department, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    '🔥 Chuỗi Ngày Học Liên Tiếp',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStreakDay('T2', true),
                  _buildStreakDay('T3', true),
                  _buildStreakDay('T4', true),
                  _buildStreakDay('T5', true),
                  _buildStreakDay('T6', true),
                  _buildStreakDay('T7', false),
                  _buildStreakDay('CN', true, isToday: true),
                ],
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStreakStat('15', 'Ngày liên tiếp'),
                  _buildStreakStat('42', 'Tổng ngày học'),
                  _buildStreakStat('7', 'Tuần này'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildStreakDay(String day, bool isActive, {bool isToday = false}) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        gradient: isToday
            ? LinearGradient(
          colors: [Colors.red, Colors.orange],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )
            : (isActive
            ? LinearGradient(
          colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )
            : null),
        color: isActive ? null : Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          day,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildStreakStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF667EEA)),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildWeeklyGoalsCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.flag, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  '🎯 Mục Tiêu Tuần Này',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16),
            _buildGoalProgressItem('Hoàn thành 50 bài tập', 38, 50, Colors.red),
            SizedBox(height: 12),
            _buildGoalProgressItem('Học 10 giờ', 7.5, 10, Colors.blue),
            SizedBox(height: 12),
            _buildGoalProgressItem('Duy trì chuỗi 7 ngày', 5, 7, Colors.pink),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalProgressItem(String goal, double current, double total,
      Color color) {
    final percentage = current / total;
    return GestureDetector(
      onTap: () {
        _showGoalDetail(context, goal, current, total, color);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(goal),
              Text('${current.toInt()}/${total.toInt()}'),
            ],
          ),
          SizedBox(height: 4),
          Stack(
            children: [
              Container(
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              AnimatedContainer(
                duration: Duration(milliseconds: 800),
                curve: Curves.easeOut,
                height: 12,
                width: _animateProgress ? percentage * (MediaQuery
                    .of(context)
                    .size
                    .width - 64) : 0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.7)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  void _showMonthlyDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          maxChildSize: 0.9,
          minChildSize: 0.5,
          builder: (_, controller) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              padding: const EdgeInsets.all(20),
              child: ListView(
                controller: controller,
                children: [
                  Center(
                    child: Container(
                      width: 60,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "📊 Chi tiết bài học trong tháng",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildMonthlyStatItem("62", "Tổng số bài học"),
                  _buildMonthlyStatItem("48", "Đã hoàn thành"),
                  _buildMonthlyStatItem("77%", "Tỷ lệ hoàn thành"),

                  const SizedBox(height: 20),
                  const Text("📌 Danh sách nổi bật",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _buildMonthlyActivityItem(
                      "✔ Hoàn thành Toán tuần 1", "03/09"),
                  _buildMonthlyActivityItem("📖 Ngữ Văn: Ôn tập thơ", "10/09"),
                  _buildMonthlyActivityItem("🎧 Tiếng Anh nghe nói", "14/09"),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMonthlyStatItem(String value, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(value,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue)),
        ],
      ),
    );
  }

  Widget _buildMonthlyActivityItem(String title, String date) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.check_circle, color: Colors.green),
      title: Text(title),
      trailing: Text(date, style: const TextStyle(color: Colors.grey)),
    );
  }

  void _showTimeDistributionDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          maxChildSize: 0.9,
          minChildSize: 0.5,
          builder: (_, controller) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              padding: EdgeInsets.all(20),
              child: ListView(
                controller: controller,
                children: [
                  Center(
                    child: Container(
                      width: 60,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "⏰ Chi tiết phân bổ thời gian học tập",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  _buildStatItem("3h", "Toán học"),
                  _buildStatItem("2h", "Ngữ văn"),
                  _buildStatItem("2.5h", "Tiếng Anh"),
                  _buildStatItem("1h", "Khoa học"),
                  SizedBox(height: 20),
                  Text("📌 Nhận xét",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),
                  _buildActivityItem("✔ Bạn học nhiều Toán nhất", "Hôm nay"),
                  _buildActivityItem("📖 Tiếng Anh tăng 20%", "Tuần này"),
                  _buildActivityItem("🎯 Ngữ văn cần cải thiện", "Tháng này"),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showGoalDetail(BuildContext context, String goal, double current,
      double total, Color color) {
    final percent = (current / total * 100).toStringAsFixed(1);
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(goal,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              LinearProgressIndicator(
                value: current / total,
                color: color,
                backgroundColor: Colors.grey[200],
                minHeight: 12,
              ),
              SizedBox(height: 8),
              Text("Đã hoàn thành $current/$total ($percent%)"),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Đóng",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color: Colors.white),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}



