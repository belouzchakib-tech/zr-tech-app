import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

void showPrivacyPolicyDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (ctx) => Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'سياسة الخصوصية',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const SingleChildScrollView(
          child: Text(
            'نحترم خصوصيتك ونلتزم بحماية بياناتك الشخصية.\n\n'
            '• البيانات التي نجمعها: الاسم، اسم المتجر، الولاية، العنوان، رقم الهاتف، البريد الإلكتروني، تفاصيل الطلبات، المنتجات المفضلة، الملاحظات الشخصية، والتعليقات التي تنشرها (ظاهرة للعموم) والإعجابات والبلاغات.\n\n'
            '• كيفية استخدام البيانات: تُستخدم هذه المعلومات فقط لإنشاء الحساب وتفعيله، معالجة الطلبات، حساب تكلفة التوصيل، والتواصل معك بخصوص طلباتك.\n\n'
            '• مشاركة البيانات: لا نقوم ببيع أو مشاركة بياناتك مع أي أطراف خارجية لأغراض تسويقية.\n\n'
            '• حذف الحساب والبيانات: يمكنك حذف حسابك وبيانات ملفك الشخصي نهائياً في أي وقت من خلال صفحة الملف الشخصي داخل التطبيق. يُحتفظ بسجل الطلبات وكشف الحساب لأغراض المحاسبة، وتبقى التعليقات المنشورة ظاهرة لأنها غير مرتبطة بالحساب، ويمكن حذف ذلك بطلب عبر البريد الإلكتروني betzerrouki61@gmail.com.',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13.5,
              height: 1.65,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'إغلاق',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
