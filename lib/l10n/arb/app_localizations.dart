import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh')
  ];

  /// Language selection text
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Text showing content from around the world
  ///
  /// In en, this message translates to:
  /// **'FROM AROUND THE WORLD'**
  String get fromAroundTheWorld;

  /// Continue button text
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// Onboarding text about sharing talent
  ///
  /// In en, this message translates to:
  /// **'Share your talent with the people around the world and build your healthy fanbase.'**
  String get shareYourTalent;

  /// Next button text
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Get appreciated section title
  ///
  /// In en, this message translates to:
  /// **'GET APPRECIATED'**
  String get getAppreciated;

  /// Select button text
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// Description about collecting likes and comments
  ///
  /// In en, this message translates to:
  /// **'Collect likes and comments from your fans, which boosts you to create more content!'**
  String get collectLikesAndComments;

  /// Multiple social gateways section title
  ///
  /// In en, this message translates to:
  /// **'MULTIPLE SOCIAL GATEWAYS'**
  String get multipleSocialGateways;

  /// Description of content posting options
  ///
  /// In en, this message translates to:
  /// **'Post Reels, Images, Videos, Go Live. Choose any way fits to you & your audience!'**
  String get postContentOptions;

  /// Nearby content filter
  ///
  /// In en, this message translates to:
  /// **'Nearby'**
  String get nearby;

  /// Following content filter
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// Followers only privacy setting
  ///
  /// In en, this message translates to:
  /// **'Followers Only'**
  String get followersOnly;

  /// Everyone privacy setting
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get everyone;

  /// Follow button text
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// More button text
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// Less button text
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get less;

  /// Comments section title
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// Reply button text
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// Likes count text
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get likes;

  /// View button text
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// Hide button text
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// Replies section title
  ///
  /// In en, this message translates to:
  /// **'Replies'**
  String get replies;

  /// Views count text
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get views;

  /// Post button text
  ///
  /// In en, this message translates to:
  /// **'POST'**
  String get post;

  /// Posts section title
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get posts;

  /// Write here placeholder text
  ///
  /// In en, this message translates to:
  /// **'Write here'**
  String get writeHere;

  /// What do you think placeholder text
  ///
  /// In en, this message translates to:
  /// **'What do you think'**
  String get whatDoYouThink;

  /// Replying to text prefix
  ///
  /// In en, this message translates to:
  /// **'Replying to'**
  String get replyingTo;

  /// Coins you have text
  ///
  /// In en, this message translates to:
  /// **'Coins You Have'**
  String get coinsYouHave;

  /// Coins plural text
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get coins;

  /// Coin singular text
  ///
  /// In en, this message translates to:
  /// **'Coin'**
  String get coin;

  /// Send button text
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// Send gifts button text
  ///
  /// In en, this message translates to:
  /// **'Send Gifts'**
  String get sendGifts;

  /// Gift sent confirmation message
  ///
  /// In en, this message translates to:
  /// **'Your gift has been sent'**
  String get yourGiftHasBeenSent;

  /// Successfully text
  ///
  /// In en, this message translates to:
  /// **'Successfully'**
  String get successfully;

  /// Check videos button text
  ///
  /// In en, this message translates to:
  /// **'Check Videos'**
  String get checkVideos;

  /// Audio details text
  ///
  /// In en, this message translates to:
  /// **'Audio Details'**
  String get audioDetails;

  /// Make reel button text
  ///
  /// In en, this message translates to:
  /// **'Make Reel'**
  String get makeReel;

  /// Reels section title
  ///
  /// In en, this message translates to:
  /// **'Reels'**
  String get reels;

  /// Report post text with type placeholder
  ///
  /// In en, this message translates to:
  /// **'Report {reportType}'**
  String reportPost(String reportType);

  /// Report button text
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// Country field label
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// Description field label
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// Submit button text
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// Agreement to policy text
  ///
  /// In en, this message translates to:
  /// **'By proceeding forward, You agree to the,'**
  String get agreeToPolicy;

  /// Privacy policy link text
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// And conjunction text
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get andText;

  /// Terms of use link text
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// Description placeholder text
  ///
  /// In en, this message translates to:
  /// **'Description here..'**
  String get descriptionHere;

  /// Sign in button text
  ///
  /// In en, this message translates to:
  /// **'SIGN IN'**
  String get signIn;

  /// To continue text
  ///
  /// In en, this message translates to:
  /// **'TO CONTINUE'**
  String get toContinue;

  /// Enter email placeholder text
  ///
  /// In en, this message translates to:
  /// **'Enter Your Email'**
  String get enterYourEmail;

  /// Enter password placeholder text
  ///
  /// In en, this message translates to:
  /// **'Enter Password'**
  String get enterPassword;

  /// Forget password link text
  ///
  /// In en, this message translates to:
  /// **'Forget Password?'**
  String get forgetPassword;

  /// Log in button text
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// Log out button text
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// Delete account button text
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// Create account link text
  ///
  /// In en, this message translates to:
  /// **'Create account here!'**
  String get createAccountHere;

  /// Continue with text prefix
  ///
  /// In en, this message translates to:
  /// **'Continue With'**
  String get continueWith;

  /// Sign up text
  ///
  /// In en, this message translates to:
  /// **'SIGN UP'**
  String get signUp;

  /// Start journey text
  ///
  /// In en, this message translates to:
  /// **'START JOURNEY'**
  String get startJourney;

  /// Full name field label
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// Email field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Re-type password field label
  ///
  /// In en, this message translates to:
  /// **'Re-Type Password'**
  String get reTypePassword;

  /// Enter here placeholder text
  ///
  /// In en, this message translates to:
  /// **'Enter here..'**
  String get enterHere;

  /// Create account button text
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// Enter full name placeholder text
  ///
  /// In en, this message translates to:
  /// **'Enter Full Name'**
  String get enterFullName;

  /// Livestreams section title
  ///
  /// In en, this message translates to:
  /// **'LIVESTREAMS'**
  String get livestreams;

  /// Search here placeholder text
  ///
  /// In en, this message translates to:
  /// **'Search here..'**
  String get searchHere;

  /// Viewers count text
  ///
  /// In en, this message translates to:
  /// **'Viewers'**
  String get viewers;

  /// Messages section title
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// Message text
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// Chats section title
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chats;

  /// Requests section title
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests;

  /// Followers count text
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followers;

  /// Level abbreviation text
  ///
  /// In en, this message translates to:
  /// **'LVL'**
  String get lvl;

  /// Settings menu title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Open settings button text
  ///
  /// In en, this message translates to:
  /// **'Open Setting'**
  String get openSettings;

  /// Publish button text
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// Website link text
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// Instagram link text
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get instagram;

  /// Youtube link text
  ///
  /// In en, this message translates to:
  /// **'Youtube'**
  String get youtube;

  /// Shop now button text
  ///
  /// In en, this message translates to:
  /// **'Shop Now'**
  String get shopNow;

  /// Feed section title
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get feed;

  /// Activity section title
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// System section title
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// Story text
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get story;

  /// Unfollow button text
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get unFollow;

  /// Go live button text
  ///
  /// In en, this message translates to:
  /// **'Go Live'**
  String get goLive;

  /// Levels section title
  ///
  /// In en, this message translates to:
  /// **'Levels'**
  String get levels;

  /// Description about gathering coins and levels
  ///
  /// In en, this message translates to:
  /// **'Gather more coins, ascend to new heights, and proudly showcase your badge on your profile for all to admire.'**
  String get gatherMoreCoins;

  /// Level text
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// Collection section title
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collection;

  /// You text
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// Become text
  ///
  /// In en, this message translates to:
  /// **'Become'**
  String get become;

  /// Plus subscription text
  ///
  /// In en, this message translates to:
  /// **'PLUS+'**
  String get plus;

  /// Personal section title
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// Edit profile button text
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// Saved posts section title
  ///
  /// In en, this message translates to:
  /// **'Saved Posts'**
  String get savedPosts;

  /// Languages setting title
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languages;

  /// Blocked users section title
  ///
  /// In en, this message translates to:
  /// **'Blocked Users'**
  String get blockedUsers;

  /// My QR code section title
  ///
  /// In en, this message translates to:
  /// **'My QR Code'**
  String get myQrCode;

  /// Coin wallet section title
  ///
  /// In en, this message translates to:
  /// **'Coin Wallet'**
  String get coinWallet;

  /// Privacy section title
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// Who can see posts privacy setting
  ///
  /// In en, this message translates to:
  /// **'Who Can See Posts'**
  String get whoCanSeePosts;

  /// Show my followings privacy setting
  ///
  /// In en, this message translates to:
  /// **'Show My Followings'**
  String get showMyFollowings;

  /// Show chat button privacy setting
  ///
  /// In en, this message translates to:
  /// **'Show Chat Button'**
  String get showChatBtn;

  /// Notifications section title
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// General section title
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// Post likes notification setting
  ///
  /// In en, this message translates to:
  /// **'Post Likes'**
  String get postLikes;

  /// Comments on post notification setting
  ///
  /// In en, this message translates to:
  /// **'Comments On Post'**
  String get commentsOnPost;

  /// Mentions notification setting
  ///
  /// In en, this message translates to:
  /// **'Mentions'**
  String get mentions;

  /// Gifts received notification setting
  ///
  /// In en, this message translates to:
  /// **'Gifts Received'**
  String get giftsReceived;

  /// Chat message notification setting
  ///
  /// In en, this message translates to:
  /// **'Chat Message'**
  String get chatMessage;

  /// Subscribe to plus description
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Plus and have  ad-free experience and verified icon on your profile.'**
  String get subscribeToPlus;

  /// No ads feature text
  ///
  /// In en, this message translates to:
  /// **'No Ads'**
  String get noAds;

  /// Get verified feature text
  ///
  /// In en, this message translates to:
  /// **'Get Verified'**
  String get getVerified;

  /// Subscribe now button text
  ///
  /// In en, this message translates to:
  /// **'Subscribe Now'**
  String get subscribeNow;

  /// Subscription terms and conditions
  ///
  /// In en, this message translates to:
  /// **'The subscription renews automatically as per the plan unless cancelled within 24 hours before the end of the current period. You can manage and cancel subscriptions anytime from the app store/play store settings.'**
  String get subscriptionTerms;

  /// User ID field label
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userId;

  /// Profile image field label
  ///
  /// In en, this message translates to:
  /// **'Profile Image'**
  String get profileImage;

  /// Username field label
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// Bio field label
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// Phone number field label
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// Links section title
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get links;

  /// Link text
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get link;

  /// Title field label
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// Add link button text
  ///
  /// In en, this message translates to:
  /// **'Add Link'**
  String get addLink;

  /// Edit link button text
  ///
  /// In en, this message translates to:
  /// **'Edit Link'**
  String get editLink;

  /// Edit button text
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Delete button text
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Save button text
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Share button text
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// Share post button text
  ///
  /// In en, this message translates to:
  /// **'Share Post'**
  String get sharePost;

  /// Pin button text
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pin;

  /// Unpin button text
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get unpin;

  /// Block button text
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// Unblock button text
  ///
  /// In en, this message translates to:
  /// **'UnBlock'**
  String get unBlock;

  /// Scan QR code instruction
  ///
  /// In en, this message translates to:
  /// **'Scan This code to check the profile'**
  String get scanCodeToCheckProfile;

  /// Balance text
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// Collected coins text
  ///
  /// In en, this message translates to:
  /// **'Collected*'**
  String get collected;

  /// Gifted coins text
  ///
  /// In en, this message translates to:
  /// **'Gifted*'**
  String get gifted;

  /// GIF text
  ///
  /// In en, this message translates to:
  /// **'GIF'**
  String get gif;

  /// Purchased coins text
  ///
  /// In en, this message translates to:
  /// **'Purchased*'**
  String get purchased;

  /// Coin shop section title
  ///
  /// In en, this message translates to:
  /// **'Coin Shop'**
  String get coinShop;

  /// Recharge wallet description
  ///
  /// In en, this message translates to:
  /// **'Recharge your wallet. And send gifts to your favorite creators.'**
  String get rechargeWallet;

  /// Purchase button text
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get purchase;

  /// Withdrawals section title
  ///
  /// In en, this message translates to:
  /// **'Withdrawals'**
  String get withdrawals;

  /// Request withdrawal button text
  ///
  /// In en, this message translates to:
  /// **'Request Withdrawal'**
  String get requestWithdrawal;

  /// Pending status text
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// Completed status text
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// Rejected status text
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// Coin balance text
  ///
  /// In en, this message translates to:
  /// **'Coin Balance'**
  String get coinBalance;

  /// Estimated value text
  ///
  /// In en, this message translates to:
  /// **'Estimated Value'**
  String get estimatedValue;

  /// Estimated amount text
  ///
  /// In en, this message translates to:
  /// **'Estimated Amount'**
  String get estimatedAmount;

  /// Amount field label
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// Enter coin amount placeholder
  ///
  /// In en, this message translates to:
  /// **'Enter Coin Amount..'**
  String get enterCoinAmount;

  /// Converted amount text
  ///
  /// In en, this message translates to:
  /// **'Converted Amount'**
  String get convertedAmount;

  /// Create feed button text
  ///
  /// In en, this message translates to:
  /// **'Create Feed'**
  String get createFeed;

  /// Write something placeholder
  ///
  /// In en, this message translates to:
  /// **'Write something here..'**
  String get writeSomethingHere;

  /// Mention text
  ///
  /// In en, this message translates to:
  /// **'Mention'**
  String get mention;

  /// Hashtags text
  ///
  /// In en, this message translates to:
  /// **'Hashtags'**
  String get hashtags;

  /// Location field label
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// Allow comments setting
  ///
  /// In en, this message translates to:
  /// **'Allow Comments'**
  String get allowComments;

  /// Select music button text
  ///
  /// In en, this message translates to:
  /// **'Select Music'**
  String get selectMusic;

  /// Explore section title
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// Categories section title
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// Saved text
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// Preview button text
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// Change cover button text
  ///
  /// In en, this message translates to:
  /// **'Change Cover'**
  String get changeCover;

  /// Upload now button text
  ///
  /// In en, this message translates to:
  /// **'Upload Now'**
  String get uploadNow;

  /// Discard button text
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// Done button text
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Font family setting
  ///
  /// In en, this message translates to:
  /// **'Font Family'**
  String get fontFamily;

  /// Type something placeholder
  ///
  /// In en, this message translates to:
  /// **'Type Something...'**
  String get typeSomething;

  /// Users text
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// User text
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// Places text
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get places;

  /// Enter live stream title placeholder
  ///
  /// In en, this message translates to:
  /// **'Enter Live Stream Title...'**
  String get enterLiveStreamTitle;

  /// Start live button text
  ///
  /// In en, this message translates to:
  /// **'Start Live'**
  String get startLive;

  /// Stop button text
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// Start battle button text
  ///
  /// In en, this message translates to:
  /// **'Start Battle'**
  String get startBattle;

  /// Battle starting countdown text
  ///
  /// In en, this message translates to:
  /// **'Battle Starting in'**
  String get battleStartingIn;

  /// Cancel button text
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Yes button text
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// Members text
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// Audience text
  ///
  /// In en, this message translates to:
  /// **'Audience'**
  String get audience;

  /// Invited text
  ///
  /// In en, this message translates to:
  /// **'Invited'**
  String get invited;

  /// Invite button text
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get invite;

  /// Co-hosts text
  ///
  /// In en, this message translates to:
  /// **'Co-hosts'**
  String get coHosts;

  /// Refuse button text
  ///
  /// In en, this message translates to:
  /// **'Refuse'**
  String get refuse;

  /// Accept button text
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// Host text
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get host;

  /// Guest text
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// Victory text
  ///
  /// In en, this message translates to:
  /// **'Victory'**
  String get victory;

  /// Defeat text
  ///
  /// In en, this message translates to:
  /// **'Defeat'**
  String get defeat;

  /// Streamed for duration text
  ///
  /// In en, this message translates to:
  /// **'Streamed For'**
  String get streamedFor;

  /// Followers gained text
  ///
  /// In en, this message translates to:
  /// **'Followers Gained'**
  String get followersGained;

  /// Total coins collected text
  ///
  /// In en, this message translates to:
  /// **'Total Coins Collected'**
  String get totalCoinsCollected;

  /// Go home button text
  ///
  /// In en, this message translates to:
  /// **'Go Home'**
  String get goHome;

  /// Stream ended notification
  ///
  /// In en, this message translates to:
  /// **'Stream Ended!'**
  String get streamEnded;

  /// Your stream ended notification
  ///
  /// In en, this message translates to:
  /// **'Your Stream Ended!'**
  String get yourStreamEnded;

  /// Stream summary introduction text
  ///
  /// In en, this message translates to:
  /// **'Below is the summary of your stream!'**
  String get belowIsTheSummaryOfYourStream;

  /// From battle text
  ///
  /// In en, this message translates to:
  /// **'From Battle'**
  String get fromBattle;

  /// Live indicator text
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// Check profile button text
  ///
  /// In en, this message translates to:
  /// **'Check Profile'**
  String get checkProfile;

  /// Sending coins confirmation message
  ///
  /// In en, this message translates to:
  /// **'You are sending coins to {participant}'**
  String youAreSendingCoinsTo(String participant);

  /// Redirect countdown message
  ///
  /// In en, this message translates to:
  /// **'You will be sent back to main view in...'**
  String get youWillBeSentBackToMainView;

  /// Stream ended due to minimum viewers message
  ///
  /// In en, this message translates to:
  /// **'The live stream has ended because min. {viewersCount} viewers are required to keep it going.'**
  String streamEndedMinUserDescription(int viewersCount);

  /// Enter email validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter an email. The email field is empty.'**
  String get enterEmail;

  /// Enter password validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a password. The password field is empty.'**
  String get enterAPassword;

  /// No user found error message
  ///
  /// In en, this message translates to:
  /// **'No user found with that email. Please register with this email.'**
  String get noUserFound;

  /// Incorrect password error message
  ///
  /// In en, this message translates to:
  /// **'Incorrect password provided for this user.'**
  String get incorrectPassword;

  /// Weak password error message
  ///
  /// In en, this message translates to:
  /// **'The password provided is too weak.'**
  String get weakPassword;

  /// Account exists error message
  ///
  /// In en, this message translates to:
  /// **'The account already exists for that email.'**
  String get accountExists;

  /// Full name empty validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a full name. The full name field is empty.'**
  String get fullNameEmpty;

  /// Username empty validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a username. The username field is empty.'**
  String get usernameEmpty;

  /// URL empty validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a URL link. The link field is empty.'**
  String get urlEmpty;

  /// Valid URL validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid URL link'**
  String get validUrl;

  /// URL title empty validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a title. The title field is empty.'**
  String get urlTitleEmpty;

  /// Valid username validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid username.'**
  String get validUsernameEmpty;

  /// Confirm password empty validation message
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password. The confirm password field is empty.'**
  String get confirmPasswordEmpty;

  /// Password mismatch validation message
  ///
  /// In en, this message translates to:
  /// **'The password and confirm password do not match.'**
  String get passwordMismatch;

  /// Invalid email validation message
  ///
  /// In en, this message translates to:
  /// **'The email is incorrect. Please enter a valid email.'**
  String get invalidEmail;

  /// Verification link sent message
  ///
  /// In en, this message translates to:
  /// **'A verification link has been sent to your email. Please verify the link to log in.'**
  String get verificationLinkSent;

  /// Verify email first message
  ///
  /// In en, this message translates to:
  /// **'Please verify your email first, then proceed to log in.'**
  String get verifyEmailFirst;

  /// Delete link confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete Link?'**
  String get deleteLinkTitle;

  /// Phone code field label
  ///
  /// In en, this message translates to:
  /// **'Phone Code'**
  String get phoneCode;

  /// No data found message
  ///
  /// In en, this message translates to:
  /// **'No Data Found'**
  String get noData;

  /// Delete link confirmation description
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this link? This action cannot be undone.'**
  String get deleteLinkDescription;

  /// Post uploading progress message
  ///
  /// In en, this message translates to:
  /// **'Uploading post...'**
  String get postIsBeginUploading;

  /// Story uploading progress message
  ///
  /// In en, this message translates to:
  /// **'Uploading story...'**
  String get storyIsBeginUploading;

  /// Post upload success message
  ///
  /// In en, this message translates to:
  /// **'Post uploaded successfully.'**
  String get postUploadSuccessfully;

  /// Story upload success message
  ///
  /// In en, this message translates to:
  /// **'Story uploaded successfully.'**
  String get storyUploadSuccess;

  /// Upload failed error message
  ///
  /// In en, this message translates to:
  /// **'Uploading failed.'**
  String get uploadingFailed;

  /// Add filter button text
  ///
  /// In en, this message translates to:
  /// **'Add Filter'**
  String get addFilter;

  /// Apply to all button text
  ///
  /// In en, this message translates to:
  /// **'Apply to all'**
  String get applyAll;

  /// Video filter error message
  ///
  /// In en, this message translates to:
  /// **'An error occurred while applying the video filter.'**
  String get anErrorOccurredWhileApplyingTheVideoFilter;

  /// Video compression error message
  ///
  /// In en, this message translates to:
  /// **'An error occurred while compress the video.'**
  String get anErrorOccurredWhileCompressVideo;

  /// Delete post confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete Post?'**
  String get deletePostTitle;

  /// Delete post confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this post? Once deleted, it cannot be restored.'**
  String get deletePostMessage;

  /// Post pinned success message
  ///
  /// In en, this message translates to:
  /// **'Your post has been pinned.'**
  String get postPinned;

  /// Post unpinned success message
  ///
  /// In en, this message translates to:
  /// **'Your post has been unpinned.'**
  String get postUnpinned;

  /// Pin limit exceeded message
  ///
  /// In en, this message translates to:
  /// **'You can pin maximum {pinCount} post.'**
  String pinLimitExceeded(int pinCount);

  /// Comment pin limit exceeded message
  ///
  /// In en, this message translates to:
  /// **'You can pin maximum {pinCommentCount} comment.'**
  String pinLimitExceededForComment(int pinCommentCount);

  /// Reset password link sent message
  ///
  /// In en, this message translates to:
  /// **'A reset password link has been sent to your email. Please use it to reset your password.'**
  String get resetPasswordLinkSent;

  /// Copyright infringement report reason
  ///
  /// In en, this message translates to:
  /// **'Copyright Infringement'**
  String get copyrightInfringement;

  /// Hate speech report reason
  ///
  /// In en, this message translates to:
  /// **'Hate Speech'**
  String get hateSpeech;

  /// Harassment or bullying report reason
  ///
  /// In en, this message translates to:
  /// **'Harassment or Bullying'**
  String get harassmentOrBullying;

  /// Violence or threats report reason
  ///
  /// In en, this message translates to:
  /// **'Violence or Threats'**
  String get violenceOrThreats;

  /// Nudity or sexual content report reason
  ///
  /// In en, this message translates to:
  /// **'Nudity or Sexual Content'**
  String get nudityOrSexualContent;

  /// Terrorism or extremist content report reason
  ///
  /// In en, this message translates to:
  /// **'Terrorism or Extremist Content'**
  String get terrorismOrExtremistContent;

  /// Scams or fraud report reason
  ///
  /// In en, this message translates to:
  /// **'Scams or Fraud'**
  String get scamsOrFraud;

  /// Spam report reason
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get spam;

  /// Impersonation report reason
  ///
  /// In en, this message translates to:
  /// **'Impersonation'**
  String get impersonation;

  /// Misinformation report reason
  ///
  /// In en, this message translates to:
  /// **'Misinformation'**
  String get misinformation;

  /// Reason field label
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// Provide report reason instruction
  ///
  /// In en, this message translates to:
  /// **'Please provide a detailed reason for the report.'**
  String get provideReportReason;

  /// Report submitted success message
  ///
  /// In en, this message translates to:
  /// **'Report submitted successfully.'**
  String get reportSubmitted;

  /// Block user confirmation title
  ///
  /// In en, this message translates to:
  /// **'Block {username}!'**
  String blockUser(String username);

  /// Unblock user confirmation title
  ///
  /// In en, this message translates to:
  /// **'UnBlock {username}!'**
  String unblockUser(String username);

  /// Block user confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to block this user? You will no longer see their followers or following, and they won\'t be able to view your profile, photos, or posts. Once blocked, this user will no longer be able to chat with you, and you won\'t be able to chat with them either.'**
  String get blockUserConfirmation;

  /// Unblock user confirmation message
  ///
  /// In en, this message translates to:
  /// **'Once unblocked, this user will be able to chat with you again, and you can chat with them as well. They will also be able to see your profile, photos, and posts, and you will be able to view their followers and following.'**
  String get unblockUserConfirmation;

  /// You are blocking this user message
  ///
  /// In en, this message translates to:
  /// **'You are bock this user'**
  String get youAreBlockThisUser;

  /// This user is frozen message
  ///
  /// In en, this message translates to:
  /// **'This user is freeze'**
  String get thisUserIsFreeze;

  /// Delete comment confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete Comment!'**
  String get deleteCommentTitle;

  /// Delete reply comment confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete Reply Comment!'**
  String get deleteReplyCommentTitle;

  /// Delete comment confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this comment? This action cannot be undone.'**
  String get deleteCommentMessage;

  /// Delete account confirmation message
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete your account? All of your data will be deleted, and you won\'t be able to recover it again!'**
  String get deleteAccountMessage;

  /// Proceed confirmation message
  ///
  /// In en, this message translates to:
  /// **'Do you really want to proceed?'**
  String get proceedConfirmation;

  /// Logout confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out? You will need to log in again to access your account.'**
  String get logoutConfirmation;

  /// Logout confirmation title
  ///
  /// In en, this message translates to:
  /// **'Logout!'**
  String get logoutTitle;

  /// Delete account confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete Your Account!'**
  String get deleteYourAccount;

  /// No content available message
  ///
  /// In en, this message translates to:
  /// **'There is nothing we can show you for now.'**
  String get noContentMessage;

  /// Music text
  ///
  /// In en, this message translates to:
  /// **'music'**
  String get music;

  /// Discard edits confirmation title
  ///
  /// In en, this message translates to:
  /// **'Discard edits?'**
  String get discardEditsTitle;

  /// Start again confirmation title
  ///
  /// In en, this message translates to:
  /// **'Start Again?'**
  String get startAgainTitle;

  /// Start again button text
  ///
  /// In en, this message translates to:
  /// **'Start Again'**
  String get startAgain;

  /// Discard edits confirmation message
  ///
  /// In en, this message translates to:
  /// **'If you go back now, you\'ll lose all the edits you\'ve made.'**
  String get discardEditsMessage;

  /// Start again confirmation message
  ///
  /// In en, this message translates to:
  /// **'If you go back now, you\'ll lose this draft'**
  String get startAgainMessage;

  /// Discover section title
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No location found message
  ///
  /// In en, this message translates to:
  /// **'No location found.'**
  String get noLocationFound;

  /// Start searching location instruction
  ///
  /// In en, this message translates to:
  /// **'Start searching for a location.'**
  String get startSearchingLocation;

  /// Only text
  ///
  /// In en, this message translates to:
  /// **'Only'**
  String get only;

  /// Current value text
  ///
  /// In en, this message translates to:
  /// **'Current Value'**
  String get currentValue;

  /// Account details section title
  ///
  /// In en, this message translates to:
  /// **'Account Details'**
  String get accountDetails;

  /// Select gateway instruction
  ///
  /// In en, this message translates to:
  /// **'Select Gateway'**
  String get selectGateway;

  /// Cannot enter more coins message
  ///
  /// In en, this message translates to:
  /// **'You cannot enter more than {coin} coins!'**
  String youCanNotEnterMoreThanEtc(int coin);

  /// Redeem gateway not found error message
  ///
  /// In en, this message translates to:
  /// **'Redeem gateway not found.'**
  String get redeemGatewayNotFound;

  /// Recording time limit message
  ///
  /// In en, this message translates to:
  /// **'Record up to {second} seconds.'**
  String recordUpToSeconds(int second);

  /// Camera and microphone permission request title
  ///
  /// In en, this message translates to:
  /// **'Allow Camera & Microphone Access'**
  String get cameraMicrophonePermissionTitle;

  /// Camera and microphone permission request description
  ///
  /// In en, this message translates to:
  /// **'To capture photos, record videos, and use voice features, {appName} needs access to your camera and microphone. Please grant permission in your device settings.'**
  String cameraMicrophonePermissionDescription(String appName);

  /// Open setting button text
  ///
  /// In en, this message translates to:
  /// **'Open setting'**
  String get openSetting;

  /// Delete story confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete Story?'**
  String get deleteStoryTitle;

  /// Delete story confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this story?'**
  String get deleteStoryMessage;

  /// Delete text confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this text?'**
  String get deleteTextConfirmation;

  /// Music download failed error message
  ///
  /// In en, this message translates to:
  /// **'Music download failed.'**
  String get musicDownloadFailed;

  /// View more button text
  ///
  /// In en, this message translates to:
  /// **'View More'**
  String get viewMore;

  /// Download completed success message
  ///
  /// In en, this message translates to:
  /// **'Download completed successfully!'**
  String get downloadCompletedSuccessfully;

  /// Download started progress message
  ///
  /// In en, this message translates to:
  /// **'Download has started...'**
  String get downloadHasStarted;

  /// User not found error message
  ///
  /// In en, this message translates to:
  /// **'User not found.'**
  String get userNotFound;

  /// Delete message confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete Message?'**
  String get deleteMessageTitle;

  /// Delete chat user confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete {userName}?'**
  String deleteChatUserTitle(String userName);

  /// Delete chat user confirmation description
  ///
  /// In en, this message translates to:
  /// **'After deleting this user, you will not be able to restore the chat.'**
  String get deleteChatUserDescription;

  /// Delete message confirmation description
  ///
  /// In en, this message translates to:
  /// **'This message will be deleted only for you. The other person will still be able to see it. Do you want to continue?'**
  String get deleteMessageDescription;

  /// Send media button text
  ///
  /// In en, this message translates to:
  /// **'Send Media'**
  String get sendMedia;

  /// Select media button text
  ///
  /// In en, this message translates to:
  /// **'Select Media'**
  String get selectMedia;

  /// Video media type text
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// Image media type text
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// Gift received notification message
  ///
  /// In en, this message translates to:
  /// **'You received a gift!'**
  String get youReceivedAGift;

  /// Gift sent confirmation message
  ///
  /// In en, this message translates to:
  /// **'You have sent a gift!'**
  String get youSentAGift;

  /// Enable microphone access permission title
  ///
  /// In en, this message translates to:
  /// **'Enable Microphone Access'**
  String get enableMicrophoneAccessTitle;

  /// Enable camera and microphone access permission title
  ///
  /// In en, this message translates to:
  /// **'Enable Camera and Microphone Access'**
  String get enableCameraAndMicrophoneAccessTitle;

  /// Enable photo access permission title
  ///
  /// In en, this message translates to:
  /// **'Enable photos and videos access'**
  String get enablePhotoAccessTitle;

  /// Enable photo access permission description
  ///
  /// In en, this message translates to:
  /// **'To Share photos and videos, {appName} needs access to Storage on your device.'**
  String enablePhotoAccessDescription(String appName);

  /// Enable camera and microphone access permission description
  ///
  /// In en, this message translates to:
  /// **'You\'ll need to enable camera and microphone access in your settings to send a photo or video message.'**
  String get enableCameraAndMicrophoneAccessDescription;

  /// Enable microphone access permission description
  ///
  /// In en, this message translates to:
  /// **'You\'ll need to enable microphone access in your settings to send a voice message.'**
  String get enableMicrophoneAccessDescription;

  /// Settings button text
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsButton;

  /// Delete for you option text
  ///
  /// In en, this message translates to:
  /// **'Delete for you'**
  String get deleteForYou;

  /// Unsend message option text
  ///
  /// In en, this message translates to:
  /// **'Unsend'**
  String get unSend;

  /// Share limit message
  ///
  /// In en, this message translates to:
  /// **'You can share with up to {shareChatLimit} chats.'**
  String shareLimitMessage(int shareChatLimit);

  /// Chat request message
  ///
  /// In en, this message translates to:
  /// **'{chatUserName} wants to chat with you. Approve it if you want to chat.'**
  String chatRequestMessage(String chatUserName);

  /// Cannot message blocked user error message
  ///
  /// In en, this message translates to:
  /// **'You cannot send messages to this account unless you unblock them.'**
  String get cannotMessageBlockedUser;

  /// You blocked user message
  ///
  /// In en, this message translates to:
  /// **'You Blocked {blockUserName}  You cannot send messages to this account unless you unblock them.'**
  String youBlockedUser(String blockUserName);

  /// You are blocked by user message
  ///
  /// In en, this message translates to:
  /// **'You are blocked by this user.'**
  String get youAreBlockedByThisUser;

  /// Copied to clipboard success message
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard.'**
  String get copiedToClipboard;

  /// Message sent confirmation
  ///
  /// In en, this message translates to:
  /// **'Message sent'**
  String get messageSent;

  /// Story unavailable message
  ///
  /// In en, this message translates to:
  /// **'Story unavailable'**
  String get storyUnavailable;

  /// Delete music confirmation title
  ///
  /// In en, this message translates to:
  /// **'Delete Music?'**
  String get deleteMusicTitle;

  /// Delete music confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this music? This action cannot be undone.'**
  String get deleteMusicMessage;

  /// Session expired notification title
  ///
  /// In en, this message translates to:
  /// **'Session Expired – Logged in on Another Device'**
  String get sessionExpiredTitle;

  /// Session expired notification message
  ///
  /// In en, this message translates to:
  /// **'For security reasons, {appName} allows only one active session per account. It looks like you logged in on another device using the same email. To protect your account, we have automatically logged you out from this device.  If this wasn\'t you, please log in again. You can change your password from the login screen if needed.'**
  String sessionExpiredMessage(String appName);

  /// Account frozen notification title
  ///
  /// In en, this message translates to:
  /// **'Your Account Has Been Frozen'**
  String get freezeTitle;

  /// Email subject for account unfreeze request
  ///
  /// In en, this message translates to:
  /// **'Request to Unfreeze My Account'**
  String get freezeAccountSubject;

  /// Account frozen notification description
  ///
  /// In en, this message translates to:
  /// **'We\'re sorry, but it looks like your account has been temporarily frozen. This might be due to unusual activity or a policy-related concern.  For your security and to ensure proper access, your account has been placed on hold. You won\'t be able to use the app until the issue is resolved.  To unfreeze your account or to get more information, please reach out to our support team at {supportMail}. We\'re here to assist you and will do our best to help you get back up and running as quickly as possible.  Thank you for your patience and understanding.'**
  String freezeDescription(String supportMail);

  /// Text rejected message prefix
  ///
  /// In en, this message translates to:
  /// **'Text is rejected because it includes such things: '**
  String get textRejectedAndContainsSuchThings;

  /// Media rejected message prefix
  ///
  /// In en, this message translates to:
  /// **'Media is rejected because it contains such things: '**
  String get mediaRejectedAndContainsSuchThings;

  /// Restrict user requests setting
  ///
  /// In en, this message translates to:
  /// **'Restrict users requests to join.'**
  String get restrictUserRequests;

  /// End stream confirmation title
  ///
  /// In en, this message translates to:
  /// **'End This Stream!'**
  String get endStreamTitle;

  /// End stream confirmation message
  ///
  /// In en, this message translates to:
  /// **'Do you really want to end this streaming?'**
  String get endStreamMessage;

  /// Stop battle confirmation title
  ///
  /// In en, this message translates to:
  /// **'End Battle?'**
  String get stopBattleTitle;

  /// Stop battle confirmation description
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to stop the battle? This action can\'t be undone.'**
  String get stopBattleDescription;

  /// No join requests empty state title
  ///
  /// In en, this message translates to:
  /// **'No Join Requests Yet'**
  String get requestTitle;

  /// No join requests empty state description
  ///
  /// In en, this message translates to:
  /// **'View and manage audience requests to join the live stream.'**
  String get requestDescription;

  /// No viewers empty state title
  ///
  /// In en, this message translates to:
  /// **'No Viewers Yet'**
  String get audienceListEmptyTitle;

  /// No viewers empty state description
  ///
  /// In en, this message translates to:
  /// **'Audience members will appear here when they join your live stream.'**
  String get audienceListEmptyDescription;

  /// No invited users empty state title
  ///
  /// In en, this message translates to:
  /// **'No One Invited'**
  String get invitedListEmptyTitle;

  /// No invited users empty state description
  ///
  /// In en, this message translates to:
  /// **'You haven\'t invited anyone yet. Invited users will be listed here.'**
  String get invitedListEmptyDescription;

  /// No co-hosts empty state title
  ///
  /// In en, this message translates to:
  /// **'No Co-hosts Yet'**
  String get coHostListEmptyTitle;

  /// No co-hosts empty state description
  ///
  /// In en, this message translates to:
  /// **'Co-hosts will appear here once they accept your invitation.'**
  String get coHostListEmptyDescription;

  /// Sending coins message
  ///
  /// In en, this message translates to:
  /// **'You are sending coins to the above user.'**
  String get sendingCoinsMessage;

  /// No livestreams empty state title
  ///
  /// In en, this message translates to:
  /// **'No Live Streams Yet'**
  String get noLivestreamsTitle;

  /// No livestreams empty state description
  ///
  /// In en, this message translates to:
  /// **'Live streams will appear here when someone goes live.'**
  String get noLivestreamsDescription;

  /// No user reels empty state title
  ///
  /// In en, this message translates to:
  /// **'No Reels Yet'**
  String get noUserReelsTitle;

  /// No user reels empty state description
  ///
  /// In en, this message translates to:
  /// **'This user hasn\'t posted any reels so far.'**
  String get noUserReelsDescription;

  /// No my posts empty state title
  ///
  /// In en, this message translates to:
  /// **'You Haven\'t Shared Any Posts'**
  String get noMyPostsTitle;

  /// No my posts empty state description
  ///
  /// In en, this message translates to:
  /// **'Start posting to share your moments with the community.'**
  String get noMyPostsDescription;

  /// No user posts empty state title
  ///
  /// In en, this message translates to:
  /// **'No Posts Yet'**
  String get noUserPostsTitle;

  /// No user posts empty state description
  ///
  /// In en, this message translates to:
  /// **'This user hasn\'t shared any posts so far.'**
  String get noUserPostsDescription;

  /// Chat list empty state title
  ///
  /// In en, this message translates to:
  /// **'Start a Conversation'**
  String get chatListEmptyTitle;

  /// Chat list empty state description
  ///
  /// In en, this message translates to:
  /// **'Your chats will show up here once you start messaging someone.'**
  String get chatListEmptyDescription;

  /// Chat request empty state title
  ///
  /// In en, this message translates to:
  /// **'No Requests Right Now'**
  String get chatRequestEmptyTitle;

  /// Chat request empty state description
  ///
  /// In en, this message translates to:
  /// **'New chat requests will appear here when someone messages you.'**
  String get chatRequestEmptyDescription;

  /// Join request sent description
  ///
  /// In en, this message translates to:
  /// **'Your request to join the live stream is pending approval.'**
  String get joinRequestSentDescription;

  /// Joined the stream message
  ///
  /// In en, this message translates to:
  /// **'Joined the stream'**
  String get joinedTheStream;

  /// Join button text
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get join;

  /// Invitation to join live video message
  ///
  /// In en, this message translates to:
  /// **'wants you to be in this live video'**
  String get wantsYouToBeEtc;

  /// Requesting to join stream message
  ///
  /// In en, this message translates to:
  /// **'requesting to join the stream.'**
  String get requestingToJoinTheStream;

  /// Request declined by host message
  ///
  /// In en, this message translates to:
  /// **'The host has declined your request to join the live stream.'**
  String get requestDeclinedByHost;

  /// Request sent to host message
  ///
  /// In en, this message translates to:
  /// **'Your request to join the live stream has been sent to the host.'**
  String get requestJoinToHost;

  /// Exit live stream confirmation question
  ///
  /// In en, this message translates to:
  /// **'Exit live stream?'**
  String get exitLiveStream;

  /// Exit live stream warning message
  ///
  /// In en, this message translates to:
  /// **'If you check this profile, you will exit the live stream.'**
  String get ifYouCheckThisProfileEtc;

  /// Cannot leave during battle message
  ///
  /// In en, this message translates to:
  /// **'You can\'t leave the live stream while a battle is in progress.'**
  String get cannotLeaveDuringBattle;

  /// Get back button text
  ///
  /// In en, this message translates to:
  /// **'Get Back'**
  String get getBack;

  /// Exit live stream confirmation title
  ///
  /// In en, this message translates to:
  /// **'Exit Live Stream?'**
  String get exitLiveStreamTitle;

  /// Exit live stream confirmation description
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to leave the live stream? If the stream has ended, you won\'t be able to join again. '**
  String get exitLiveStreamDescription;

  /// Scan QR code button text
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQrCode;

  /// Scan QR profile search instruction
  ///
  /// In en, this message translates to:
  /// **'Scan the QR of the profile you want to search.'**
  String get scanQrProfileSearch;

  /// Upload from gallery button text
  ///
  /// In en, this message translates to:
  /// **'Upload From Gallery'**
  String get uploadFromGallery;

  /// Reels empty state title
  ///
  /// In en, this message translates to:
  /// **'Nothing to Watch Yet'**
  String get reelsEmptyTitle;

  /// Reels empty state description
  ///
  /// In en, this message translates to:
  /// **'Reels will appear here once new content is shared.'**
  String get reelsEmptyDescription;

  /// Search page empty state title
  ///
  /// In en, this message translates to:
  /// **'Nothing to Show Yet'**
  String get searchPageEmptyTitle;

  /// Search page empty state description
  ///
  /// In en, this message translates to:
  /// **'Explore content by entering keywords in the search bar above.'**
  String get searchPageEmptyDescription;

  /// Kilometers abbreviation
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get km;

  /// QR code profile message example
  ///
  /// In en, this message translates to:
  /// **'an artist based in Portland. I find inspiration in nature and urban life. Let\'s connect and create something beautiful! 🌿🖌️'**
  String get qrCodeMessage;

  /// Video path not found error message
  ///
  /// In en, this message translates to:
  /// **'Video path not found.'**
  String get videoPathNotFound;

  /// Activity notification for liked post
  ///
  /// In en, this message translates to:
  /// **'has liked your post'**
  String get activityLikedPost;

  /// Activity notification for liked comment
  ///
  /// In en, this message translates to:
  /// **'liked your comment.'**
  String get commentHasBeenLiked;

  /// Activity notification for commented post
  ///
  /// In en, this message translates to:
  /// **'has commented on your post : {commentDescription}'**
  String activityCommentedPost(String commentDescription);

  /// Activity notification for GIF comment
  ///
  /// In en, this message translates to:
  /// **'has commented on your post with a GIF.'**
  String get activityGIFComment;

  /// Activity notification for reply to comment
  ///
  /// In en, this message translates to:
  /// **'{username} replied to your comment : {commentDescription}'**
  String activityReplyingToComment(String username, String commentDescription);

  /// Notification for being mentioned in post
  ///
  /// In en, this message translates to:
  /// **'has mentioned you in post.'**
  String get notifyMentionedInPost;

  /// Notification for being mentioned in comment
  ///
  /// In en, this message translates to:
  /// **'Mentioned you in comment'**
  String get notifyMentionedInComment;

  /// Notification for new follower
  ///
  /// In en, this message translates to:
  /// **'has started following you'**
  String get notifyStartedFollowing;

  /// Notification for being mentioned in reply
  ///
  /// In en, this message translates to:
  /// **'has reply mentioned you in comment : {commentDescription}'**
  String notifyReplyMentionedInComment(String commentDescription);

  /// Activity notification for gift received
  ///
  /// In en, this message translates to:
  /// **'has sent you gift'**
  String get activitySentGift;

  /// Post comments empty state title
  ///
  /// In en, this message translates to:
  /// **'No Comments Yet'**
  String get postCommentEmptyTitle;

  /// Post comments empty state description
  ///
  /// In en, this message translates to:
  /// **'This post doesn\'t have any comments. Join in and share your thoughts.'**
  String get postCommentEmptyDescription;

  /// Post sent success message
  ///
  /// In en, this message translates to:
  /// **'Post sent successfully'**
  String get postSentSuccessfully;

  /// Search Giphy placeholder
  ///
  /// In en, this message translates to:
  /// **'Search {brandName}'**
  String searchGiphy(String brandName);

  /// Nearby reels location permission title
  ///
  /// In en, this message translates to:
  /// **'Find Reels Around You'**
  String get nearbyReelsPermissionTitle;

  /// Nearby reels location permission description
  ///
  /// In en, this message translates to:
  /// **'Allow location access to explore reels shared by people near you.'**
  String get nearbyReelsPermissionDescription;

  /// Location services disabled notification title
  ///
  /// In en, this message translates to:
  /// **'Location Services Are Still Disabled'**
  String get locationServicesDisabledTitle;

  /// Location services disabled notification description
  ///
  /// In en, this message translates to:
  /// **'To see nearby reels, please turn on location services in your device settings.'**
  String get locationServicesDisabledDescription;

  /// See places near you instruction
  ///
  /// In en, this message translates to:
  /// **'See places near you.'**
  String get seePlacesNearYou;

  /// Turn on location services instruction message
  ///
  /// In en, this message translates to:
  /// **'To include nearby places, turn on location services.'**
  String get turnOnLocationServicesMessage;

  /// Turn on location services button text
  ///
  /// In en, this message translates to:
  /// **'Turn on Location Services'**
  String get turnOnLocationServicesButton;

  /// Nothing to show here message
  ///
  /// In en, this message translates to:
  /// **'Nothing To Show Here'**
  String get nothingToShowHere;

  /// User hidden followings message
  ///
  /// In en, this message translates to:
  /// **'This user has decided not to show their followings.'**
  String get userHidFollowings;

  /// Block list empty state title
  ///
  /// In en, this message translates to:
  /// **'No Blocked Users'**
  String get blockListEmptyTitle;

  /// Block list empty state description
  ///
  /// In en, this message translates to:
  /// **'Users you block will appear here. You haven\'t blocked anyone yet.'**
  String get blockListEmptyDescription;

  /// Redeem minimum coin requirement description
  ///
  /// In en, this message translates to:
  /// **'You need to reach the minimum coin amount before you can redeem.'**
  String get redeemMinCoinDescription;

  /// User list empty state title
  ///
  /// In en, this message translates to:
  /// **'No Users Found'**
  String get userListEmptyTitle;

  /// User list empty state description
  ///
  /// In en, this message translates to:
  /// **'Users will appear here when available.'**
  String get userListEmptyDescription;

  /// Freeze action text
  ///
  /// In en, this message translates to:
  /// **'Freeze'**
  String get freeze;

  /// Unfreeze action text
  ///
  /// In en, this message translates to:
  /// **'UnFreeze'**
  String get unFreeze;

  /// Profile temporarily frozen message
  ///
  /// In en, this message translates to:
  /// **'This profile has been temporarily frozen due to policy violations or suspicious activity. Access is restricted until review is complete.'**
  String get profileTemporarilyFrozen;

  /// Profile unavailable message
  ///
  /// In en, this message translates to:
  /// **'Profile Unavailable'**
  String get profileUnavailable;

  /// Admin role text
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// Days plural text
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// Weeks plural text
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get weeks;

  /// Months plural text
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get months;

  /// Years plural text
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get years;

  /// Day singular text
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// Week singular text
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// Month singular text
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// Year singular text
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// Lifetime subscription period
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get lifetime;

  /// Annual subscription period
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get annual;

  /// Six month subscription period
  ///
  /// In en, this message translates to:
  /// **'6 Month'**
  String get sixMonth;

  /// Three month subscription period
  ///
  /// In en, this message translates to:
  /// **'3 Month'**
  String get threeMonth;

  /// Two month subscription period
  ///
  /// In en, this message translates to:
  /// **'2 Month'**
  String get twoMonth;

  /// Monthly subscription period
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// Weekly subscription period
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// Subscription pricing description
  ///
  /// In en, this message translates to:
  /// **'{price} / Month. Billed {unitLabel}'**
  String subscriptionDescription(String price, String unitLabel);

  /// Give it a try button text
  ///
  /// In en, this message translates to:
  /// **'Give it a try'**
  String get giveItATry;

  /// Free trial description
  ///
  /// In en, this message translates to:
  /// **'{count} {getPeriod} Free trial'**
  String freeTrialDescription(int count, String getPeriod);

  /// Annually billing period
  ///
  /// In en, this message translates to:
  /// **'Annually'**
  String get annually;

  /// Semi annually billing period
  ///
  /// In en, this message translates to:
  /// **'Semi Annually'**
  String get semiAnnually;

  /// Three months billing period
  ///
  /// In en, this message translates to:
  /// **'Three Months'**
  String get threeMonths;

  /// Two months billing period
  ///
  /// In en, this message translates to:
  /// **'Two Months'**
  String get twoMonths;

  /// Join cancelled by host message
  ///
  /// In en, this message translates to:
  /// **'The host has cancelled your invitation. You can no longer join the live stream.'**
  String get joinCancelledDescription;

  /// Joined as co-host message
  ///
  /// In en, this message translates to:
  /// **'joined as a co-host'**
  String get joinedAsACoHost;

  /// Minimum followers needed to go live message
  ///
  /// In en, this message translates to:
  /// **'Min. {count} Followers needed to go Live'**
  String minFollowersNeededToGoLive(int count);

  /// Maximum user links limit message
  ///
  /// In en, this message translates to:
  /// **'You can add only {limit} links in the profile.'**
  String maxUserLinkAddDescription(int limit);

  /// Refresh button text
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// Lost connection text
  ///
  /// In en, this message translates to:
  /// **'Lost'**
  String get lost;

  /// Connection text
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get connection;

  /// No internet connection description
  ///
  /// In en, this message translates to:
  /// **'It looks like you are not connected to the internet'**
  String get noInternetDesc;

  /// Download failed error message
  ///
  /// In en, this message translates to:
  /// **'Download failed.'**
  String get downloadingFailed;

  /// From text
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// Something went wrong error message
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get somethingWentWrong;

  /// Registration bonus notification title
  ///
  /// In en, this message translates to:
  /// **'🎉 Welcome Bonus Credited to Your Wallet!'**
  String get registrationBonusTitle;

  /// Registration bonus notification description
  ///
  /// In en, this message translates to:
  /// **'You\'ve earned your registration bonus! Enjoy your coins and start exploring now!'**
  String get registrationBonusDescription;

  /// You are text
  ///
  /// In en, this message translates to:
  /// **'You are'**
  String get youAre;

  /// Member text
  ///
  /// In en, this message translates to:
  /// **'member'**
  String get member;

  /// Battle ended gift not sent message
  ///
  /// In en, this message translates to:
  /// **'Oops!! Battle Ended Please wait for a while..'**
  String get battleEndedGiftNotSent;

  /// Live stream notification title
  ///
  /// In en, this message translates to:
  /// **'Hey, {name} is now live'**
  String liveStreamNotificationTitle(String name);

  /// Live stream notification body
  ///
  /// In en, this message translates to:
  /// **'Hurry up and join before it ends.'**
  String get liveStreamNotificationBody;

  /// Livestream has ended message
  ///
  /// In en, this message translates to:
  /// **'Livestream has ended.'**
  String get livestreamHasEnded;

  /// Host turned off your video message
  ///
  /// In en, this message translates to:
  /// **'The host has turned off your Video.'**
  String get theHostHasTurnedOffYourVideo;

  /// Host turned off your audio message
  ///
  /// In en, this message translates to:
  /// **'The host has turned off your Audio.'**
  String get theHostHasTurnedOffYourAudio;

  /// Co-host turned off your video message
  ///
  /// In en, this message translates to:
  /// **'The Co-Host has turned off your Video.'**
  String get theCoHostHasTurnedOffTheirVideo;

  /// Co-host turned off your audio message
  ///
  /// In en, this message translates to:
  /// **'The Co-Host has turned off your Audio.'**
  String get theCoHostHasTurnedOffTheirAudio;

  /// Email is not valid error message
  ///
  /// In en, this message translates to:
  /// **'Email is not valid'**
  String get emailIsNotValid;

  /// Already Have Account
  ///
  /// In en, this message translates to:
  /// **'Already Have Account'**
  String get alreadyHaveAccount;

  /// Dont  Have Account
  ///
  /// In en, this message translates to:
  /// **'Do not have an account?'**
  String get noAccount;

  /// No description provided for @signInWith.
  ///
  /// In en, this message translates to:
  /// **'Sign in with {provider}'**
  String signInWith(String provider);

  /// No description provided for @verificationTokenSent.
  ///
  /// In en, this message translates to:
  /// **'Verification token sent to {email}'**
  String verificationTokenSent(String email);

  /// Password recovery
  ///
  /// In en, this message translates to:
  /// **'Password recovery'**
  String get recoveryPassword;

  /// No description provided for @forgotPasswordEmailConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Email verification'**
  String get forgotPasswordEmailConfirmation;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @otp.
  ///
  /// In en, this message translates to:
  /// **'Reset token'**
  String get otp;

  /// No description provided for @goBackConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to go back?'**
  String get goBackConfirmation;

  /// No description provided for @loseAllEdits.
  ///
  /// In en, this message translates to:
  /// **'If you go back now, you will loose all the edits you have made.'**
  String get loseAllEdits;

  /// Home navigation bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeNavBarItemLabel;

  /// Trending navigation bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friendsNavBarItemLabel;

  /// Messages navigation bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get inboxNavBarItemLabel;

  /// Me navigation bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileNavBarItemLabel;

  /// Search navigation bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchButton;

  /// Search placeholder text
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchPlaceholder;

  /// Search history text
  ///
  /// In en, this message translates to:
  /// **'Search history'**
  String get searchHistory;

  /// Create media navigation bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'Create media'**
  String get createMediaNavBarItemLabel;

  /// Home tab bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get homeFollowTabBarLabel;

  /// Home tab bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get homeExploreTabBarLable;

  /// Home tab bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get homeExploreForYouTabBar;

  /// Home tab bar item tooltip
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get homeExploreLiveTabBar;

  /// Text shown in me screen to show rednote ID
  ///
  /// In en, this message translates to:
  /// **'rednote ID: {id}'**
  String meRedNoteID(String id);

  /// Text shown in me screen to show IP address
  ///
  /// In en, this message translates to:
  /// **'IP address: {ip}'**
  String meIPAddress(String ip);

  /// Text shown in me screen to show bio placeholder
  ///
  /// In en, this message translates to:
  /// **'Write a bio...'**
  String get meBioPlaceholder;

  /// Text shown in me screen to show following
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get meFollowing;

  /// Text shown in me screen to show followers
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get meFollowers;

  /// Text shown in me screen to show posts
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get mePosts;

  /// Text shown in me screen to show likes and collection
  ///
  /// In en, this message translates to:
  /// **'Likes & Col'**
  String get meLikesAndCollection;

  /// Text shown in me screen to show likes and collection notes
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get meLikesAndCollectionNotes;

  /// Text shown in me screen to show likes and collection likes
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get meLikesAndCollectionLikes;

  /// Text shown in me screen to show likes and collection collects
  ///
  /// In en, this message translates to:
  /// **'Collects'**
  String get meLikesAndCollectionCollects;

  /// Text shown in me screen to edit profile
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get meButtonEditProfile;

  /// Text shown in me screen to follow
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get meButtonFollow;

  /// Text shown in me screen to show following
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get meButtonFollowing;

  /// Text shown in me screen to show followers
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get meButtonFollowers;

  /// Text shown in me screen to show message
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get meButtonMessage;

  /// Text shown in me screen to show posts
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get mePostTabBarLabel;

  /// Text shown in me screen to show likes
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get meLikesTabBarLabel;

  /// Text shown in me screen to show collection
  ///
  /// In en, this message translates to:
  /// **'Collects'**
  String get meCollectionTabBarLabel;

  /// Text shown in me screen to show collection notes
  ///
  /// In en, this message translates to:
  /// **' Notes {count}'**
  String meCollectionNotesTabBarLabel(int count);

  /// Text shown in me screen to show collection boards
  ///
  /// In en, this message translates to:
  /// **'Boards {count}'**
  String meCollectionBoardsTabBarLabel(int count);

  /// Text shown in me screen to show likes
  ///
  /// In en, this message translates to:
  /// **'Likes {count}'**
  String meLikesLikeTabBarLabel(int count);

  /// Text shown in me screen to show niced videos
  ///
  /// In en, this message translates to:
  /// **'Niced videos {count}'**
  String meLikesNicedVideosTabBarLabel(int count);

  /// Text shown in me screen to edit profile
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfilePageText;

  /// Text shown in me screen to show full name
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get editProfileUserNameText;

  /// Text shown in me screen to show rednote ID
  ///
  /// In en, this message translates to:
  /// **'rednote ID'**
  String get editProfileRednoteIDText;

  /// Text shown in me screen to show bio
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get editProfileBioText;

  /// Text shown in me screen to show bio placeholder
  ///
  /// In en, this message translates to:
  /// **'Introduce Yourself'**
  String get editProfileBioPlaceholderText;

  /// Text shown in me screen to show bio placeholder
  ///
  /// In en, this message translates to:
  /// **'Edit Gender'**
  String get editProfileGenderPlaceholderText;

  /// Text shown in me screen to show  gender
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get editProfileGender;

  /// Text shown in me screen to edit name
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get editProfileEditNameText;

  /// Text shown in me screen to edit rednote ID
  ///
  /// In en, this message translates to:
  /// **'Edit rednote ID'**
  String get editProfileEditRednoteIDText;

  /// Text shown in me screen to edit bio
  ///
  /// In en, this message translates to:
  /// **'Edit bio'**
  String get editProfileEditBioText;

  /// Text shown in me screen to edit Gender
  ///
  /// In en, this message translates to:
  /// **'Edit Gender'**
  String get editProfileEditGenderText;

  /// Text shown in me screen to confirm edit profile
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get editProfileConfireButtonText;

  /// Text shown in me screen to cancel edit profile
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get editProfileSaveButtonText;

  /// Text shown in me screen to show settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsText;

  /// Text shown in me screen to show account security
  ///
  /// In en, this message translates to:
  /// **'Account Security'**
  String get settingsAccountText;

  /// Text shown in me screen to show general settings
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneralText;

  /// Text shown in me screen to show notifications settings
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationsText;

  /// Text shown in me screen to show storage settings
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get settingsStorageText;

  /// Text shown in me screen to show about settings
  ///
  /// In en, this message translates to:
  /// **'About RednoteJCY'**
  String get settingsAboutText;

  /// Text shown in me screen to log out
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get settingsLogOut;

  /// Text shown in me screen to show email
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get settingsAccountEmailText;

  /// Text shown in me screen to show password
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get settingsAccountPasswordText;

  /// Text shown in me screen to show language settings
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsGeneralLanguageText;

  /// Text shown in me screen to show select language
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get settingsGeneralLanguageSelectLableText;

  /// Text shown in me screen to show theme settings
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsGeneralThemeText;

  /// Text shown in me screen to show dark mode
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get settingsGeneralDarkModeLableText;

  /// Text shown in me screen to show light mode
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get settingsGeneralLightModeLableText;

  /// Text shown in me screen to show system mode
  ///
  /// In en, this message translates to:
  /// **'System mode'**
  String get settingsGeneralSystemModeLableText;

  /// Text shown in me screen to show select theme
  ///
  /// In en, this message translates to:
  /// **'Select Theme'**
  String get settingsGeneralThemeSelectLableText;

  /// Text shown in me screen to show select theme description
  ///
  /// In en, this message translates to:
  /// **'Choose a theme for the app'**
  String get settingsGeneralThemeSelectDescriptionText;

  /// Text shown in me screen to show display
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get settingsGeneralDispalyLable;

  /// Text shown in me screen to show receive notifications
  ///
  /// In en, this message translates to:
  /// **'Receive notifications'**
  String get settingsNotificationsReceviceText;

  /// Text shown in me screen to show likes and collects notifications
  ///
  /// In en, this message translates to:
  /// **'Likes & Collects'**
  String get settingsNotificationsLikesAndColectsText;

  /// Text shown in me screen to show engagement notifications
  ///
  /// In en, this message translates to:
  /// **'Engagement notifications'**
  String get settingsNotificationsEngagmentLabel;

  /// Text shown in me screen to show comments notifications
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get settingsNotificationsCommentsText;

  /// Text shown in me screen to show new followers notifications
  ///
  /// In en, this message translates to:
  /// **'News Followers'**
  String get settingsNotificationsNewFollowersText;

  /// Text shown in me screen to show @ notifications
  ///
  /// In en, this message translates to:
  /// **'@'**
  String get settingsNotificationsAtText;

  /// Text shown in me screen to show chat notifications
  ///
  /// In en, this message translates to:
  /// **'Chat notifications'**
  String get settingsNotificationChatLable;

  /// Text shown in me screen to show chat notifications
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get settingsNotificationsChatText;

  /// Text shown in me screen to show version
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsAboutVersionText;

  /// Text shown in me screen to show version description
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String settingsAboutVersionDescriptionText(String version);

  /// Text shown in messages screen
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messagesText;

  /// Text shown in message screen
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageAppBarText;

  /// Text shown in message screen to show likes and collection
  ///
  /// In en, this message translates to:
  /// **'Likes & Collects'**
  String get messageLikesAndCollection;

  /// Text shown in message screen to show new followers
  ///
  /// In en, this message translates to:
  /// **'New followers'**
  String get messageNewFollowers;

  /// Text shown in message screen to show comments and @
  ///
  /// In en, this message translates to:
  /// **'Comments & @'**
  String get messageCommentsAndAt;

  /// Text shown in message screen to show no messages
  ///
  /// In en, this message translates to:
  /// **'No messages at the moment'**
  String get messageNoMessages;

  /// Text shown in trending screen to show more
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get trendingMoreText;

  /// Text shown in trending screen to show no posts
  ///
  /// In en, this message translates to:
  /// **'No posts yet'**
  String get trendingNoPostsText;

  /// Text shown in comments screen to show total comments
  ///
  /// In en, this message translates to:
  /// **'Comments {count}'**
  String commentsTotalAapBar(int count);

  /// Text shown in comments screen to show author
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get commentsAuthorlable;

  /// Text shown in comments screen to show reply
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get commentsReplylable;

  /// Text shown in comments screen to show view more replies
  ///
  /// In en, this message translates to:
  /// **'View {count} replies'**
  String commentsViewMoreReplyText(int count);

  /// Text shown in comments screen to show placeholder
  ///
  /// In en, this message translates to:
  /// **'Write a comment...'**
  String get commentsPalceholderText;

  /// Text shown in drawer screen to show placeholder
  ///
  /// In en, this message translates to:
  /// **'Discover Friend'**
  String get drawerDiscoverFriend;

  /// Text shown in drawer screen to show placeholder
  ///
  /// In en, this message translates to:
  /// **'My Comments'**
  String get drawerMyComment;

  /// Text shown in drawer screen to show placeholder
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get drawerHistory;

  /// Text shown in drawer screen to show placeholder
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get drawerScan;

  /// Text shown in drawer screen to show placeholder
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get drawerSetting;

  /// Text displaying statis Likes text
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get likesText;

  /// Text shown in post footer section that display count of likes
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} like} other{{count} likes}}'**
  String likesCountText(int count);

  /// No description provided for @likedByText.
  ///
  /// In en, this message translates to:
  /// **'Liked by {userName} and {count, plural, =1{{count} other} other{{count} others}}'**
  String likedByText(String userName, int count);

  /// No description provided for @likeText.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get likeText;

  /// No description provided for @unlikeText.
  ///
  /// In en, this message translates to:
  /// **'Unlike'**
  String get unlikeText;

  /// Text shown in post footer section that display short count of likes
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String likesCountTextShort(int count);

  /// No description provided for @originalAudioText.
  ///
  /// In en, this message translates to:
  /// **'Original audio'**
  String get originalAudioText;

  /// No description provided for @discardEditsText.
  ///
  /// In en, this message translates to:
  /// **'Discard Edits'**
  String get discardEditsText;

  /// No description provided for @discardText.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardText;

  /// No description provided for @doneText.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneText;

  /// No description provided for @draftEmpty.
  ///
  /// In en, this message translates to:
  /// **'Draft empty'**
  String get draftEmpty;

  /// No description provided for @errorText.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorText;

  /// No description provided for @uploadText.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get uploadText;

  /// No description provided for @loseAllEditsText.
  ///
  /// In en, this message translates to:
  /// **'If you go back now, you will loose all the edits you have made.'**
  String get loseAllEditsText;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save Draft'**
  String get saveDraft;

  /// No description provided for @successfullySavedText.
  ///
  /// In en, this message translates to:
  /// **'Successfully saved'**
  String get successfullySavedText;

  /// No description provided for @tapToTypeText.
  ///
  /// In en, this message translates to:
  /// **'Tap to type...'**
  String get tapToTypeText;

  /// No description provided for @noPostsText.
  ///
  /// In en, this message translates to:
  /// **'No Posts Yet!'**
  String get noPostsText;

  /// No description provided for @noPostFoundText.
  ///
  /// In en, this message translates to:
  /// **'No post found!'**
  String get noPostFoundText;

  /// No description provided for @addCommentText.
  ///
  /// In en, this message translates to:
  /// **'Add a comment'**
  String get addCommentText;

  /// No description provided for @noChatsText.
  ///
  /// In en, this message translates to:
  /// **'No chats yet!'**
  String get noChatsText;

  /// No description provided for @startChatText.
  ///
  /// In en, this message translates to:
  /// **'Start a chat'**
  String get startChatText;

  /// No description provided for @deleteCommentText.
  ///
  /// In en, this message translates to:
  /// **'Delete comment'**
  String get deleteCommentText;

  /// No description provided for @commentDeleteConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this comment?'**
  String get commentDeleteConfirmationText;

  /// No description provided for @deleteMessageText.
  ///
  /// In en, this message translates to:
  /// **'Delete message'**
  String get deleteMessageText;

  /// No description provided for @messageDeleteConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this message?'**
  String get messageDeleteConfirmationText;

  /// No description provided for @deleteChatText.
  ///
  /// In en, this message translates to:
  /// **'Delete chat'**
  String get deleteChatText;

  /// No description provided for @chatDeleteConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this chat?'**
  String get chatDeleteConfirmationText;

  /// No description provided for @deleteReelText.
  ///
  /// In en, this message translates to:
  /// **'Delete Reel'**
  String get deleteReelText;

  /// No description provided for @reelDeleteConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this Reel?'**
  String get reelDeleteConfirmationText;

  /// No description provided for @deleteStoryText.
  ///
  /// In en, this message translates to:
  /// **'Delete story'**
  String get deleteStoryText;

  /// No description provided for @storyDeleteConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this story?'**
  String get storyDeleteConfirmationText;

  /// No description provided for @commentText.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get commentText;

  /// No description provided for @commentsText.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get commentsText;

  /// No description provided for @noCommentsText.
  ///
  /// In en, this message translates to:
  /// **'No comments'**
  String get noCommentsText;

  /// Text shown under the post caption
  ///
  /// In en, this message translates to:
  /// **'View all {count} comments'**
  String seeAllComments(int count);

  /// Text shown under the first storie in stories list view marked as your story
  ///
  /// In en, this message translates to:
  /// **'Your story'**
  String get yourStoryLabel;

  /// Text displaying static Posts text
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get postsText;

  /// No description provided for @followUser.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get followUser;

  /// No description provided for @followingUser.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get followingUser;

  /// Text displaying static Followers text
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followersText;

  /// Text displaying static Following text
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get followingsText;

  /// No description provided for @followersCountText.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} follower} other{{count} followers}}'**
  String followersCountText(int count);

  /// No description provided for @followingsCountText.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} following}}'**
  String followingsCountText(int count);

  /// Text describing the count of posts
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Post} other{Posts}}'**
  String postsCount(int count);

  /// Text shown in app bar in user all posts screen
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get profilePostsAppBarTitle;

  /// Text describing the count of posts
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Follower} other{Followers}}'**
  String followersCount(int count);

  /// Text describing the count of user followings
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Following} other{Followings}}'**
  String followingsCount(int count);

  /// No description provided for @optionsText.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get optionsText;

  /// No description provided for @viewProfileText.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get viewProfileText;

  /// Text shown in account view to edit profile
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfileText;

  /// No description provided for @editingText.
  ///
  /// In en, this message translates to:
  /// **'Editing'**
  String get editingText;

  /// Text shown in post edit view to edit post
  ///
  /// In en, this message translates to:
  /// **'Edit post'**
  String get editPostText;

  /// Text shown in account view to share profile
  ///
  /// In en, this message translates to:
  /// **'Share profile'**
  String get shareProfileText;

  /// Tooltip text shown in post popup to share post
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get sharePostText;

  /// No description provided for @sharePostCaptionHintText.
  ///
  /// In en, this message translates to:
  /// **'Add a message...'**
  String get sharePostCaptionHintText;

  /// No description provided for @sendText.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendText;

  /// No description provided for @sendSeparatelyText.
  ///
  /// In en, this message translates to:
  /// **'Send separately'**
  String get sendSeparatelyText;

  /// Text shown in account view to add new story
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get addStoryText;

  /// Text shown on sponsored post indicating that the post is sponsored by author
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get sponsoredPostText;

  /// Text shown on sponsored post telling that this action will navigate user to author instagram profile
  ///
  /// In en, this message translates to:
  /// **'Visit Instagram Profile'**
  String get visitSponsoredInstagramProfile;

  /// Text shown on sponsored post telling that this action will navigate user to author profile
  ///
  /// In en, this message translates to:
  /// **'Visit Instagram Profile'**
  String get visitSponsoredPostAuthorProfileText;

  /// Text shown in a floating action promo in user profile when was navigated from sponsored post
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get learnMoreAboutUserPromoText;

  /// Text shown in a floating action promo in user profile when was navigated from sponsored post
  ///
  /// In en, this message translates to:
  /// **'Go to website'**
  String get visitUserPromoWebsiteText;

  /// Text shown in modal bottom sheet to cancel current following to user
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get cancelFollowingText;

  /// Header text shown in divider block when user have seen all recent posts
  ///
  /// In en, this message translates to:
  /// **'You are all caught up'**
  String get haveSeenAllRecentPosts;

  /// Body text shown in divider block when user have seen all recent posts in past 3 days
  ///
  /// In en, this message translates to:
  /// **'You have seen all new posts from the past 3 days.'**
  String get haveSeenAllRecentPostsInPast3Days;

  /// Text shown in a suggested section block.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you'**
  String get suggestedForYouText;

  /// No description provided for @othersText.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{} =1{{count} other} other{{count} others}}'**
  String othersText(int count);

  /// No description provided for @newPostText.
  ///
  /// In en, this message translates to:
  /// **'New post'**
  String get newPostText;

  /// No description provided for @newAvatarImageText.
  ///
  /// In en, this message translates to:
  /// **'New avatar image'**
  String get newAvatarImageText;

  /// No description provided for @writeCaptionText.
  ///
  /// In en, this message translates to:
  /// **'Write caption...'**
  String get writeCaptionText;

  /// No description provided for @logOutText.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOutText;

  /// No description provided for @logOutConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logOutConfirmationText;

  /// No description provided for @notShowAgainText.
  ///
  /// In en, this message translates to:
  /// **'Do not show again'**
  String get notShowAgainText;

  /// No description provided for @blockPostAuthorText.
  ///
  /// In en, this message translates to:
  /// **'Block post author'**
  String get blockPostAuthorText;

  /// No description provided for @blockAuthorText.
  ///
  /// In en, this message translates to:
  /// **'Block author'**
  String get blockAuthorText;

  /// No description provided for @blockAuthorConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to block this author?'**
  String get blockAuthorConfirmationText;

  /// No description provided for @blockText.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get blockText;

  /// No description provided for @refreshText.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refreshText;

  /// No description provided for @noReelsFoundText.
  ///
  /// In en, this message translates to:
  /// **'No Reels Yet'**
  String get noReelsFoundText;

  /// No description provided for @publishText.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publishText;

  /// No description provided for @searchText.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchText;

  /// No description provided for @addMessageText.
  ///
  /// In en, this message translates to:
  /// **'Add message'**
  String get addMessageText;

  /// No description provided for @messageText.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageText;

  /// No description provided for @editPictureText.
  ///
  /// In en, this message translates to:
  /// **'Edit picture'**
  String get editPictureText;

  /// No description provided for @requiredFieldText.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredFieldText;

  /// No description provided for @passwordLengthErrorText.
  ///
  /// In en, this message translates to:
  /// **'Password should contain at least {count} characters'**
  String passwordLengthErrorText(int characters, Object count);

  /// No description provided for @changeText.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeText;

  /// No description provided for @changePhotoText.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhotoText;

  /// No description provided for @fullNameEditDescription.
  ///
  /// In en, this message translates to:
  /// **'Help people discover your account by using the name yor are known by: either your full name, nickname, or business name.\n\nYou can only change your name twice within 14 days.'**
  String get fullNameEditDescription;

  /// No description provided for @usernameEditDescription.
  ///
  /// In en, this message translates to:
  /// **'You will be able to change your username back to {username} for another 14 days'**
  String usernameEditDescription(String username);

  /// No description provided for @profileInfoEditConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change your {changeType} to {newUsername} ?'**
  String profileInfoEditConfirmationText(String newUsername, String changeType);

  /// No description provided for @profileInfoChangePeriodText.
  ///
  /// In en, this message translates to:
  /// **'You can change your {changeType} only twice in {count} days '**
  String profileInfoChangePeriodText(String changeType, int count);

  /// No description provided for @forgotPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordText;

  /// No description provided for @recoveryPasswordText.
  ///
  /// In en, this message translates to:
  /// **'Password recovery'**
  String get recoveryPasswordText;

  /// No description provided for @orText.
  ///
  /// In en, this message translates to:
  /// **'Or'**
  String get orText;

  /// No description provided for @signInWithText.
  ///
  /// In en, this message translates to:
  /// **'Sign in with {provider}'**
  String signInWithText(String provider);

  /// No description provided for @goBackConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to go back?'**
  String get goBackConfirmationText;

  /// No description provided for @goBackText.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBackText;

  /// No description provided for @furtherText.
  ///
  /// In en, this message translates to:
  /// **'Furhter'**
  String get furtherText;

  /// No description provided for @somethingWentWrongText.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong!'**
  String get somethingWentWrongText;

  /// No description provided for @failedToCreateStoryText.
  ///
  /// In en, this message translates to:
  /// **'Failed to create story'**
  String get failedToCreateStoryText;

  /// No description provided for @successfullyCreatedStoryText.
  ///
  /// In en, this message translates to:
  /// **'Successfully created story!'**
  String get successfullyCreatedStoryText;

  /// No description provided for @createText.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createText;

  /// No description provided for @reelText.
  ///
  /// In en, this message translates to:
  /// **'Reel'**
  String get reelText;

  /// No description provided for @postText.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get postText;

  /// No description provided for @storyText.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get storyText;

  /// No description provided for @removeText.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeText;

  /// No description provided for @removeFollowerText.
  ///
  /// In en, this message translates to:
  /// **'Remove follower'**
  String get removeFollowerText;

  /// No description provided for @removeFollowerConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove follower?'**
  String get removeFollowerConfirmationText;

  /// No description provided for @deletePostText.
  ///
  /// In en, this message translates to:
  /// **'Delete post'**
  String get deletePostText;

  /// No description provided for @deletePostConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this post?'**
  String get deletePostConfirmationText;

  /// No description provided for @cancelText.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelText;

  /// No description provided for @captionText.
  ///
  /// In en, this message translates to:
  /// **'Caption'**
  String get captionText;

  /// No description provided for @noCameraFoundText.
  ///
  /// In en, this message translates to:
  /// **'No camera found!'**
  String get noCameraFoundText;

  /// No description provided for @videoText.
  ///
  /// In en, this message translates to:
  /// **'VIDEO'**
  String get videoText;

  /// No description provided for @photoText.
  ///
  /// In en, this message translates to:
  /// **'PHOTO'**
  String get photoText;

  /// No description provided for @clearImagesText.
  ///
  /// In en, this message translates to:
  /// **'Clear selected images'**
  String get clearImagesText;

  /// No description provided for @galleryText.
  ///
  /// In en, this message translates to:
  /// **'GALLERY'**
  String get galleryText;

  /// No description provided for @deletingText.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deletingText;

  /// No description provided for @notFoundingCameraText.
  ///
  /// In en, this message translates to:
  /// **'No secondary camera found'**
  String get notFoundingCameraText;

  /// No description provided for @holdButtonText.
  ///
  /// In en, this message translates to:
  /// **'Press and hold to record'**
  String get holdButtonText;

  /// No description provided for @noMediaFound.
  ///
  /// In en, this message translates to:
  /// **'There is no media'**
  String get noMediaFound;

  /// No description provided for @acceptAllPermissionsText.
  ///
  /// In en, this message translates to:
  /// **'Failed! accept all access permissions.'**
  String get acceptAllPermissionsText;

  /// No description provided for @noLastMessagesText.
  ///
  /// In en, this message translates to:
  /// **'No last messages'**
  String get noLastMessagesText;

  /// No description provided for @onlineText.
  ///
  /// In en, this message translates to:
  /// **'online'**
  String get onlineText;

  /// No description provided for @moreText.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreText;

  /// No description provided for @noAccountText.
  ///
  /// In en, this message translates to:
  /// **'Do not have an account?'**
  String get noAccountText;

  /// No description provided for @alreadyHaveAccountText.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccountText;

  /// No description provided for @nameText.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameText;

  /// No description provided for @usernameText.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameText;

  /// No description provided for @bioPlaceholderText.
  ///
  /// In en, this message translates to:
  /// **'Write a bio...'**
  String get bioPlaceholderText;

  /// No description provided for @forgotPasswordEmailConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Email verification'**
  String get forgotPasswordEmailConfirmationText;

  /// No description provided for @verificationTokenSentText.
  ///
  /// In en, this message translates to:
  /// **'Verification token sent to {email}'**
  String verificationTokenSentText(String email);

  /// No description provided for @changePasswordSuccessText.
  ///
  /// In en, this message translates to:
  /// **'Password of {email} Change Successfully'**
  String changePasswordSuccessText(String email);

  /// No description provided for @emailText.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailText;

  /// No description provided for @otpText.
  ///
  /// In en, this message translates to:
  /// **'Reset token'**
  String get otpText;

  /// No description provided for @changePasswordText.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePasswordText;

  /// No description provided for @passwordText.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordText;

  /// No description provided for @newPasswordText.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordText;

  /// No description provided for @loginText.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginText;

  /// No description provided for @signUpText.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUpText;

  /// No description provided for @bioText.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bioText;

  /// No description provided for @postUnavailableText.
  ///
  /// In en, this message translates to:
  /// **'Post unavailable'**
  String get postUnavailableText;

  /// No description provided for @postUnavailableDescriptionText.
  ///
  /// In en, this message translates to:
  /// **'This post is unavailable'**
  String get postUnavailableDescriptionText;

  /// No description provided for @editText.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editText;

  /// No description provided for @editedText.
  ///
  /// In en, this message translates to:
  /// **'edited'**
  String get editedText;

  /// No description provided for @deleteText.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteText;

  /// No description provided for @replyText.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get replyText;

  /// No description provided for @replyToText.
  ///
  /// In en, this message translates to:
  /// **'Reply to {username}'**
  String replyToText(Object username);

  /// No description provided for @replyingToText.
  ///
  /// In en, this message translates to:
  /// **'Replying to {username}'**
  String replyingToText(String username);

  /// No description provided for @themeText.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeText;

  /// The option to use system-wide theme in the theme selector menu
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemOption;

  /// The option for light mode in the theme selector menu
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightModeOption;

  /// The option for dark mode in the theme selector menu
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkModeOption;

  /// No description provided for @languageText.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageText;

  /// No description provided for @ruOptionText.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get ruOptionText;

  /// No description provided for @enOptionText.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get enOptionText;

  /// Represents a text of seconds ago
  ///
  /// In en, this message translates to:
  /// **'{seconds, plural, =1{1 second ago} other{{seconds} seconds ago}}'**
  String secondsAgo(int seconds);

  /// Represents a text of minutes ago
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute ago} other{{minutes} minutes ago}}'**
  String minutesAgo(int minutes);

  /// Represents a text of hours ago
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{1 hour ago} other{{hours} hours ago}}'**
  String hoursAgo(int hours);

  /// Represents a text of days ago
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day ago} other{{days} days ago}}'**
  String daysAgo(int days);

  /// Represents a text of weeks ago
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =1{1 week ago} other{{weeks} weeks ago}}'**
  String weeksAgo(int weeks);

  /// Represents a text of months ago
  ///
  /// In en, this message translates to:
  /// **'{months, plural, =1{1 month ago} other{{months} months ago}}'**
  String monthsAgo(int months);

  /// Represents a text of years ago
  ///
  /// In en, this message translates to:
  /// **'{years, plural, =1{1 year ago} other{{years} years ago}}'**
  String yearsAgo(int years);

  /// Text displayed when a network error occurs.
  ///
  /// In en, this message translates to:
  /// **'A network error has occurred.\nCheck your connection and try again.'**
  String get networkError;

  /// Text displayed on the refresh button when a network error occurs.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get networkErrorButton;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'zh': return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
