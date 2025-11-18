import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../constants/theme/app_colors.dart';
import '../../../constants/theme/app_dimensions.dart';
import '../../../constants/theme/app_style.dart';
import '../controllers/set_url_port_controller.dart';

class SetUrlPortScreen extends GetView<SetUrlPortController> {
  const SetUrlPortScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fullUrl =
        controller.url.value.isNotEmpty &&
            controller.port.value > 0 &&
            controller.endpoint.value.isNotEmpty
        ? 'https://${controller.url.value}:${controller.port.value}${controller.endpoint.value}'
        : 'https://[Configuration Missing]';
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'set_url_port'.tr,
          style: AppStyle.gTEestiProDisplayMedium.copyWith(
            color: AppColors.black,
          ),
        ),
        elevation: 1,
        backgroundColor: AppColors.yellow,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.large),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- URL Field ---
              Text('URL Address', style: AppStyle.gTEestiProDisplayMedium),
              SizedBox(height: AppSpacing.small),
              TextFormField(
                controller: controller.urlController,
                keyboardType: TextInputType.url,
                decoration: _inputDecoration(
                  'e.g. 192.168.1.100 or api.example.com',
                ),
                onChanged: controller.updateUrl,
                validator: (value) {
                  // 2. Add Validator
                  if (value == null || value.trim().isEmpty) {
                    return 'url_is_required'.tr;
                  }
                  return null;
                },
              ),
              SizedBox(height: AppSpacing.medium),

              // --- Port Field ---
              Text('Port', style: AppStyle.gTEestiProDisplayMedium),
              SizedBox(height: AppSpacing.small),
              TextFormField(
                controller: controller.portController,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration('e.g. 8080'),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: controller.updatePort,
                validator: (value) {
                  // 3. Ensure Port is not empty/null
                  if (value == null || value.trim().isEmpty) {
                    return 'port_is_required'.tr;
                  }
                  return null;
                },
              ),
              SizedBox(height: AppSpacing.medium),

              // --- Endpoint ---
              Text('Endpoint', style: AppStyle.gTEestiProDisplayMedium),
              SizedBox(height: AppSpacing.small),
              TextFormField(
                controller: controller.endpointController,
                keyboardType: TextInputType.text,
                decoration: _inputDecoration('e.g. /api/v1/endpoint'),
                onChanged: controller.updatePort,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'endpoint_is_required'.tr;
                  }
                  return null;
                },
              ),
              SizedBox(height: AppSpacing.medium),

              Text('Access Key', style: AppStyle.gTEestiProDisplayMedium),

              SizedBox(height: AppSpacing.small),
              TextFormField(
                controller: controller.accessKeyController,
                keyboardType: TextInputType.text,
                decoration: _inputDecoration(
                  'e.g. eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL2FkbWluaG9vbi5vbmxpbmUvYXBpL3YxL2F1dGgvcmVmcmVzaCIsImlhdCI6MTc0Njg1ODExNCwiZXhwIjoxNzQ2OTQ1NzU5LCJuYmYiOjE3NDY4NTkzNTksImp0aSI6InA1ZmJkQXhybDhEamwyYjMiLCJzdWIiOiIyMTYiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.n41b5iHoZnqL465QlVy4E5My82TxMdak1OE5n8FudTw',
                ),
                onChanged: controller.updateAccessKey,
              ),
              SizedBox(height: AppSpacing.extraLarge),

              // --- Save Button ---
              ElevatedButton(
                onPressed: controller.saveSettings,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.darkGreen,
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.medium),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppBorders.radiusMedium,
                    ),
                  ),
                ),
                child: Text(
                  'save_settings'.tr,
                  style: AppStyle.gTEestiProDisplayMedium.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.large),

              // --- Display Current Settings (for verification) ---
              // Obx(() {
              //   // ⚠️ Check if any configuration is missing/empty
              //   if (!controller.isConfigComplete.value) {
              //     // If the configuration is incomplete, display the full config string
              //     return Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Text(
              //           '${'current_settings'.tr}:',
              //           style: AppStyle.gTEestiProDisplayMedium,
              //         ),
              //         Text(
              //           '${controller.url.value}:${controller.port.value}${controller.endpoint.value}',
              //           style: AppStyle.gTEestiProDisplayRegular.copyWith(
              //             // Use a prominent color like red or yellow to indicate an issue
              //             color: AppColors.red,
              //             fontWeight: FontWeight.bold,
              //           ),
              //         ),
              //       ],
              //     );
              //   } else {
              //     // If the configuration is complete, hide the string
              //     return const SizedBox.shrink();
              //   }
              // }),
              // Obx(
              //   () => Text(
              //     'Port: ${controller.port.value}',
              //     style: AppStyle.gTEestiProDisplayRegular.copyWith(
              //       color: AppColors.grey,
              //     ),
              //   ),
              // ),
              // Obx(
              //   () => Text(
              //     'Endpoint: ${controller.endpoint.value}',
              //     style: AppStyle.gTEestiProDisplayRegular.copyWith(
              //       color: AppColors.grey,
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

InputDecoration _inputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: AppStyle.gTEestiProDisplayRegular.copyWith(
      color: AppColors.grey,
    ),
    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.medium,
      vertical: AppSpacing.small,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppBorders.radiusSmall),
      borderSide: BorderSide(color: AppColors.grey, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppBorders.radiusSmall),
      borderSide: const BorderSide(color: AppColors.darkGreen, width: 2),
    ),
    filled: true,
    fillColor: AppColors.offWhite,
  );
}
