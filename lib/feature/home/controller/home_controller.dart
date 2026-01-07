import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:mullak_app/core/const/app_images.dart';

class HomeController extends GetxController {
  // Reactive ticket counts
  final RxInt complianTickets = 10.obs;
  final RxInt maintainanceTickets = 4.obs;
  final RxInt residentsTickets = 16.obs;

  // Grid items
  final List<String> textList = [
    "Complaints",
    "Maintenance",
    "Community Posts",
    "Residents",
  ];

  final List<String> imgList = [
    AppImages.register,
    AppImages.tools,
    AppImages.post,
    AppImages.cv,
  ];

  // Map labels to ticket counters for easy access
  late final Map<String, RxInt> ticketMap;

  @override
  void onInit() {
    super.onInit();
    ticketMap = {
      "Complaints": complianTickets,
      "Maintenance": maintainanceTickets,
      "Residents": residentsTickets,
      // "Community Posts" intentionally not included, so it won't show
    };
  }
}
