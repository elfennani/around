import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @not_signed_in.
  ///
  /// In en, this message translates to:
  /// **'You are not signed in'**
  String get not_signed_in;

  /// No description provided for @sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get sign_in;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @email_required.
  ///
  /// In en, this message translates to:
  /// **'E-mail is required'**
  String get email_required;

  /// No description provided for @email_invalid.
  ///
  /// In en, this message translates to:
  /// **'E-mail is invalid'**
  String get email_invalid;

  /// No description provided for @password_required.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get password_required;

  /// No description provided for @login_successful.
  ///
  /// In en, this message translates to:
  /// **'Logged in successfully'**
  String get login_successful;

  /// No description provided for @login_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_screen_title;

  /// No description provided for @login_screen_description.
  ///
  /// In en, this message translates to:
  /// **'Enter you credentials to access your acccount'**
  String get login_screen_description;

  /// No description provided for @email_label.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get email_label;

  /// No description provided for @password_label.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password_label;

  /// No description provided for @sign_in_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to sign in'**
  String get sign_in_failed;

  /// No description provided for @password_field_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get password_field_placeholder;

  /// No description provided for @not_registered.
  ///
  /// In en, this message translates to:
  /// **'Not registered?'**
  String get not_registered;

  /// No description provided for @sign_up_button_label.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get sign_up_button_label;

  /// No description provided for @names_required.
  ///
  /// In en, this message translates to:
  /// **'First and last name are required'**
  String get names_required;

  /// No description provided for @password_short.
  ///
  /// In en, this message translates to:
  /// **'Password must at least be 8 characters long'**
  String get password_short;

  /// No description provided for @password_not_matching.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get password_not_matching;

  /// No description provided for @sign_up_successful.
  ///
  /// In en, this message translates to:
  /// **'Signed up successfully'**
  String get sign_up_successful;

  /// No description provided for @signup_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signup_screen_title;

  /// No description provided for @signup_screen_description.
  ///
  /// In en, this message translates to:
  /// **'Enter your information to create a new account'**
  String get signup_screen_description;

  /// No description provided for @first_name_label.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get first_name_label;

  /// No description provided for @last_name_label.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get last_name_label;

  /// No description provided for @repeat_password_label.
  ///
  /// In en, this message translates to:
  /// **'Repeat Password'**
  String get repeat_password_label;

  /// No description provided for @repeat_password_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Repeat your password'**
  String get repeat_password_placeholder;

  /// No description provided for @signup_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to sign up'**
  String get signup_failed;

  /// No description provided for @already_registered.
  ///
  /// In en, this message translates to:
  /// **'Already registered?'**
  String get already_registered;

  /// No description provided for @in_24_hours.
  ///
  /// In en, this message translates to:
  /// **'In 24 hours'**
  String get in_24_hours;

  /// No description provided for @in_7_days.
  ///
  /// In en, this message translates to:
  /// **'In 7 days'**
  String get in_7_days;

  /// No description provided for @in_next_month.
  ///
  /// In en, this message translates to:
  /// **'In the next month'**
  String get in_next_month;

  /// No description provided for @all_time.
  ///
  /// In en, this message translates to:
  /// **'All Upcoming'**
  String get all_time;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @category_label.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category_label;

  /// No description provided for @remove_category_filter.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove_category_filter;

  /// No description provided for @free_events_label.
  ///
  /// In en, this message translates to:
  /// **'Free events only'**
  String get free_events_label;

  /// No description provided for @confirm_filters.
  ///
  /// In en, this message translates to:
  /// **'Confirm Filters'**
  String get confirm_filters;

  /// No description provided for @city_label.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city_label;

  /// No description provided for @morocco_label.
  ///
  /// In en, this message translates to:
  /// **'Morocco'**
  String get morocco_label;

  /// No description provided for @events_loading_error.
  ///
  /// In en, this message translates to:
  /// **'Error loading events'**
  String get events_loading_error;

  /// No description provided for @time_range.
  ///
  /// In en, this message translates to:
  /// **'Time range'**
  String get time_range;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @search_field_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get search_field_placeholder;

  /// No description provided for @category_dropdown_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get category_dropdown_placeholder;

  /// No description provided for @city_dropdown_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Select city'**
  String get city_dropdown_placeholder;

  /// No description provided for @venue_form_section_title.
  ///
  /// In en, this message translates to:
  /// **'Venue'**
  String get venue_form_section_title;

  /// No description provided for @venue_form_section_description.
  ///
  /// In en, this message translates to:
  /// **'Where is your event happening?'**
  String get venue_form_section_description;

  /// No description provided for @existing_venue_tab.
  ///
  /// In en, this message translates to:
  /// **'Existing Venue'**
  String get existing_venue_tab;

  /// No description provided for @propose_venue_tab.
  ///
  /// In en, this message translates to:
  /// **'Propose'**
  String get propose_venue_tab;

  /// No description provided for @venue_name_label.
  ///
  /// In en, this message translates to:
  /// **'Venue name'**
  String get venue_name_label;

  /// No description provided for @venue_name_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Your proposed venue name'**
  String get venue_name_placeholder;

  /// No description provided for @address_label.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address_label;

  /// No description provided for @venue_address_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Your proposed venue address'**
  String get venue_address_placeholder;

  /// No description provided for @choose_location.
  ///
  /// In en, this message translates to:
  /// **'Choose Location'**
  String get choose_location;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @select_venue_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Select venue'**
  String get select_venue_placeholder;

  /// No description provided for @uploading_images_status.
  ///
  /// In en, this message translates to:
  /// **'Uploading images...'**
  String get uploading_images_status;

  /// No description provided for @saving_event_status.
  ///
  /// In en, this message translates to:
  /// **'Saving Event...'**
  String get saving_event_status;

  /// No description provided for @event_created_success.
  ///
  /// In en, this message translates to:
  /// **'Event Created Successful'**
  String get event_created_success;

  /// No description provided for @done_button_label.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done_button_label;

  /// No description provided for @failed_status.
  ///
  /// In en, this message translates to:
  /// **'Failed to create event'**
  String get failed_status;

  /// No description provided for @image_required.
  ///
  /// In en, this message translates to:
  /// **'Events require at least an image'**
  String get image_required;

  /// No description provided for @title_required.
  ///
  /// In en, this message translates to:
  /// **'Event title is required'**
  String get title_required;

  /// No description provided for @description_required.
  ///
  /// In en, this message translates to:
  /// **'Event description is required'**
  String get description_required;

  /// No description provided for @invalid_price.
  ///
  /// In en, this message translates to:
  /// **'Invalid Price'**
  String get invalid_price;

  /// No description provided for @website_required.
  ///
  /// In en, this message translates to:
  /// **'Event website is required'**
  String get website_required;

  /// No description provided for @website_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid event website'**
  String get website_invalid;

  /// No description provided for @event_venue_required.
  ///
  /// In en, this message translates to:
  /// **'Event venue is required'**
  String get event_venue_required;

  /// No description provided for @venue_city_required.
  ///
  /// In en, this message translates to:
  /// **'Venue\'s city is required'**
  String get venue_city_required;

  /// No description provided for @venue_name_required.
  ///
  /// In en, this message translates to:
  /// **'Venue\'s name is required'**
  String get venue_name_required;

  /// No description provided for @venue_address_required.
  ///
  /// In en, this message translates to:
  /// **'Venue\'s address is required'**
  String get venue_address_required;

  /// No description provided for @venue_location_required.
  ///
  /// In en, this message translates to:
  /// **'Venue\'s location is required'**
  String get venue_location_required;

  /// No description provided for @date_time_required.
  ///
  /// In en, this message translates to:
  /// **'Date & time is required'**
  String get date_time_required;

  /// No description provided for @date_time_past.
  ///
  /// In en, this message translates to:
  /// **'Event cannot be in the past'**
  String get date_time_past;

  /// No description provided for @create_event_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Create your event'**
  String get create_event_screen_title;

  /// No description provided for @basic_info_section.
  ///
  /// In en, this message translates to:
  /// **'Basic information'**
  String get basic_info_section;

  /// No description provided for @basic_info_section_description.
  ///
  /// In en, this message translates to:
  /// **'Let\'s start with the basics about your event'**
  String get basic_info_section_description;

  /// No description provided for @photos_label.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos_label;

  /// No description provided for @upload_label.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload_label;

  /// No description provided for @event_title_label.
  ///
  /// In en, this message translates to:
  /// **'Event title'**
  String get event_title_label;

  /// No description provided for @event_title_placeholder.
  ///
  /// In en, this message translates to:
  /// **'City championship'**
  String get event_title_placeholder;

  /// No description provided for @price_label.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price_label;

  /// No description provided for @price_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Name your price'**
  String get price_placeholder;

  /// No description provided for @website_label.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website_label;

  /// No description provided for @event_description_label.
  ///
  /// In en, this message translates to:
  /// **'About this event'**
  String get event_description_label;

  /// No description provided for @event_description_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Describe your event in a few words'**
  String get event_description_placeholder;

  /// No description provided for @date_time_section.
  ///
  /// In en, this message translates to:
  /// **'Date & Time'**
  String get date_time_section;

  /// No description provided for @date_time_description.
  ///
  /// In en, this message translates to:
  /// **'When is your event?'**
  String get date_time_description;

  /// No description provided for @date_label.
  ///
  /// In en, this message translates to:
  /// **'Event date'**
  String get date_label;

  /// No description provided for @date_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get date_placeholder;

  /// No description provided for @time_label.
  ///
  /// In en, this message translates to:
  /// **'Event starting time'**
  String get time_label;

  /// No description provided for @time_placeholder.
  ///
  /// In en, this message translates to:
  /// **'Select time'**
  String get time_placeholder;

  /// No description provided for @create_event_button_label.
  ///
  /// In en, this message translates to:
  /// **'Create Event'**
  String get create_event_button_label;

  /// No description provided for @visit_website_label.
  ///
  /// In en, this message translates to:
  /// **'Visit Website'**
  String get visit_website_label;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @saved_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Saved Events'**
  String get saved_screen_title;

  /// No description provided for @saved_screen_description.
  ///
  /// In en, this message translates to:
  /// **'Keep track of the events you’ve saved and easily find them whenever you’re ready to attend.'**
  String get saved_screen_description;

  /// No description provided for @view_ticket_label.
  ///
  /// In en, this message translates to:
  /// **'View Ticket'**
  String get view_ticket_label;

  /// No description provided for @get_ticket_label.
  ///
  /// In en, this message translates to:
  /// **'Get Ticket'**
  String get get_ticket_label;

  /// No description provided for @unauthenticated_error.
  ///
  /// In en, this message translates to:
  /// **'You\'re not logged in!'**
  String get unauthenticated_error;

  /// No description provided for @buy_tickets.
  ///
  /// In en, this message translates to:
  /// **'Buy tickets'**
  String get buy_tickets;

  /// No description provided for @ticket_counter_label.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get ticket_counter_label;

  /// No description provided for @payment_method_label.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get payment_method_label;

  /// No description provided for @checkout_button_label.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout_button_label;

  /// No description provided for @my_tickets.
  ///
  /// In en, this message translates to:
  /// **'My Tickets'**
  String get my_tickets;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
