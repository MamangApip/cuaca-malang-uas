import 'package:flutter/material.dart';

import '../models/weather_model.dart';
import '../services/weather_service.dart';

class ForecastScreen extends StatefulWidget {
  const ForecastScreen({super.key});

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  final WeatherService _service = WeatherService();

  late Future<WeatherResponse> _weatherFuture;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  void _loadWeather() {
    _weatherFuture = _service.fetchWeather();
  }

  Future<void> _refreshWeather() async {
    setState(() {
      _loadWeather();
    });

    try {
      await _weatherFuture;
    } catch (_) {
      // Pesan error ditampilkan melalui FutureBuilder.
    }
  }

  String _dateKey(DateTime date) {
    return '${date.year}-${date.month}-${date.day}';
  }

  String _dayName(DateTime date) {
    const days = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];

    return days[date.weekday - 1];
  }

  String _monthName(int month) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    return months[month - 1];
  }

  String _dateLabel(DateTime date) {
    return '${date.day} ${_monthName(date.month)} ${date.year}';
  }

  String _timeLabel(DateTime? dateTime) {
    if (dateTime == null) return '--:--';

    final localTime = dateTime.toLocal();

    return '${localTime.hour.toString().padLeft(2, '0')}:'
        '${localTime.minute.toString().padLeft(2, '0')}';
  }

  bool _isNight(DateTime time) {
    return time.hour < 5 || time.hour >= 18;
  }

  bool _isMorning(DateTime time) {
    return time.hour >= 5 && time.hour < 10;
  }

  bool _isEvening(DateTime time) {
    return time.hour >= 15 && time.hour < 18;
  }

  bool _isRainy(String description) {
    final text = description.toLowerCase();

    return text.contains('rain') ||
        text.contains('hujan') ||
        text.contains('thunder') ||
        text.contains('petir');
  }

  bool _isCloudy(String description) {
    final text = description.toLowerCase();

    return text.contains('cloud') ||
        text.contains('berawan') ||
        text.contains('overcast') ||
        text.contains('mendung');
  }

  String _weatherIcon(String description) {
    final text = description.toLowerCase();

    if (text.contains('thunder') || text.contains('petir')) {
      return '⛈️';
    }

    if (text.contains('rain') || text.contains('hujan')) {
      return '🌧️';
    }

    if (text.contains('fog') || text.contains('kabut')) {
      return '🌫️';
    }

    if (_isCloudy(description)) {
      return '☁️';
    }

    if (text.contains('clear') || text.contains('cerah')) {
      return '☀️';
    }

    return '🌤️';
  }

  LinearGradient _pageBackground(
    DateTime time,
    String description,
  ) {
    if (_isNight(time)) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF25264F),
          Color(0xFF1B2549),
          Color(0xFF111D3B),
          Color(0xFF080F24),
        ],
      );
    }

    if (_isMorning(time)) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFFC58B),
          Color(0xFFFFAA85),
          Color(0xFFEF9E9A),
          Color(0xFF536F9B),
          Color(0xFF243B60),
        ],
        stops: [0.0, 0.23, 0.45, 0.72, 1.0],
      );
    }

    if (_isEvening(time)) {
      return const LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [
          Color(0xFFFFAD76),
          Color(0xFFFF906F),
          Color(0xFFE9848C),
          Color(0xFF625A88),
          Color(0xFF24304F),
        ],
        stops: [0.0, 0.25, 0.48, 0.76, 1.0],
      );
    }

    if (_isRainy(description)) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF526D85),
          Color(0xFF304B68),
          Color(0xFF172B46),
          Color(0xFF101D35),
        ],
      );
    }

    if (_isCloudy(description)) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF76B8E1),
          Color(0xFF5197CC),
          Color(0xFF326FA7),
          Color(0xFF1D456F),
        ],
      );
    }

    return const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF72C7F4),
        Color(0xFF48A9E5),
        Color(0xFF3287C7),
        Color(0xFF245D96),
      ],
    );
  }

  Widget _skyDecoration(DateTime time, String description) {
    final night = _isNight(time);
    final rainy = _isRainy(description);
    final cloudy = _isCloudy(description);

    return Positioned.fill(
      child: IgnorePointer(
        child: ClipRect(
          child: Stack(
            children: [
              if (night) ...[
                const Positioned(
                  top: 85,
                  right: 42,
                  child: Icon(
                    Icons.nightlight_round,
                    color: Color(0xFFFFF0C4),
                    size: 43,
                  ),
                ),
                ...[
                  const Offset(32, 94),
                  const Offset(91, 145),
                  const Offset(300, 112),
                  const Offset(255, 62),
                  const Offset(330, 200),
                  const Offset(48, 230),
                  const Offset(270, 255),
                  const Offset(140, 75),
                  const Offset(190, 185),
                ].map(
                  (point) => Positioned(
                    left: point.dx,
                    top: point.dy,
                    child: Container(
                      width: 3,
                      height: 3,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ],
              if (!night && !rainy && !cloudy)
                Positioned(
                  top: _isMorning(time) ? 112 : 76,
                  left: _isMorning(time) ? 28 : null,
                  right: _isMorning(time) ? null : 28,
                  child: Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      color: _isEvening(time)
                          ? const Color(0xFFFF9A5A)
                          : const Color(0xFFFFD34E),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.35),
                          blurRadius: 38,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ),
              if (!night && !rainy && cloudy)
                Positioned(
                  top: _isMorning(time) ? 115 : 82,
                  left: _isMorning(time) ? 30 : null,
                  right: _isMorning(time) ? null : 35,
                  child: Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD98B).withOpacity(0.65),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              if (cloudy || rainy) ...[
                Positioned(
                  top: 75,
                  right: 18,
                  child: Icon(
                    Icons.cloud,
                    size: 110,
                    color: Colors.white.withOpacity(0.23),
                  ),
                ),
                Positioned(
                  top: 123,
                  left: 8,
                  child: Icon(
                    Icons.cloud,
                    size: 78,
                    color: Colors.white.withOpacity(0.18),
                  ),
                ),
                Positioned(
                  top: 170,
                  right: 80,
                  child: Icon(
                    Icons.cloud,
                    size: 70,
                    color: Colors.white.withOpacity(0.12),
                  ),
                ),
              ],
              if (rainy) ...[
                ...[
                  const Offset(55, 210),
                  const Offset(105, 255),
                  const Offset(175, 215),
                  const Offset(235, 265),
                  const Offset(310, 220),
                  const Offset(145, 320),
                  const Offset(280, 340),
                  const Offset(35, 350),
                ].map(
                  (point) => Positioned(
                    left: point.dx,
                    top: point.dy,
                    child: Transform.rotate(
                      angle: 0.25,
                      child: Icon(
                        Icons.water_drop,
                        size: 13,
                        color: Colors.lightBlueAccent.withOpacity(0.45),
                      ),
                    ),
                  ),
                ),
              ],
              Positioned(
                top: 175,
                left: -70,
                child: Container(
                  width: 230,
                  height: 230,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(
                      night ? 0.025 : 0.06,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  LinearGradient _forecastGradient(WeatherForecast forecast) {
    final date = forecast.dateTime?.toLocal() ?? DateTime.now();

    if (_isNight(date)) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF25264F),
          Color(0xFF1B2549),
          Color(0xFF111D3B),
          Color(0xFF080F24),
        ],
      );
    }

    if (_isMorning(date)) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFFC58B),
          Color(0xFFFFAA85),
          Color(0xFFEF9E9A),
          Color(0xFF536F9B),
          Color(0xFF243B60),
        ],
        stops: [0.0, 0.23, 0.45, 0.72, 1.0],
      );
    }

    if (_isEvening(date)) {
      return const LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [
          Color(0xFFFFAD76),
          Color(0xFFFF906F),
          Color(0xFFE9848C),
          Color(0xFF625A88),
          Color(0xFF24304F),
        ],
        stops: [0.0, 0.25, 0.48, 0.76, 1.0],
      );
    }

    if (_isRainy(forecast.description)) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF526D85),
          Color(0xFF304B68),
          Color(0xFF172B46),
          Color(0xFF101D35),
        ],
      );
    }

    if (_isCloudy(forecast.description)) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF76B8E1),
          Color(0xFF5197CC),
          Color(0xFF326FA7),
          Color(0xFF1D456F),
        ],
      );
    }

    return const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF72C7F4),
        Color(0xFF48A9E5),
        Color(0xFF3287C7),
        Color(0xFF245D96),
      ],
    );
  }

  Widget _glassCard({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(16),
  }) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withOpacity(0.16),
        ),
      ),
      child: child,
    );
  }

  Widget _forecastItem(WeatherForecast forecast) {
    final gradient = _forecastGradient(forecast);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 13,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 55,
              child: Text(
                _timeLabel(forecast.dateTime),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 38,
              child: Text(
                _weatherIcon(forecast.description),
                style: const TextStyle(fontSize: 25),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                forecast.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${forecast.temperature.round()}°',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _daySection(
    DateTime date,
    List<WeatherForecast> forecasts,
    bool isToday,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12, left: 2),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    isToday ? 'Hari ini' : _dayName(date),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
                Text(
                  _dateLabel(date),
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          _glassCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: forecasts.map(_forecastItem).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _errorView(Object error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              color: Colors.white70,
              size: 56,
            ),
            const SizedBox(height: 16),
            const Text(
              'Prakiraan belum dapat dimuat',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$error',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _refreshWeather,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba lagi'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C1930),
      body: FutureBuilder<WeatherResponse>(
        future: _weatherFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    'Mengambil prakiraan BMKG...',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            return _errorView(snapshot.error!);
          }

          final data = snapshot.data;

          if (data == null || data.forecasts.isEmpty) {
            return const Center(
              child: Text(
                'Data prakiraan belum tersedia.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final now = DateTime.now();

          final forecasts = data.forecasts
              .where((forecast) => forecast.dateTime != null)
              .toList()
            ..sort(
              (a, b) => a.dateTime!.compareTo(b.dateTime!),
            );

          // Ambil prakiraan yang paling dekat dengan waktu sekarang.
          final currentForecast = forecasts.isEmpty
              ? null
              : forecasts.lastWhere(
                  (forecast) => !forecast.dateTime!.toLocal().isAfter(now),
                  orElse: () => forecasts.first,
                );

          final currentDescription = currentForecast?.description ?? '';

          // Ambil prakiraan yang waktunya belum berlalu.
          final upcomingForecasts = forecasts.where((forecast) {
            return !forecast.dateTime!.toLocal().isBefore(now);
          }).toList();

          // Cari maksimal tiga tanggal prakiraan terdekat.
          final Set<String> selectedDates = {};

          for (final forecast in upcomingForecasts) {
            final date = forecast.dateTime!.toLocal();
            final key = _dateKey(date);

            selectedDates.add(key);

            if (selectedDates.length == 3) {
              break;
            }
          }

          // Kelompokkan data berdasarkan tiga tanggal tersebut.
          final Map<String, List<WeatherForecast>> groupedForecasts = {};

          for (final forecast in upcomingForecasts) {
            final date = forecast.dateTime!.toLocal();
            final key = _dateKey(date);

            if (!selectedDates.contains(key)) {
              continue;
            }

            groupedForecasts.putIfAbsent(key, () => []);
            groupedForecasts[key]!.add(forecast);
          }

          return Container(
            decoration: BoxDecoration(
              gradient: _pageBackground(now, currentDescription),
            ),
            child: Stack(
              children: [
                _skyDecoration(now, currentDescription),
                RefreshIndicator(
                  color: const Color(0xFFB7DDFB),
                  backgroundColor: const Color(0xFF192B49),
                  onRefresh: _refreshWeather,
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverAppBar(
                        pinned: true,
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        surfaceTintColor: Colors.transparent,
                        title: const Text(
                          'Prakiraan Cuaca',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            letterSpacing: -0.4,
                          ),
                        ),
                        actions: [
                          IconButton(
                            tooltip: 'Muat ulang prakiraan',
                            onPressed: _refreshWeather,
                            icon: const Icon(Icons.refresh_rounded),
                          ),
                        ],
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.city,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 29,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.7,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                data.village,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.78),
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'Prakiraan 3 Hari',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 23,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Perkiraan kondisi cuaca berdasarkan data BMKG',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.75),
                                  fontSize: 12,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 24),
                              if (groupedForecasts.isEmpty)
                                _glassCard(
                                  child: const Text(
                                    'Belum ada data prakiraan untuk tiga hari ini dari BMKG.',
                                    style: TextStyle(
                                      color: Colors.white,
                                      height: 1.5,
                                    ),
                                  ),
                                )
                              else
                                ...groupedForecasts.entries.map((entry) {
                                  final dateParts = entry.key.split('-');

                                  final date = DateTime(
                                    int.parse(dateParts[0]),
                                    int.parse(dateParts[1]),
                                    int.parse(dateParts[2]),
                                  );

                                  return _daySection(
                                    date,
                                    entry.value,
                                    date.year == DateTime.now().year &&
                                        date.month == DateTime.now().month &&
                                        date.day == DateTime.now().day,
                                  );
                                }),
                              const SizedBox(height: 8),
                              Container(
                                height: 1,
                                color: Colors.white.withOpacity(0.15),
                              ),
                              const SizedBox(height: 14),
                              Center(
                                child: Column(
                                  children: [
                                    Text(
                                      'Sumber data: BMKG',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.85),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      'Prakiraan cuaca untuk wilayah ${data.city}',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.65),
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 30),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
