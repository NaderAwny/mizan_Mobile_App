import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mizan/app/utils/constants.dart';
import 'package:mizan/data/response/assistant_responses/assistant_responses.dart';
import 'package:mizan/data/response/auth_session_responses/auth_session_responses.dart';
import 'package:mizan/data/response/base_responses/base_responses.dart';
import 'package:mizan/data/response/contact_responses/contact_responses.dart';
import 'package:mizan/data/response/get_list_transaction_responses/get_list_transaction_responses.dart';
import 'package:mizan/data/response/get_profile_responses/get_profile_responses.dart';
import 'package:mizan/data/response/installments_dashboard_responses/installments_dashboard_responses.dart';
import 'package:mizan/data/response/installments_history_responses/installments_history_responses.dart';
import 'package:mizan/data/response/register_responses/register_responses.dart';
import 'package:mizan/data/response/imported_payments_responses/imported_payments_responses.dart';
import 'package:mizan/data/response/reminders_responses/reminders_responses.dart';
import 'package:mizan/data/response/notifications_responses/notifications_responses.dart';
import 'package:mizan/data/response/pay_installment_responses/pay_installment_responses.dart';
import 'package:mizan/data/response/statistics_response/statistic_response.dart';
import 'package:mizan/data/response/transaction_by_id_responses/transaction_by_id_responses.dart';
import 'package:mizan/data/response/transaction_responses/transaction_responses.dart';
import 'package:mizan/data/response/voice_notes_response/voice_notes_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part "app_api.g.dart";

@RestApi(baseUrl: Constants.baseUrl)
abstract class AppServiceClient {
  factory AppServiceClient(Dio dio, {String baseUrl}) = _AppServiceClient;

  // register وsend-otp — يستخدمون @Field (الطريقة الأصلية في المشروع)
  @POST("/api/auth/register")
  Future<RegisterDataResponse> register(
    @Field('email') String email,
    @Field('firstName') String firstName,
    @Field('lastName') String lastName,
  );

  @POST("/api/auth/send-otp")
  Future<RegisterDataResponse> sendOtp(@Field('email') String email);

  // العمليات الجديدة — @Body() Map (نمط AuthRemoteDataSource)
  @POST("/api/auth/verify-otp")
  Future<AuthSessionResponse> verifyOtp(@Body() Map<String, dynamic> body);

  @POST("/api/auth/select-user-type")
  Future<AuthSessionResponse> selectUserType(@Body() Map<String, dynamic> body);

  @POST("/api/auth/logout")
  Future<BaseResponse> logout(@Body() Map<String, dynamic> body);

  // ======================== Devices Endpoints ========================
  @POST("/api/devices/register")
  Future<BaseResponse> registerDevice(@Body() Map<String, dynamic> body);

  @POST("/api/devices/unregister")
  Future<BaseResponse> unregisterDevice(@Body() Map<String, dynamic> body);

  // ======================== Contacts Endpoints ========================
  @POST("/api/contacts")
  Future<ContactResponse> createContact(
    @Field('name') String name,
    @Field('phoneNumber') String phoneNumber,
    @Field('notes') String? notes,
  );
  @GET("/api/contacts")
  Future<ContactsPageResponse> getContacts(
    @Query("page") int page,
    @Query("pageSize") int pageSize,
    @Query("search") String? search,
  );

  // VIP endpoint placed before {id} to avoid collision
  @GET("/api/contacts/vip")
  Future<ContactsPageResponse> getVipContacts(
    @Query("page") int page,
    @Query("pageSize") int pageSize,
  );

  @GET("/api/contacts/{id}")
  Future<ContactResponse> getContactById(@Path("id") String id);

  @PATCH("/api/contacts/{id}/toggle-vip")
  Future<ContactResponse> toggleVip(@Path("id") String id);

  /// PATCH /api/contacts/{id}/whatsapp-opt-in — موافقة العميل على رسايل واتساب
  @PATCH("/api/contacts/{id}/whatsapp-opt-in")
  Future<ContactResponse> setWhatsAppOptIn(
    @Path("id") String id,
    @Body() Map<String, dynamic> body,
  );

  @GET("/api/contacts/{id}/transactions")
  Future<ContactProfileResponse> getContactProfile(@Path("id") String id);

  @PUT("/api/contacts/{id}")
  Future<ContactResponse> updateContact(
    @Path("id") String id,
    @Field('name') String name,
    @Field('phoneNumber') String phoneNumber,
    @Field('notes') String notes,
    @Field('isVip') bool isVip,
    @Field('contactEmail') String? contactEmail,
  );

  @DELETE("/api/contacts/{id}")
  Future<void> deleteContact(@Path("id") String id);

  // ======================== Profile Endpoints ========================
  @GET("/api/users/profile")
  Future<GetProfileDataResponse> getProfile();

  // ======================== Transactions Endpoints ========================
  @POST("/api/transactions")
  Future<TransactionResponse> createTransaction(
    @Body() Map<String, dynamic> body,
  );
  // ======================== get Transactions Endpoints ========================
  @GET("/api/transactions")
  Future<GetListTransactionsResponse> getTransactions(
    @Query("page") int page,
    @Query("pageSize") int pageSize,
    @Query("contactId") String? contactId,
    @Query("type") String? type,
    @Query("dateFrom") String? dateFrom,
    @Query("dateTo") String? dateTo,
  );

  // ======================== get Transaction By Id Endpoint ========================
  @GET("/api/transactions/{id}")
  Future<TransactionResponseById> getTransactionById(@Path("id") String id);
  //Delete transaction
  @DELETE("/api/transactions/{transaction_id}")
  // ignore: non_constant_identifier_names
  Future<void> deleteTransaction(@Path("transaction_id") String transaction_id);

  // ======================== Installments Endpoints ========================
  /// POST /api/installments/{id}/pay — تسجيل سداد قسط
  @POST("/api/installments/{id}/pay")
  Future<PayInstallmentResponse> payInstallment(@Path("id") String id);

  // ======================== Statistics Endpoints ========================
  @GET("/api/statistics/summary")
  Future<StatisticsResponse> getStatistics();

  @GET("/api/statistics/daily")
  Future<StatisticsResponse> getDailyStatistics(@Query("date") String date);

  @GET("/api/statistics/monthly")
  Future<StatisticsResponse> getMonthlyStatistics(
    @Query("year") String year,
    @Query("month") String month,
  );
  // ======================== Voice Notes Endpoints ========================
  @POST("/api/voice-notes")
  @MultiPart()
  Future<VoiceNoteResponse> createVoiceNote(
    @Part(name: 'audioFile') File audioFile,
    @Part(name: 'operationType') String operationType,
    @Part(name: 'amount') String amount,
    @Part(name: 'operationDate') String operationDate,
    @Part(name: 'contactId') String? contactId,
    @Part(name: 'partyName') String? partyName,
    @Part(name: 'notes') String? notes,
  );

  @GET("/api/voice-notes")
  Future<VoiceNotesPageResponse> getVoiceNotes(
    @Query("page") int page,
    @Query("pageSize") int pageSize,
  );

  @GET("/api/voice-notes/summary")
  Future<VoiceNoteSummaryResponse> getVoiceNotesSummary(
    @Query("period") String period,
    @Query("from") String? from,
    @Query("to") String? to,
  );

  @GET("/api/voice-notes/{id}")
  Future<VoiceNoteResponse> getVoiceNoteById(@Path("id") String id);
  //Delete voice note
  @DELETE("/api/voice-notes/{voice_note_id}")
  // ignore: non_constant_identifier_names
  Future<void> deleteVoiceNote(@Path("voice_note_id") String voice_note_id);

  /// GET /api/installments/dashboard — لوحة متابعة الأقساط والديون
  @GET("/api/installments/dashboard")
  Future<InstallmentsDashboardResponse> getInstallmentsDashboard();

  /// GET /api/installments/history — سجل الأقساط (تايم لاين + فلترة)
  @GET("/api/installments/history")
  Future<InstallmentsHistoryResponse> getInstallmentsHistory(
    @Query("status") String status,
    @Query("page") int page,
    @Query("pageSize") int pageSize,
  );

  // ======================== Notifications Endpoints ========================
  /// GET /api/notifications — قائمة الإشعارات
  @GET("/api/notifications")
  Future<NotificationsPageResponse> getNotifications(
    @Query("page") int page,
    @Query("pageSize") int pageSize,
    @Query("unreadOnly") bool unreadOnly,
  );

  /// PATCH /api/notifications/read-all — تعليم الكل كمقروء
  @PATCH("/api/notifications/read-all")
  Future<BaseResponse> markAllNotificationsRead();

  /// PATCH /api/notifications/{id}/read — تعليم إشعار كمقروء
  @PATCH("/api/notifications/{id}/read")
  Future<void> markNotificationRead(@Path("id") String id);

  /// POST /api/notifications/run-reminders-scan — تشغيل فحص التذكيرات
  @POST("/api/notifications/run-reminders-scan")
  Future<RunRemindersScanResponse> runRemindersScan();

  // ======================== Assistant Endpoints (يا ميزان) ========================
  /// POST /api/assistant/sessions — بدء جلسة مساعد جديدة
  @POST("/api/assistant/sessions")
  Future<AssistantSessionResponse> startAssistantSession();

  /// POST /api/assistant/command — إرسال أمر نصي للمساعد
  @POST("/api/assistant/command")
  Future<AssistantCommandResponse> sendAssistantCommand(
    @Body() Map<String, dynamic> body,
  );

  /// POST /api/assistant/sessions/{sessionId}/actions/{actionId}/confirm — تأكيد عملية معلقة
  @POST("/api/assistant/sessions/{sessionId}/actions/{actionId}/confirm")
  Future<AssistantCommandResponse> confirmAssistantAction(
    @Path("sessionId") String sessionId,
    @Path("actionId") String actionId,
  );

  /// POST /api/assistant/sessions/{sessionId}/actions/{actionId}/cancel — إلغاء عملية معلقة
  @POST("/api/assistant/sessions/{sessionId}/actions/{actionId}/cancel")
  Future<AssistantCommandResponse> cancelAssistantAction(
    @Path("sessionId") String sessionId,
    @Path("actionId") String actionId,
  );

  /// DELETE /api/assistant/sessions/{sessionId} — إنهاء جلسة المساعد
  @DELETE("/api/assistant/sessions/{sessionId}")
  Future<BaseResponse> endAssistantSession(@Path("sessionId") String sessionId);

  // ======================== Reminders Endpoints (تذكيرات واتساب) =======================
  /// GET /api/reminders/queue/today — قائمة تذكيرات النهاردة
  @GET("/api/reminders/queue/today")
  Future<RemindersQueueResponse> getTodayRemindersQueue();

  /// POST /api/reminders/{id}/mark-sent — تسجيل إرسال التذكير
  @POST("/api/reminders/{id}/mark-sent")
  Future<BaseResponse> markReminderSent(@Path("id") String id);

  /// POST /api/reminders/{id}/skip — تخطي التذكير
  @POST("/api/reminders/{id}/skip")
  Future<BaseResponse> skipReminder(
    @Path("id") String id,
    @Body() Map<String, dynamic> body,
  );

  /// GET /api/reports/results — تقرير نتيجة ميزان
  @GET("/api/reports/results")
  Future<ResultsReportResponse> getResultsReport(
    @Query("period") String period,
  );

  /// GET /api/reminders/settings — وضع إرسال التذكيرات وحالة التفعيل
  @GET("/api/reminders/settings")
  Future<ReminderSettingsResponse> getReminderSettings();

  /// GET /api/reports/results/monthly — تقرير النتيجة الشهري
  @GET("/api/reports/results/monthly")
  Future<MonthlyResultsReportResponse> getMonthlyResultsReport(
    @Query("year") int year,
    @Query("month") int month,
  );

  // ======================== Imported Payments Endpoints ========================
  /// POST /api/imported-payments — عملية مستخرجة من إشعار محفظة/بنك
  @POST("/api/imported-payments")
  Future<BaseResponse> createImportedPayment(
    @Body() Map<String, dynamic> body,
  );

  /// GET /api/imported-payments?status=pending — عمليات وصلت
  @GET("/api/imported-payments")
  Future<ImportedPaymentsResponse> getImportedPayments(
    @Query("status") String status,
  );

  /// POST /api/imported-payments/{id}/confirm — تأكيد وربط بعميل/قسط
  @POST("/api/imported-payments/{id}/confirm")
  Future<BaseResponse> confirmImportedPayment(
    @Path("id") String id,
    @Body() Map<String, dynamic> body,
  );

  /// POST /api/imported-payments/{id}/ignore — تجاهل العملية
  @POST("/api/imported-payments/{id}/ignore")
  Future<BaseResponse> ignoreImportedPayment(
    @Path("id") String id,
    @Body() Map<String, dynamic> body,
  );
}
