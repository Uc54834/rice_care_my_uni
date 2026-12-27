import 'package:flutter/material.dart';

import '../widgets/app_language_selector.dart';

/// Static, localized UI labels shared across the Disease Information screen.
class DiseasePageCopy {
  final String pageTitle;
  final String backTooltip;
  final String backToResults;
  final String descriptionTitle;
  final String defaultSymptomsTitle;
  final String defaultCausesTitle;
  final String defaultTreatmentTitle;
  final String defaultPreventionTitle;
  final String chemicalControlBadge;
  final String healthyBadge;

  const DiseasePageCopy({
    required this.pageTitle,
    required this.backTooltip,
    required this.backToResults,
    required this.descriptionTitle,
    required this.defaultSymptomsTitle,
    required this.defaultCausesTitle,
    required this.defaultTreatmentTitle,
    required this.defaultPreventionTitle,
    required this.chemicalControlBadge,
    required this.healthyBadge,
  });

  static DiseasePageCopy forLanguage(AppLanguage language) {
    switch (language) {
      case AppLanguage.sinhala:
        return const DiseasePageCopy(
          pageTitle: 'රෝග තොරතුරු',
          backTooltip: 'ආපසු',
          backToResults: 'ප්‍රතිඵල වෙත ආපසු',
          descriptionTitle: 'රෝග විස්තරය',
          defaultSymptomsTitle: 'රෝග ලක්ෂණ',
          defaultCausesTitle: 'හේතු',
          defaultTreatmentTitle: 'ප්‍රතිකාර සහ කළමනාකරණය',
          defaultPreventionTitle: 'වැළැක්වීම',
          chemicalControlBadge: 'රසායනික පාලනය — විකල්ප 3ක්',
          healthyBadge: 'නිරෝගී වගා නඩත්තුව',
        );
      case AppLanguage.tamil:
        return const DiseasePageCopy(
          pageTitle: 'நோய் தகவல்கள்',
          backTooltip: 'பின்னால்',
          backToResults: 'முடிவுகளுக்குத் திரும்பு',
          descriptionTitle: 'நோய் விளக்கம்',
          defaultSymptomsTitle: 'அறிகுறிகள்',
          defaultCausesTitle: 'காரணங்கள்',
          defaultTreatmentTitle: 'சிகிச்சை மற்றும் மேலாண்மை',
          defaultPreventionTitle: 'தடுப்பு நடவடிக்கைகள்',
          chemicalControlBadge: 'இரசாயனக் கட்டுப்பாடு — 3 விருப்பங்கள்',
          healthyBadge: 'ஆரோக்கியமான பயிர் பராமரிப்பு',
        );
      case AppLanguage.english:
        return const DiseasePageCopy(
          pageTitle: 'Disease Information',
          backTooltip: 'Back',
          backToResults: 'Back to Results',
          descriptionTitle: 'Disease Description',
          defaultSymptomsTitle: 'Symptoms',
          defaultCausesTitle: 'Causes',
          defaultTreatmentTitle: 'Treatment and Management',
          defaultPreventionTitle: 'Prevention',
          chemicalControlBadge: 'Chemical control — 3 options',
          healthyBadge: 'Healthy crop care guidance',
        );
    }
  }
}

/// Complete localized content for one RiceCare disease/crop class.
class DiseaseInfoContent {
  final String canonicalKey;
  final String displayName;
  final String description;
  final String symptomsTitle;
  final List<String> symptoms;
  final String causesTitle;
  final String causes;
  final String treatmentTitle;
  final List<String> chemicalOptions;
  final List<String> managementNotes;
  final String? safetyWarning;
  final String preventionTitle;
  final List<String> prevention;
  final bool isHealthy;
  final IconData fallbackIcon;
  final Color fallbackBackground;

  const DiseaseInfoContent({
    required this.canonicalKey,
    required this.displayName,
    required this.description,
    required this.symptomsTitle,
    required this.symptoms,
    required this.causesTitle,
    required this.causes,
    required this.treatmentTitle,
    required this.chemicalOptions,
    this.managementNotes = const [],
    this.safetyWarning,
    required this.preventionTitle,
    required this.prevention,
    this.isHealthy = false,
    required this.fallbackIcon,
    required this.fallbackBackground,
  });

  bool get hasChemicalControl => !isHealthy && chemicalOptions.length == 3;
}

/// Verified Sri Lankan Department of Agriculture (DOA) / RRDI guidance for all
/// four RiceCare classification outputs.
class DiseaseData {
  const DiseaseData._();

  static const String _deadHeartKey = 'Dead Heart';
  static const String _whiteHeadKey = 'White Head';
  static const String _neckBlastKey = 'Neck Blast';
  static const String _healthyRiceKey = 'Healthy Rice';

  // Official DOA/RRDI recommended insecticides for Yellow Stem Borer.
  // Source: Sri Lanka Department of Agriculture / RRDI Pesticide Recommendations.
  static const List<String> _stemBorerChemicals = [
    'Chlorantraniliprole 20% + Thiamethoxam 20% WG',
    'Fipronil 0.3% GR',
    'Thiocyclam 4% GR',
  ];

  // Official DOA/RRDI recommended fungicides for Rice Blast (incl. Neck Blast).
  // Source: Sri Lanka Department of Agriculture / RRDI Rice Blast Leaflet.
  static const List<String> _neckBlastChemicals = [
    'Tricyclazole 75% WP',
    'Isoprothiolane 400 g/l EC',
    'Tebuconazole 250 g/l EC',
  ];

  static DiseaseInfoContent getInfo(String rawDisease, AppLanguage language) {
    final normalized = rawDisease.trim().toLowerCase();
    if (normalized == _deadHeartKey.toLowerCase()) {
      return _deadHeart(language);
    }
    if (normalized == _whiteHeadKey.toLowerCase()) {
      return _whiteHead(language);
    }
    if (normalized == _neckBlastKey.toLowerCase()) {
      return _neckBlast(language);
    }
    if (normalized == _healthyRiceKey.toLowerCase()) {
      return _healthyRice(language);
    }
    return _unknownFallback(rawDisease, language);
  }

  static DiseaseInfoContent _deadHeart(AppLanguage language) {
    switch (language) {
      case AppLanguage.sinhala:
        return const DiseaseInfoContent(
          canonicalKey: _deadHeartKey,
          displayName: 'මළ හදවත (Dead Heart)',
          description: 'වී පැළයේ වර්ධන අවධියේදී කඳ සිදුරු කරන පණුවන් (Yellow Stem Borer) කඳ ඇතුළත ආහාරයට ගැනීම නිසා මධ්‍ය අංකුරය වියළී මියයාම මළ හදවත ලෙස හැඳින්වේ.',
          symptomsTitle: 'රෝග ලක්ෂණ',
          symptoms: [
            'මධ්‍ය ගොබය කහ පැහැ වී පසුව වියළී මිය යයි',
            'මියගිය මධ්‍ය අංකුරය පහසුවෙන් ඇද ගත හැක',
            'කඳේ පහළ කොටසේ කුඩා සිදුරු දැකිය හැක',
          ],
          causesTitle: 'හේතු',
          causes: 'ප්‍රධාන වශයෙන් කහ කඳ සිදුරු කරන පණුවාගේ (Scirpophaga incertulas) කීටයන් වී කඳ තුළ ආහාරයට ගනිමින් වර්ධන කොටස විනාශ කිරීම නිසා ඇතිවේ.',
          treatmentTitle: 'ප්‍රතිකාර සහ කළමනාකරණය',
          chemicalOptions: _stemBorerChemicals,
          safetyWarning: 'කෘෂිකර්ම දෙපාර්තමේන්තුවේ නිර්දේශ අනුව හානිය 10% (Dead Hearts) ඉක්මවූ විට පමණක්, ප්‍රාදේශීය කෘෂිකර්ම නිලධාරියාගේ උපදෙස් මත රසායනික ද්‍රව්‍ය භාවිත කරන්න. වර්තමාන ලේබලය, ආරක්ෂිත උපකරණ සහ අස්වැන්න නෙළීමට පෙර කාලය (PHI) අනුගමනය කරන්න.',
          preventionTitle: 'වැළැක්වීම',
          prevention: [
            'අස්වැන්න නෙළූ පසු ඉතිරි කඳන් සහ වල්පැළ විනාශ කර සීසාන්න',
            'අධික නයිට්‍රජන් පොහොර භාවිතයෙන් වළකින්න',
            'නිරන්තර ක්ෂේත්‍ර පරීක්ෂාව සහ සමගාමී වගා කාලසටහන් අනුගමනය කරන්න',
          ],
          fallbackIcon: Icons.grass_outlined,
          fallbackBackground: Color(0xFFEAF3E2),
        );
      case AppLanguage.tamil:
        return const DiseaseInfoContent(
          canonicalKey: _deadHeartKey,
          displayName: 'தண்டுத் துளைப்பான் (Dead Heart)',
          description: 'நெல் வளரும் பருவத்தில் தண்டுத் துளைப்பான் புழுக்கள் தண்டின் உள்ளே துளையிட்டுத் தின்பதால் நடுக்குருத்து காய்ந்து இறப்பதே "டெட் ஹார்ட்" எனப்படுகிறது.',
          symptomsTitle: 'அறிகுறிகள்',
          symptoms: [
            'நடுக்குருத்து மஞ்சள் நிறமாக மாறி பின்னர் காய்ந்துவிடும்',
            'காய்ந்த நடுக்குருத்தை எளிதில் இழுத்துப் பிரிக்க முடியும்',
            'தண்டின் அடிப்பகுதியில் சிறிய துளைகள் காணப்படும்',
          ],
          causesTitle: 'காரணங்கள்',
          causes: 'மஞ்சள் தண்டுத் துளைப்பான் (Scirpophaga incertulas) புழுக்கள் தண்டிற்குள் சென்று நடுக்குருத்திற்குச் செல்லும் ஊட்டச்சத்தைத் துண்டிப்பதால் ஏற்படுகிறது.',
          treatmentTitle: 'சிகிச்சை மற்றும் மேலாண்மை',
          chemicalOptions: _stemBorerChemicals,
          safetyWarning: 'உள்ளூர் வேளாண் அதிகாரியின் பரிந்துரை மற்றும் சேதம் 10% (Dead Hearts) அளவைத் தாண்டும் போது மட்டுமே இரசாயனங்களைப் பயன்படுத்தவும். தற்போதைய இலங்கை தயாரிப்பு லேபிள், பாதுகாப்பு உபகரணங்கள் மற்றும் அறுவடைக்கு முந்தைய இடைவெளியைப் (PHI) பின்பற்றவும்.',
          preventionTitle: 'தடுப்பு நடவடிக்கைகள்',
          prevention: [
            'அறுவடைக்குப் பின் பயிர் கழிவுகளை அகற்றி வயலை உழவு செய்யவும்',
            'அதிகப்படியான நைட்ரஜன் உரம் இடுவதைத் தவிர்க்கவும்',
            'வயலைத் தொடர்ந்து கண்காணித்து ஒரே நேரத்தில் நடவு செய்யவும்',
          ],
          fallbackIcon: Icons.grass_outlined,
          fallbackBackground: Color(0xFFEAF3E2),
        );
      case AppLanguage.english:
        return const DiseaseInfoContent(
          canonicalKey: _deadHeartKey,
          displayName: 'Dead Heart',
          description: 'Dead heart occurs during the vegetative stage when stem borer larvae bore into the rice stem, causing the central shoot to dry up and die.',
          symptomsTitle: 'Symptoms',
          symptoms: [
            'Central leaf whorl turns yellow and dries up',
            'Affected central shoot can be pulled out easily',
            'Small entry holes visible near the base of the stem',
          ],
          causesTitle: 'Causes',
          causes: 'Caused mainly by yellow stem borer larvae (Scirpophaga incertulas) feeding inside the rice stem and cutting off nutrients to the growing shoot.',
          treatmentTitle: 'Treatment and Management',
          chemicalOptions: _stemBorerChemicals,
          safetyWarning: 'Use chemicals only when recommended by local agricultural officers and when field damage reaches the official Sri Lanka DOA threshold (10% dead hearts). Follow the current approved product label, protective equipment and pre-harvest interval (PHI).',
          preventionTitle: 'Prevention',
          prevention: [
            'Plough fields after harvest to destroy stubble and hidden larvae',
            'Avoid excessive nitrogen fertilizer application',
            'Monitor fields regularly and coordinate planting schedules',
          ],
          fallbackIcon: Icons.grass_outlined,
          fallbackBackground: Color(0xFFEAF3E2),
        );
    }
  }

  static DiseaseInfoContent _whiteHead(AppLanguage language) {
    switch (language) {
      case AppLanguage.sinhala:
        return const DiseaseInfoContent(
          canonicalKey: _whiteHeadKey,
          displayName: 'සුදු කරල් (White Head)',
          description: 'කඳ සිදුරු කරන පණුවන්ගේ කීටයන් වී කඳට හානි කිරීම නිසා ප්‍රජනන අවධියේදී සුදු පැහැති, හිස් බොල් කරල් හටගැනීම සුදු කරල් ලෙස හැඳින්වේ.',
          symptomsTitle: 'රෝග ලක්ෂණ',
          symptoms: [
            'කරල් සුදු පැහැයට හැරේ',
            'ධාන්‍ය හිස් හෝ බොල් වී පවතී',
            'හානි වූ කඳන් පහසුවෙන් කැඩී යයි',
          ],
          causesTitle: 'හේතු',
          causes: 'වී කඳ ඇතුළත ආහාරයට ගන්නා කහ කඳ සිදුරු කරන පණුවාගේ (Scirpophaga incertulas) කීටයන් නිසා ඇතිවේ; මුල් අවධියේ හානිය මළ හදවතට හේතු වේ.',
          treatmentTitle: 'ප්‍රතිකාර සහ කළමනාකරණය',
          chemicalOptions: _stemBorerChemicals,
          safetyWarning: 'කෘෂිකර්ම දෙපාර්තමේන්තුවේ නිර්දේශ අනුව හානිය 5% (White Heads) ඉක්මවූ විට පමණක්, ප්‍රාදේශීය කෘෂිකර්ම නිලධාරියාගේ උපදෙස් මත රසායනික ද්‍රව්‍ය භාවිත කරන්න. වර්තමාන ලේබලය, ආරක්ෂිත උපකරණ සහ අස්වැන්න නෙළීමට පෙර කාලය (PHI) අනුගමනය කරන්න.',
          preventionTitle: 'වැළැක්වීම',
          prevention: [
            'හානි වූ කඳන් සහ වගා අපද්‍රව්‍ය ඉවත් කර විනාශ කරන්න',
            'අස්වැන්න නෙළූ පසු කුඹුරු සීසා වල්පැළ කළමනාකරණය කරන්න',
            'ක්ෂේත්‍රය නිතිපතා පරීක්ෂා කර සමගාමීව වගා කරන්න',
          ],
          fallbackIcon: Icons.grain_rounded,
          fallbackBackground: Color(0xFFF3F6E4),
        );
      case AppLanguage.tamil:
        return const DiseaseInfoContent(
          canonicalKey: _whiteHeadKey,
          displayName: 'வெண்கதிர் (White Head)',
          description: 'நெல் தண்டுத் துளைப்பான் புழுக்கள் தண்டைச் சேதப்படுத்துவதால் கதிர் உருவாகும் பருவத்தில் வெண்மையான, பதரான கதிர்கள் உருவாகின்றன.',
          symptomsTitle: 'அறிகுறிகள்',
          symptoms: [
            'கதிர்கள் வெண்மை நிறமாக மாறும்',
            'நெல்மணிகள் காலியாகவோ பதராகவோ இருக்கும்',
            'பாதிக்கப்பட்ட தண்டுகள் எளிதில் உடையும்',
          ],
          causesTitle: 'காரணங்கள்',
          causes: 'தண்டின் உள்ளே உண்ணும் மஞ்சள் தண்டுத் துளைப்பான் (Scirpophaga incertulas) புழுக்களால் ஏற்படுகிறது; ஆரம்பகட்டத் தாக்குதல் டெட் ஹார்ட்டை ஏற்படுத்தும்.',
          treatmentTitle: 'சிகிச்சை மற்றும் மேலாண்மை',
          chemicalOptions: _stemBorerChemicals,
          safetyWarning: 'உள்ளூர் வேளாண் அதிகாரியின் பரிந்துரை மற்றும் சேதம் 5% (White Heads) அளவைத் தாண்டும் போது மட்டுமே இரசாயனங்களைப் பயன்படுத்தவும். தற்போதைய இலங்கை தயாரிப்பு லேபிள், பாதுகாப்பு உபகரணங்கள் மற்றும் அறுவடைக்கு முந்தைய இடைவெளியைப் (PHI) பின்பற்றவும்.',
          preventionTitle: 'தடுப்பு நடவடிக்கைகள்',
          prevention: [
            'பாதிக்கப்பட்ட தண்டுகள் மற்றும் பயிர் கழிவுகளை அகற்றி அழிக்கவும்',
            'அறுவடைக்குப் பின் உழவு செய்து களைகளைக் கட்டுப்படுத்தவும்',
            'வயல்களைத் தொடர்ந்து கண்காணித்து ஒரே நேரத்தில் நடவு செய்யவும்',
          ],
          fallbackIcon: Icons.grain_rounded,
          fallbackBackground: Color(0xFFF3F6E4),
        );
      case AppLanguage.english:
        return const DiseaseInfoContent(
          canonicalKey: _whiteHeadKey,
          displayName: 'White Head',
          description: 'White, empty panicles develop when stem borer larvae damage the rice stem during the reproductive stage.',
          symptomsTitle: 'Symptoms',
          symptoms: [
            'Panicles turn white',
            'Grains remain empty or chaffy',
            'Affected stems may break easily',
          ],
          causesTitle: 'Causes',
          causes: 'Usually caused by rice stem borer larvae (Scirpophaga incertulas) feeding inside the stem; early attacks may cause dead hearts.',
          treatmentTitle: 'Treatment and Management',
          chemicalOptions: _stemBorerChemicals,
          safetyWarning: 'Use chemicals only when recommended by local agricultural officers and when field damage reaches the official Sri Lanka DOA threshold (5% white heads). Follow the current approved product label, protective equipment and pre-harvest interval (PHI).',
          preventionTitle: 'Prevention',
          prevention: [
            'Remove and destroy affected stems and crop residues',
            'Plough fields after harvest and manage weeds',
            'Monitor fields regularly and coordinate planting',
          ],
          fallbackIcon: Icons.grain_rounded,
          fallbackBackground: Color(0xFFF3F6E4),
        );
    }
  }

  static DiseaseInfoContent _neckBlast(AppLanguage language) {
    switch (language) {
      case AppLanguage.sinhala:
        return const DiseaseInfoContent(
          canonicalKey: _neckBlastKey,
          displayName: 'කරල් බෙල්ල කුණුවීම (Neck Blast)',
          description: 'කරල් බෙල්ල කුණුවීම යනු වී කරලේ පාදයට (බෙල්ලට) බලපාන දරුණු දිලීර රෝගයක් වන අතර, එය ධාන්‍ය පිරීම අඩාල කර අස්වැන්න විශාල ලෙස අඩු කරයි.',
          symptomsTitle: 'රෝග ලක්ෂණ',
          symptoms: [
            'කරලේ බෙල්ල කොටස අඳුරු දුඹුරු හෝ කළු පැහැ වී කුණු වේ',
            'කරල් දුර්වල වී බෙල්ලෙන් කඩා වැටේ',
            'ධාන්‍ය අර්ධ වශයෙන් පිරී හෝ සම්පූර්ණයෙන් බොල් වේ',
          ],
          causesTitle: 'හේතු',
          causes: 'Pyricularia oryzae (Magnaporthe oryzae) දිලීරය නිසා ඇතිවේ. අධික ආර්ද්‍රතාව, වැසි සහිත කාලගුණය, පිනි සහ අධික නයිට්‍රජන් පොහොර භාවිතය රෝග ව්‍යාප්තිය වැඩි කරයි.',
          treatmentTitle: 'ප්‍රතිකාර සහ කළමනාකරණය',
          chemicalOptions: _neckBlastChemicals,
          safetyWarning: 'කෘෂිකර්ම දෙපාර්තමේන්තුවේ (DOA/RRDI) නිර්දේශ සහ ප්‍රාදේශීය කෘෂිකර්ම නිලධාරියාගේ උපදෙස් මත පමණක් දිලීර නාශක භාවිත කරන්න. වර්තමාන ලේබලය, ආරක්ෂිත උපකරණ සහ අස්වැන්න නෙළීමට පෙර කාලය (PHI) තරයේ අනුගමනය කරන්න.',
          preventionTitle: 'වැළැක්වීම',
          prevention: [
            'රෝගයට ප්‍රතිරෝධී නිර්දේශිත වී ප්‍රභේද වගා කරන්න',
            'නයිට්‍රජන් පොහොර නිර්දේශිත මාත්‍රාවෙන් පමණක් යොදන්න',
            'හොඳ වාතාශ්‍රයක් සඳහා නිසි පරතරය සහ වල්පැළ කළමනාකරණය පවත්වා ගන්න',
          ],
          fallbackIcon: Icons.coronavirus_outlined,
          fallbackBackground: Color(0xFFEDF2E8),
        );
      case AppLanguage.tamil:
        return const DiseaseInfoContent(
          canonicalKey: _neckBlastKey,
          displayName: 'கழுத்து வெடிப்பு (Neck Blast)',
          description: 'கழுத்து வெடிப்பு என்பது நெல் கதிரின் அடிப்பகுதியைத் (கழுத்து) தாக்கும் தீவிர பூஞ்சை நோயாகும். இது தானியம் நிரம்புவதைத் தடுத்து மகசூலைக் குறைக்கிறது.',
          symptomsTitle: 'அறிகுறிகள்',
          symptoms: [
            'கதிரின் கழுத்துப் பகுதி கரும்பழுப்பு அல்லது கருப்பு நிறமாக மாறும்',
            'பாதிக்கப்பட்ட கதிர்கள் வலுவிழந்து ஒடிந்து தொங்கும்',
            'நெல்மணிகள் சரியாக நிரம்பாமல் பதராக மாறும்',
          ],
          causesTitle: 'காரணங்கள்',
          causes: 'Pyricularia oryzae (Magnaporthe oryzae) என்ற பூஞ்சையால் ஏற்படுகிறது. அதிக ஈரப்பதம், குளிரான மழை வானிலை மற்றும் அதிக நைட்ரஜன் உரம் இடுதல் நோயைத் தூண்டுகிறது.',
          treatmentTitle: 'சிகிச்சை மற்றும் மேலாண்மை',
          chemicalOptions: _neckBlastChemicals,
          safetyWarning: 'இலங்கை வேளாண்மைத் திணைக்களம் (DOA/RRDI) பரிந்துரைகள் மற்றும் உள்ளூர் வேளாண் அதிகாரியின் ஆலோசனையின் பேரில் மட்டுமே பூஞ்சைக்கொல்லிகளைப் பயன்படுத்தவும். தயாரிப்பு லேபிள், பாதுகாப்பு உபகரணங்கள் மற்றும் அறுவடைக்கு முந்தைய இடைவெளியைப் (PHI) பின்பற்றவும்.',
          preventionTitle: 'தடுப்பு நடவடிக்கைகள்',
          prevention: [
            'நோய் எதிர்ப்பு சக்தி கொண்ட பரிந்துரைக்கப்பட்ட நெல் இரகங்களைப் பயிரிடவும்',
            'பரிந்துரைக்கப்பட்ட அளவில் மட்டுமே நைட்ரஜன் உரம் இடவும்',
            'களைகளைக் கட்டுப்படுத்தி வயலில் நல்ல காற்றோட்டத்தைப் பராமரிக்கவும்',
          ],
          fallbackIcon: Icons.coronavirus_outlined,
          fallbackBackground: Color(0xFFEDF2E8),
        );
      case AppLanguage.english:
        return const DiseaseInfoContent(
          canonicalKey: _neckBlastKey,
          displayName: 'Neck Blast',
          description: 'Neck blast is a serious fungal disease that infects the base (neck) of the rice panicle, restricting nutrient flow and causing heavy yield loss.',
          symptomsTitle: 'Symptoms',
          symptoms: [
            'Dark brown to black lesion develops at the panicle neck',
            'Infected panicles weaken and break at the neck',
            'Grains become partially filled or completely chaffy',
          ],
          causesTitle: 'Causes',
          causes: 'Caused by the fungus Pyricularia oryzae (Magnaporthe oryzae). High humidity, prolonged dew, cool wet weather and excessive nitrogen favor rapid spread.',
          treatmentTitle: 'Treatment and Management',
          chemicalOptions: _neckBlastChemicals,
          safetyWarning: 'Apply fungicides only according to current Sri Lankan Department of Agriculture (DOA/RRDI) recommendations and advice from local agricultural officers. Follow approved product labels, protective equipment and pre-harvest interval (PHI).',
          preventionTitle: 'Prevention',
          prevention: [
            'Plant recommended blast-resistant rice varieties',
            'Avoid excessive nitrogen fertilizer; follow DOA guidelines',
            'Manage field weeds and maintain proper plant spacing for airflow',
          ],
          fallbackIcon: Icons.coronavirus_outlined,
          fallbackBackground: Color(0xFFEDF2E8),
        );
    }
  }

  static DiseaseInfoContent _healthyRice(AppLanguage language) {
    switch (language) {
      case AppLanguage.sinhala:
        return const DiseaseInfoContent(
          canonicalKey: _healthyRiceKey,
          displayName: 'නිරෝගී වී ශාකය (Healthy Rice)',
          description: 'ඔබගේ වී ශාකය නිරෝගී තත්ත්වයේ පවතී. දෘශ්‍ය රෝග ලක්ෂණ හෝ පළිබෝධ හානි හඳුනාගෙන නොමැති බැවින් රසායනික ප්‍රතිකාර අවශ්‍ය නොවේ.',
          symptomsTitle: 'නිරෝගී ලක්ෂණ',
          symptoms: [
            'කොළ දීප්තිමත් හා ඒකාකාර කොළ පැහැයෙන් යුක්තයි',
            'කඳන් ශක්තිමත්ව සහ සෘජුව වැඩී ඇත',
            'ලප, වියළීම් හෝ සුදු බොල් කරල් නොමැත',
          ],
          causesTitle: 'නිරෝගී වර්ධනයට හේතු',
          causes: 'සමබර පොහොර යෙදීම, නිසි ජල කළමනාකරණය, නිරෝගී බීජ භාවිතය සහ නියමිත වේලාවට ක්ෂේත්‍ර පරීක්ෂාව නිසා මෙම නිරෝගී තත්ත්වය පවත්වා ගත හැක.',
          treatmentTitle: 'වගා නඩත්තුව සහ රැකවරණය',
          chemicalOptions: [],
          managementNotes: [
            'රසායනික ප්‍රතිකාර අවශ්‍ය නොවේ',
            'වර්ධන අවධිය අනුව නිර්දේශිත ජල මට්ටම සහ පොහොර පවත්වා ගන්න',
            'හිතකර කෘමීන් ආරක්ෂා කිරීම සඳහා අනවශ්‍ය කෘමිනාශක ඉසීමෙන් වළකින්න',
          ],
          preventionTitle: 'අඛණ්ඩ ආරක්ෂක පියවර',
          prevention: [
            'රෝග හෝ පළිබෝධ ලක්ෂණ කලින් හඳුනා ගැනීමට සතියකට වරක් කුඹුර පරීක්ෂා කරන්න',
            'කුඹුර සහ නියර වල්පැළ වලින් තොරව පිරිසිදුව තබා ගන්න',
            'සමබර පෝෂණය සඳහා කෘෂිකර්ම දෙපාර්තමේන්තු උපදෙස් අනුගමනය කරන්න',
          ],
          isHealthy: true,
          fallbackIcon: Icons.eco_rounded,
          fallbackBackground: Color(0xFFE3F5E4),
        );
      case AppLanguage.tamil:
        return const DiseaseInfoContent(
          canonicalKey: _healthyRiceKey,
          displayName: 'ஆரோக்கியமான நெல் (Healthy Rice)',
          description: 'உங்கள் நெல் பயிர் ஆரோக்கியமாக உள்ளது. எந்தவித நோய் அல்லது பூச்சித் தாக்குதலும் கண்டறியப்படாததால் இரசாயனச் சிகிச்சை தேவையில்லை.',
          symptomsTitle: 'ஆரோக்கிய அறிகுறிகள்',
          symptoms: [
            'இலைகள் சீரான மற்றும் பசுமையான நிறத்தில் உள்ளன',
            'தண்டுகள் உறுதியாகவும் நேராகவும் வளர்ந்துள்ளன',
            'புள்ளிகள், காய்ந்த குருத்துகள் அல்லது வெண்கதிர்கள் இல்லை',
          ],
          causesTitle: 'ஆரோக்கிய வளர்ச்சிக்கான காரணிகள்',
          causes: 'சமச்சீரான உரமிடல், சரியான நீர் மேலாண்மை, தரமான விதைகள் மற்றும் வழக்கமான வயல் கண்காணிப்பு ஆகியவை பயிர் ஆரோக்கியத்தைக் காக்கின்றன.',
          treatmentTitle: 'பயிர் பராமரிப்பு மற்றும் மேலாண்மை',
          chemicalOptions: [],
          managementNotes: [
            'இரசாயனச் சிகிச்சை தேவையில்லை',
            'வளர்ச்சிப் பருவத்திற்கேற்ப நீர்மட்டத்தையும் உரத்தையும் பராமரிக்கவும்',
            'நன்மை செய்யும் பூச்சிகளைப் பாதுகாக்க தேவையற்ற பூச்சிக்கொல்லிகளைத் தவிர்க்கவும்',
          ],
          preventionTitle: 'தொடர் பாதுகாப்பு நடவடிக்கைகள்',
          prevention: [
            'நோய் அல்லது பூச்சிகளை முன்கூட்டியே கண்டறிய வாரந்தோறும் வயலை ஆய்வு செய்யவும்',
            'வயல் மற்றும் வரப்புகளைக் களைகள் இன்றி சுத்தமாக வைத்திருக்கவும்',
            'சமச்சீர் ஊட்டச்சத்திற்கு வேளாண்மைத் திணைக்கள ஆலோசனையைப் பின்பற்றவும்',
          ],
          isHealthy: true,
          fallbackIcon: Icons.eco_rounded,
          fallbackBackground: Color(0xFFE3F5E4),
        );
      case AppLanguage.english:
        return const DiseaseInfoContent(
          canonicalKey: _healthyRiceKey,
          displayName: 'Healthy Rice',
          description: 'Your rice crop appears healthy with no visible signs of disease or stem borer damage. Chemical treatment is not required.',
          symptomsTitle: 'Healthy Crop Signs',
          symptoms: [
            'Leaves are vibrant, uniform green without lesions',
            'Stems are firm, upright and vigorously growing',
            'No drying central shoots or empty white panicles',
          ],
          causesTitle: 'Factors Supporting Crop Health',
          causes: 'Balanced fertilization, proper water management, quality certified seed and timely field monitoring help maintain a healthy rice crop.',
          treatmentTitle: 'Crop Care and Maintenance',
          chemicalOptions: [],
          managementNotes: [
            'No chemical treatment is required for a healthy crop',
            'Maintain recommended water levels and nutrient timing for the growth stage',
            'Avoid unnecessary pesticide sprays to protect beneficial natural enemies',
          ],
          preventionTitle: 'Continued Best Practices',
          prevention: [
            'Inspect your field regularly each week for early pest or disease signs',
            'Keep bunds and irrigation channels free from weeds',
            'Follow Sri Lanka DOA guidance for balanced nutrition and water use',
          ],
          isHealthy: true,
          fallbackIcon: Icons.eco_rounded,
          fallbackBackground: Color(0xFFE3F5E4),
        );
    }
  }

  static DiseaseInfoContent _unknownFallback(
    String rawDisease,
    AppLanguage language,
  ) {
    switch (language) {
      case AppLanguage.sinhala:
        return DiseaseInfoContent(
          canonicalKey: rawDisease,
          displayName: rawDisease,
          description: 'මෙම තත්ත්වය සඳහා සවිස්තරාත්මක තොරතුරු දැනට නොමැත. නිවැරදි හඳුනාගැනීම සඳහා ප්‍රාදේශීය කෘෂිකර්ම නිලධාරියෙකු හමුවන්න.',
          symptomsTitle: 'රෝග ලක්ෂණ',
          symptoms: const [
            'හානි වූ ශාක කොටස් ප්‍රවේශමෙන් පරීක්ෂා කරන්න',
            'පැහැදිලි ඡායාරූප සමඟ කෘෂිකර්ම නිලධාරියාට පෙන්වන්න',
          ],
          causesTitle: 'හේතු',
          causes: 'නිශ්චිත හේතුව තහවුරු කර ගැනීමට ක්ෂේත්‍ර පරීක්ෂාව අවශ්‍ය වේ.',
          treatmentTitle: 'ප්‍රතිකාර සහ කළමනාකරණය',
          chemicalOptions: const [],
          managementNotes: const [
            'වෘත්තීය උපදෙස් ලැබෙන තුරු අනවශ්‍ය රසායනික ද්‍රව්‍ය භාවිතයෙන් වළකින්න',
          ],
          preventionTitle: 'වැළැක්වීම',
          prevention: const ['නිතිපතා කුඹුර පරීක්ෂා කර වල්පැළ කළමනාකරණය කරන්න'],
          fallbackIcon: Icons.help_outline_rounded,
          fallbackBackground: const Color(0xFFEAF5EC),
        );
      case AppLanguage.tamil:
        return DiseaseInfoContent(
          canonicalKey: rawDisease,
          displayName: rawDisease,
          description: 'இந்த நிலைக்கான விரிவான தகவல் தற்போது கிடைக்கவில்லை. துல்லியமான ஆலோசனைக்கு உள்ளூர் வேளாண் அதிகாரியை அணுகவும்.',
          symptomsTitle: 'அறிகுறிகள்',
          symptoms: const [
            'பாதிக்கப்பட்ட பயிர் பகுதிகளைக் கவனமாக ஆய்வு செய்யவும்',
            'தெளிவான படங்களுடன் வேளாண் அதிகாரியிடம் கலந்தாலோசிக்கவும்',
          ],
          causesTitle: 'காரணங்கள்',
          causes: 'சரியான காரணத்தை அறிய வயல் ஆய்வு அவசியம்.',
          treatmentTitle: 'சிகிச்சை மற்றும் மேலாண்மை',
          chemicalOptions: const [],
          managementNotes: const [
            'ஆலோசனை பெறும் வரை தேவையற்ற இரசாயனங்களைப் பயன்படுத்த வேண்டாம்',
          ],
          preventionTitle: 'தடுப்பு நடவடிக்கைகள்',
          prevention: const [
            'வயலைத் தொடர்ந்து கண்காணித்து களைகளைக் கட்டுப்படுத்தவும்',
          ],
          fallbackIcon: Icons.help_outline_rounded,
          fallbackBackground: const Color(0xFFEAF5EC),
        );
      case AppLanguage.english:
        return DiseaseInfoContent(
          canonicalKey: rawDisease,
          displayName: rawDisease,
          description: 'Detailed guidance for this classification is not currently available. Please consult your local agricultural officer for confirmation.',
          symptomsTitle: 'Symptoms',
          symptoms: const [
            'Inspect affected plant parts carefully in daylight',
            'Share clear photos with your local agricultural extension officer',
          ],
          causesTitle: 'Causes',
          causes: 'Field inspection is needed to confirm the exact cause.',
          treatmentTitle: 'Treatment and Management',
          chemicalOptions: const [],
          managementNotes: const [
            'Avoid applying pesticides until the issue is confirmed by an officer',
          ],
          preventionTitle: 'Prevention',
          prevention: const [
            'Monitor the field regularly and maintain clean bunds',
          ],
          fallbackIcon: Icons.help_outline_rounded,
          fallbackBackground: const Color(0xFFEAF5EC),
        );
    }
  }
}
