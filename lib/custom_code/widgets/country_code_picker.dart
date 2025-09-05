// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart'; // Imports other custom widgets

import 'index.dart'; // Imports other custom widgets

import 'package:flutter/services.dart'; // Required for FilteringTextInputFormatter

class CountryCodePicker extends StatefulWidget {
  const CountryCodePicker({
    super.key,
    this.width,
    this.height,
    this.radius,
  });

  final double? width;
  final double? height;
  final double? radius;

  @override
  State<CountryCodePicker> createState() => _CountryCodePickerState();
}

class _CountryCodePickerState extends State<CountryCodePicker> {
  String selectedFlag = '🇺🇸';
  String selectedDialCode = '+1';

  final List<Map<String, String>> countryOptions = const [
    {'flag': '🇦🇫', 'code': '+93'}, // Afghanistan
    {'flag': '🇦🇱', 'code': '+355'}, // Albania
    {'flag': '🇩🇿', 'code': '+213'}, // Algeria
    {'flag': '🇦🇸', 'code': '+1'}, // American Samoa
    {'flag': '🇦🇩', 'code': '+376'}, // Andorra
    {'flag': '🇦🇴', 'code': '+244'}, // Angola
    {'flag': '🇦🇮', 'code': '+1'}, // Anguilla
    {'flag': '🇦🇶', 'code': '+672'}, // Antarctica
    {'flag': '🇦🇬', 'code': '+1'}, // Antigua and Barbuda
    {'flag': '🇦🇷', 'code': '+54'}, // Argentina
    {'flag': '🇦🇲', 'code': '+374'}, // Armenia
    {'flag': '🇦🇼', 'code': '+297'}, // Aruba
    {'flag': '🇦🇺', 'code': '+61'}, // Australia
    {'flag': '🇦🇹', 'code': '+43'}, // Austria
    {'flag': '🇦🇿', 'code': '+994'}, // Azerbaijan
    {'flag': '🇧🇸', 'code': '+1'}, // Bahamas
    {'flag': '🇧🇭', 'code': '+973'}, // Bahrain
    {'flag': '🇧🇩', 'code': '+880'}, // Bangladesh
    {'flag': '🇧🇧', 'code': '+1'}, // Barbados
    {'flag': '🇧🇾', 'code': '+375'}, // Belarus
    {'flag': '🇧🇪', 'code': '+32'}, // Belgium
    {'flag': '🇧🇿', 'code': '+501'}, // Belize
    {'flag': '🇧🇯', 'code': '+229'}, // Benin
    {'flag': '🇧🇲', 'code': '+1'}, // Bermuda
    {'flag': '🇧🇹', 'code': '+975'}, // Bhutan
    {'flag': '🇧🇴', 'code': '+591'}, // Bolivia
    {'flag': '🇧🇦', 'code': '+387'}, // Bosnia and Herzegovina
    {'flag': '🇧🇼', 'code': '+267'}, // Botswana
    {'flag': '🇧🇷', 'code': '+55'}, // Brazil
    {'flag': '🇻🇬', 'code': '+1'}, // British Virgin Islands
    {'flag': '🇧🇳', 'code': '+673'}, // Brunei
    {'flag': '🇧🇬', 'code': '+359'}, // Bulgaria
    {'flag': '🇧🇫', 'code': '+226'}, // Burkina Faso
    {'flag': '🇧🇮', 'code': '+257'}, // Burundi
    {'flag': '🇨🇻', 'code': '+238'}, // Cabo Verde
    {'flag': '🇰🇭', 'code': '+855'}, // Cambodia
    {'flag': '🇨🇲', 'code': '+237'}, // Cameroon
    {'flag': '🇨🇦', 'code': '+1'}, // Canada
    {'flag': '🇨🇫', 'code': '+236'}, // Central African Republic
    {'flag': '🇹🇩', 'code': '+235'}, // Chad
    {'flag': '🇨🇱', 'code': '+56'}, // Chile
    {'flag': '🇨🇳', 'code': '+86'}, // China
    {'flag': '🇨🇴', 'code': '+57'}, // Colombia
    {'flag': '🇰🇲', 'code': '+269'}, // Comoros
    {'flag': '🇨🇬', 'code': '+242'}, // Congo (Brazzaville)
    {'flag': '🇨🇩', 'code': '+243'}, // Congo (Kinshasa)
    {'flag': '🇨🇷', 'code': '+506'}, // Costa Rica
    {'flag': '🇭🇷', 'code': '+385'}, // Croatia
    {'flag': '🇨🇺', 'code': '+53'}, // Cuba
    {'flag': '🇨🇾', 'code': '+357'}, // Cyprus
    {'flag': '🇨🇿', 'code': '+420'}, // Czech Republic
    {'flag': '🇩🇰', 'code': '+45'}, // Denmark
    {'flag': '🇩🇯', 'code': '+253'}, // Djibouti
    {'flag': '🇩🇲', 'code': '+1'}, // Dominica
    {'flag': '🇩🇴', 'code': '+1'}, // Dominican Republic
    {'flag': '🇪🇨', 'code': '+593'}, // Ecuador
    {'flag': '🇪🇬', 'code': '+20'}, // Egypt
    {'flag': '🇸🇻', 'code': '+503'}, // El Salvador
    {'flag': '🇬🇶', 'code': '+240'}, // Equatorial Guinea
    {'flag': '🇪🇷', 'code': '+291'}, // Eritrea
    {'flag': '🇪🇪', 'code': '+372'}, // Estonia
    {'flag': '🇪🇹', 'code': '+251'}, // Ethiopia
    {'flag': '🇫🇯', 'code': '+679'}, // Fiji
    {'flag': '🇫🇮', 'code': '+358'}, // Finland
    {'flag': '🇫🇷', 'code': '+33'}, // France
    {'flag': '🇬🇦', 'code': '+241'}, // Gabon
    {'flag': '🇬🇲', 'code': '+220'}, // Gambia
    {'flag': '🇬🇪', 'code': '+995'}, // Georgia
    {'flag': '🇩🇪', 'code': '+49'}, // Germany
    {'flag': '🇬🇭', 'code': '+233'}, // Ghana
    {'flag': '🇬🇷', 'code': '+30'}, // Greece
    {'flag': '🇬🇩', 'code': '+1'}, // Grenada
    {'flag': '🇬🇹', 'code': '+502'}, // Guatemala
    {'flag': '🇬🇳', 'code': '+224'}, // Guinea
    {'flag': '🇬🇼', 'code': '+245'}, // Guinea-Bissau
    {'flag': '🇬🇾', 'code': '+592'}, // Guyana
    {'flag': '🇭🇹', 'code': '+509'}, // Haiti
    {'flag': '🇭🇳', 'code': '+504'}, // Honduras
    {'flag': '🇭🇰', 'code': '+852'}, // Hong Kong
    {'flag': '🇭🇺', 'code': '+36'}, // Hungary
    {'flag': '🇮🇸', 'code': '+354'}, // Iceland
    {'flag': '🇮🇳', 'code': '+91'}, // India
    {'flag': '🇮🇩', 'code': '+62'}, // Indonesia
    {'flag': '🇮🇷', 'code': '+98'}, // Iran
    {'flag': '🇮🇶', 'code': '+964'}, // Iraq
    {'flag': '🇮🇪', 'code': '+353'}, // Ireland
    {'flag': '🇮🇱', 'code': '+972'}, // Israel
    {'flag': '🇮🇹', 'code': '+39'}, // Italy
    {'flag': '🇯🇲', 'code': '+1'}, // Jamaica
    {'flag': '🇯🇵', 'code': '+81'}, // Japan
    {'flag': '🇯🇴', 'code': '+962'}, // Jordan
    {'flag': '🇰🇿', 'code': '+7'}, // Kazakhstan
    {'flag': '🇰🇪', 'code': '+254'}, // Kenya
    {'flag': '🇰🇮', 'code': '+686'}, // Kiribati
    {'flag': '🇰🇼', 'code': '+965'}, // Kuwait
    {'flag': '🇰🇬', 'code': '+996'}, // Kyrgyzstan
    {'flag': '🇱🇦', 'code': '+856'}, // Laos
    {'flag': '🇱🇻', 'code': '+371'}, // Latvia
    {'flag': '🇱🇧', 'code': '+961'}, // Lebanon
    {'flag': '🇱🇸', 'code': '+266'}, // Lesotho
    {'flag': '🇱🇷', 'code': '+231'}, // Liberia
    {'flag': '🇱🇾', 'code': '+218'}, // Libya
    {'flag': '🇱🇹', 'code': '+370'}, // Lithuania
    {'flag': '🇱🇺', 'code': '+352'}, // Luxembourg
    {'flag': '🇲🇴', 'code': '+853'}, // Macao
    {'flag': '🇲🇰', 'code': '+389'}, // North Macedonia
    {'flag': '🇲🇬', 'code': '+261'}, // Madagascar
    {'flag': '🇲🇼', 'code': '+265'}, // Malawi
    {'flag': '🇲🇾', 'code': '+60'}, // Malaysia
    {'flag': '🇲🇻', 'code': '+960'}, // Maldives
    {'flag': '🇲🇱', 'code': '+223'}, // Mali
    {'flag': '🇲🇹', 'code': '+356'}, // Malta
    {'flag': '🇲🇭', 'code': '+692'}, // Marshall Islands
    {'flag': '🇲🇶', 'code': '+596'}, // Martinique
    {'flag': '🇲🇷', 'code': '+222'}, // Mauritania
    {'flag': '🇲🇺', 'code': '+230'}, // Mauritius
    {'flag': '🇲🇽', 'code': '+52'}, // Mexico
    {'flag': '🇫🇲', 'code': '+691'}, // Micronesia
    {'flag': '🇲🇩', 'code': '+373'}, // Moldova
    {'flag': '🇲🇨', 'code': '+377'}, // Monaco
    {'flag': '🇲🇳', 'code': '+976'}, // Mongolia
    {'flag': '🇲🇪', 'code': '+382'}, // Montenegro
    {'flag': '🇲🇸', 'code': '+1'}, // Montserrat
    {'flag': '🇲🇦', 'code': '+212'}, // Morocco
    {'flag': '🇲🇿', 'code': '+258'}, // Mozambique
    {'flag': '🇲🇲', 'code': '+95'}, // Myanmar
    {'flag': '🇳🇦', 'code': '+264'}, // Namibia
    {'flag': '🇳🇷', 'code': '+674'}, // Nauru
    {'flag': '🇳🇵', 'code': '+977'}, // Nepal
    {'flag': '🇳🇱', 'code': '+31'}, // Netherlands
    {'flag': '🇳🇿', 'code': '+64'}, // New Zealand
    {'flag': '🇳🇮', 'code': '+505'}, // Nicaragua
    {'flag': '🇳🇪', 'code': '+227'}, // Niger
    {'flag': '🇳🇬', 'code': '+234'}, // Nigeria
    {'flag': '🇰🇵', 'code': '+850'}, // North Korea
    {'flag': '🇳🇴', 'code': '+47'}, // Norway
    {'flag': '🇴🇲', 'code': '+968'}, // Oman
    {'flag': '🇵🇰', 'code': '+92'}, // Pakistan
    {'flag': '🇵🇼', 'code': '+680'}, // Palau
    {'flag': '🇵🇸', 'code': '+970'}, // Palestine
    {'flag': '🇵🇦', 'code': '+507'}, // Panama
    {'flag': '🇵🇬', 'code': '+675'}, // Papua New Guinea
    {'flag': '🇵🇾', 'code': '+595'}, // Paraguay
    {'flag': '🇵🇪', 'code': '+51'}, // Peru
    {'flag': '🇵🇭', 'code': '+63'}, // Philippines
    {'flag': '🇵🇱', 'code': '+48'}, // Poland
    {'flag': '🇵🇹', 'code': '+351'}, // Portugal
    {'flag': '🇶🇦', 'code': '+974'}, // Qatar
    {'flag': '🇷🇴', 'code': '+40'}, // Romania
    {'flag': '🇷🇺', 'code': '+7'}, // Russia
    {'flag': '🇷🇼', 'code': '+250'}, // Rwanda
    {'flag': '🇰🇳', 'code': '+1'}, // Saint Kitts and Nevis
    {'flag': '🇱🇨', 'code': '+1'}, // Saint Lucia
    {'flag': '🇻🇨', 'code': '+1'}, // Saint Vincent and the Grenadines
    {'flag': '🇼🇸', 'code': '+685'}, // Samoa
    {'flag': '🇸🇲', 'code': '+378'}, // San Marino
    {'flag': '🇸🇹', 'code': '+239'}, // Sao Tome and Principe
    {'flag': '🇸🇦', 'code': '+966'}, // Saudi Arabia
    {'flag': '🇸🇳', 'code': '+221'}, // Senegal
    {'flag': '🇷🇸', 'code': '+381'}, // Serbia
    {'flag': '🇸🇨', 'code': '+248'}, // Seychelles
    {'flag': '🇸🇱', 'code': '+232'}, // Sierra Leone
    {'flag': '🇸🇬', 'code': '+65'}, // Singapore
    {'flag': '🇸🇰', 'code': '+421'}, // Slovakia
    {'flag': '🇸🇮', 'code': '+386'}, // Slovenia
    {'flag': '🇸🇧', 'code': '+677'}, // Solomon Islands
    {'flag': '🇸🇴', 'code': '+252'}, // Somalia
    {'flag': '🇿🇦', 'code': '+27'}, // South Africa
    {'flag': '🇰🇷', 'code': '+82'}, // South Korea
    {'flag': '🇸🇸', 'code': '+211'}, // South Sudan
    {'flag': '🇪🇸', 'code': '+34'}, // Spain
    {'flag': '🇱🇰', 'code': '+94'}, // Sri Lanka
    {'flag': '🇸🇩', 'code': '+249'}, // Sudan
    {'flag': '🇸🇷', 'code': '+597'}, // Suriname
    {'flag': '🇸🇿', 'code': '+268'}, // Swaziland
    {'flag': '🇸🇪', 'code': '+46'}, // Sweden
    {'flag': '🇨🇭', 'code': '+41'}, // Switzerland
    {'flag': '🇸🇾', 'code': '+963'}, // Syria
    {'flag': '🇹🇼', 'code': '+886'}, // Taiwan
    {'flag': '🇹🇯', 'code': '+992'}, // Tajikistan
    {'flag': '🇹🇿', 'code': '+255'}, // Tanzania
    {'flag': '🇹🇭', 'code': '+66'}, // Thailand
    {'flag': '🇹🇱', 'code': '+670'}, // Timor-Leste
    {'flag': '🇹🇬', 'code': '+228'}, // Togo
    {'flag': '🇹🇴', 'code': '+676'}, // Tonga
    {'flag': '🇹🇹', 'code': '+1'}, // Trinidad and Tobago
    {'flag': '🇹🇳', 'code': '+216'}, // Tunisia
    {'flag': '🇹🇷', 'code': '+90'}, // Turkey
    {'flag': '🇹🇲', 'code': '+993'}, // Turkmenistan
    {'flag': '🇹🇻', 'code': '+688'}, // Tuvalu
    {'flag': '🇺🇬', 'code': '+256'}, // Uganda
    {'flag': '🇺🇦', 'code': '+380'}, // Ukraine
    {'flag': '🇦🇪', 'code': '+971'}, // United Arab Emirates
    {'flag': '🇬🇧', 'code': '+44'}, // United Kingdom
    {'flag': '🇺🇸', 'code': '+1'}, // United States
    {'flag': '🇺🇾', 'code': '+598'}, // Uruguay
    {'flag': '🇺🇿', 'code': '+998'}, // Uzbekistan
    {'flag': '🇻🇺', 'code': '+678'}, // Vanuatu
    {'flag': '🇻🇪', 'code': '+58'}, // Venezuela
    {'flag': '🇻🇳', 'code': '+84'}, // Vietnam
    {'flag': '🇾🇪', 'code': '+967'}, // Yemen
    {'flag': '🇿🇲', 'code': '+260'}, // Zambia
    {'flag': '🇿🇼', 'code': '+263'}, // Zimbabwe
  ];

  void _selectCountryCode() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        String query = '';
        return StatefulBuilder(
          builder: (context, setModalState) {
            // Normalize and filter by dial code (supports "91" or "+91")
            final filtered = countryOptions.where((country) {
              if (query.trim().isEmpty) return true;
              final q = query.replaceAll(' ', '');
              final normalizedQ = q.startsWith('+') ? q : '+$q';
              final code = country['code']!.replaceAll(' ', '');
              return code.contains(normalizedQ);
            }).toList();

            return SafeArea(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.75,
                child: Column(
                  children: [
                    // Search bar
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                      child: TextField(
                        autofocus: true,
                        keyboardType: TextInputType.number,
                        onChanged: (val) => setModalState(() => query = val),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          hintText: 'Search code',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Filtered list
                    Expanded(
                      child: filtered.isEmpty
                          ? const Center(child: Text('No matches'))
                          : ListView.builder(
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final country = filtered[index];
                                return ListTile(
                                  leading: Text(
                                    country['flag']!,
                                    style: const TextStyle(fontSize: 24),
                                  ),
                                  title: Text(country['code']!),
                                  onTap: () {
                                    setState(() {
                                      selectedFlag = country['flag']!;
                                      selectedDialCode = country['code']!;
                                      FFAppState().update(() {
                                        FFAppState().CountryCode =
                                            selectedDialCode;
                                      });
                                    });
                                    Navigator.pop(context);
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? 50, // ✅ Set height here
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.radius ?? 10),
        color: const Color(0xFFF7F7F7),
      ),
      child: Row(
        children: [
          // Country flag + dial code box
          GestureDetector(
            onTap: _selectCountryCode,
            child: Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFEFEFEF),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Text(selectedFlag, style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: 5),
                  Text(selectedDialCode, style: const TextStyle(fontSize: 13)),
                  const Icon(Icons.arrow_drop_down, size: 14),
                ],
              ),
            ),
          ),
          const SizedBox(width: 5),
          // Phone input field (only numbers allowed)
          Expanded(
            child: TextField(
              keyboardType: TextInputType.number,
              onChanged: (value) {
                FFAppState().update(() {
                  FFAppState().PhoneNumber = value;
                });
              },
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: const InputDecoration(
                hintText: '123 xxx xxxx',
                border: InputBorder.none,
                filled: true,
                fillColor: Color(0xFFF7F7F7),
                contentPadding: EdgeInsets.symmetric(horizontal: 8),
              ),
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
