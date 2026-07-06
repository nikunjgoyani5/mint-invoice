import '../../../../exports.dart';
import '../controllers/pin_page_controller.dart';

class PinNumberPad extends StatelessWidget {
  PinNumberPad({super.key});

  final PinController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          numberColumn(['1', '4', '7', 'Cancel']),
          numberColumn(['2', '5', '8', '0']),
          numberColumn(['3', '6', '9', 'Continue']),
        ],
      ),
    );
  }

  Widget numberColumn(List<String> numbers) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers.map((number) {
        return TextButton(
          onPressed: () {
            if (number == 'Cancel') {
              controller.onCancelPress();
            } else if (number == 'Continue') {
              controller.onContinuePress();
            } else {
              controller.onNumberPress(number);
            }
          },
          child: Text(
            number,
            style: TextStyles.semiBold(
              (number == 'Continue' || number == 'Cancel') ? 20.sp : 24.sp,
              fontColor: (number != 'Continue')
                  ? AppColors.blueShade2nd
                  : (controller.enteredPin.length < 4)
                      ? AppColors().dynamicThemeColor.withOpacity(0.5)
                      : AppColors().dynamicThemeColor,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class SplashPinPad extends StatelessWidget {
  SplashPinPad({super.key});

  final PinController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          numberColumn(['1', '4', '7', '']),
          numberColumn(['2', '5', '8', '0']),
          numberColumn(['3', '6', '9', const Icon(Icons.backspace_outlined)]),
        ],
      ),
    );
  }

  Widget numberColumn(List numbers) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers.map((number) {
        return (number is Icon)
            ? IconButton(
                onPressed: () {
                  controller.onDeletePress();
                },
                icon: number,
              )
            : TextButton(
                onPressed: (number == '')
                    ? null
                    : () {
                        controller.onNumberTap(number);
                      },
                child: Text(
                  number,
                  style: TextStyles.semiBold(
                    24.sp,
                    fontColor: AppColors.blueShade2nd,
                  ),
                ),
              );
      }).toList(),
    );
  }
}
