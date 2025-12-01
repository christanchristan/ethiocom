import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shopping_store/features/authentication/controllers/signup/signup_controller.dart';
import 'package:shopping_store/features/authentication/screens/signup/widgets/terms_conditions_checkbox.dart';
import 'package:shopping_store/utils/validators/validation.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';

class HkSignUpForm extends StatelessWidget {
  const HkSignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    return Form(
      key: controller.signupFormKey,
      child: Column(
        children: [
          /// First & Last Name
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.firstName,
                  validator: (value) => HkValidator.validateEmptyText('First name', value),
                  decoration: const InputDecoration(
                    labelText: HkTexts.firstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              const SizedBox(width: HkSizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  controller: controller.lastName,
                  validator: (value) => HkValidator.validateEmptyText('Last name', value),
                  decoration: const InputDecoration(
                    labelText: HkTexts.lastName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: HkSizes.spaceBtwInputFields),

          /// Username
          TextFormField(
            controller: controller.username,
            validator: (value) => HkValidator.validateEmptyText('Username', value),
            decoration: const InputDecoration(
              labelText: HkTexts.username,
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwInputFields),

          /// Email
          TextFormField(
            controller: controller.email,
            validator: (value) => HkValidator.validateEmail(value),
            decoration: const InputDecoration(
              labelText: HkTexts.email,
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwInputFields),

          /// Phone Number
          TextFormField(
            controller: controller.phoneNumber,
            validator: (value) => HkValidator.validatePhoneNumber(value),
            decoration: const InputDecoration(
              labelText: HkTexts.phoneNo,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwInputFields),

          /// Bio
          TextFormField(
            controller: controller.bio,
            decoration: const InputDecoration(
              labelText: 'Bio',
              prefixIcon: Icon(Iconsax.note_text),
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwInputFields),

          /// State
          TextFormField(
            controller: controller.state,
            decoration: const InputDecoration(
              labelText: 'State',
              prefixIcon: Icon(Iconsax.location),
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwInputFields),

          /// Country
          TextFormField(
            controller: controller.country,
            decoration: const InputDecoration(
              labelText: 'Country',
              prefixIcon: Icon(Iconsax.global),
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwInputFields),

          /// Password
          Obx(
            () => TextFormField(
              controller: controller.password,
              validator: (value) => HkValidator.validatePassword(value),
              obscureText: controller.hidePassword.value,
              decoration: InputDecoration(
                labelText: HkTexts.password,
                prefixIcon: const Icon(Iconsax.password_check),
                suffixIcon: IconButton(
                  onPressed: () =>
                      controller.hidePassword.value = !controller.hidePassword.value,
                  icon: Icon(controller.hidePassword.value
                      ? Iconsax.eye_slash
                      : Iconsax.eye),
                ),
              ),
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwInputFields),

          /// Confirm Password
          Obx(
            () => TextFormField(
              controller: controller.password2,
              validator: (value) => value != controller.password.text
                  ? 'Passwords do not match'
                  : null,
              obscureText: controller.hidePassword.value,
              decoration: const InputDecoration(
                labelText: 'Confirm Password',
                prefixIcon: Icon(Iconsax.password_check),
              ),
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwSections),

          /// Terms & Conditions Checkbox
          const HkTermsAndConditionCheckbox(),
          const SizedBox(height: HkSizes.spaceBtwSections),

          /// SignUp Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => controller.signup(),
              child: const Text(HkTexts.createAccount),
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwSections),
        ],
      ),
    );
  }
}
