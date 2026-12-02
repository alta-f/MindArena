import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
class Ads {
 static const live = bool.fromEnvironment('LIVE_ADS', defaultValue: false) && kReleaseMode;
 static const p='ca-app-pub-4854217634143573/';
 static const t='ca-app-pub-3940256099942544/';
 static String id(String type) => (live?p:t)+(live?prod[type]!:test[type]!);
 static const prod={'banner':'2425340901','interstitial':'4009885313','rewarded':'3531161137','rewardedInterstitial':'5111836115','native':'3542981456','open':'7565986943'};
 static const test={'banner':'6300978111','interstitial':'1033173712','rewarded':'5224354917','rewardedInterstitial':'5354046379','native':'2247696110','open':'9257395921'};
 static bool allowed=false, busy=false;
 static DateTime lastFull=DateTime.fromMillisecondsSinceEpoch(0);
 static bool get ready=>allowed&&!busy&&DateTime.now().difference(lastFull).inSeconds>=120;
 static Future<void> init() async {
  await MobileAds.instance.initialize();
  ConsentInformation.instance.requestConsentInfoUpdate(ConsentRequestParameters(), () async {
   ConsentForm.loadAndShowConsentFormIfRequired((error) async {allowed=await ConsentInformation.instance.canRequestAds();});
  }, (error) async {allowed=await ConsentInformation.instance.canRequestAds();});
 }
 static void interstitial(){if(!ready)return;busy=true;InterstitialAd.load(adUnitId:id('interstitial'),request:const AdRequest(),adLoadCallback:InterstitialAdLoadCallback(onAdFailedToLoad:(_){busy=false;},onAdLoaded:(ad){ad.fullScreenContentCallback=FullScreenContentCallback(onAdDismissedFullScreenContent:(a){a.dispose();busy=false;},onAdFailedToShowFullScreenContent:(a,e){a.dispose();busy=false;});lastFull=DateTime.now();ad.show();}));}
 static void reward(bool bonus,void Function() earn,void Function() fail){if(!allowed||busy){fail();return;}busy=true;
 if(bonus){RewardedInterstitialAd.load(adUnitId:id('rewardedInterstitial'),request:const AdRequest(),rewardedInterstitialAdLoadCallback:RewardedInterstitialAdLoadCallback(onAdFailedToLoad:(_){busy=false;fail();},onAdLoaded:(ad){ad.fullScreenContentCallback=FullScreenContentCallback(onAdDismissedFullScreenContent:(a){a.dispose();busy=false;},onAdFailedToShowFullScreenContent:(a,e){a.dispose();busy=false;fail();});lastFull=DateTime.now();ad.show(onUserEarnedReward:(_,r)=>earn());}));}
 else{RewardedAd.load(adUnitId:id('rewarded'),request:const AdRequest(),rewardedAdLoadCallback:RewardedAdLoadCallback(onAdFailedToLoad:(_){busy=false;fail();},onAdLoaded:(ad){ad.fullScreenContentCallback=FullScreenContentCallback(onAdDismissedFullScreenContent:(a){a.dispose();busy=false;},onAdFailedToShowFullScreenContent:(a,e){a.dispose();busy=false;fail();});lastFull=DateTime.now();ad.show(onUserEarnedReward:(_,r)=>earn());}));}}
}
