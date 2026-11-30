.class Lcom/android/server/uwb/UwbCountryCode$1;
.super Landroid/content/BroadcastReceiver;
.source "UwbCountryCode.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/UwbCountryCode;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbCountryCode;)V
    .registers 2

    .line 306
    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode$1;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 309
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.telephony.action.NETWORK_COUNTRY_CHANGED"

    .line 310
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "UwbCountryCode"

    if-eqz p1, :cond_3a

    .line 311
    const-string p1, "android.telephony.extra.SLOT_INDEX"

    const v1, 0x7fffffff

    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 314
    const-string v1, "android.telephony.extra.NETWORK_COUNTRY"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 316
    const-string v2, "android.telephony.extra.LAST_KNOWN_NETWORK_COUNTRY"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 318
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Telephony Country code changed to: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode$1;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {p0, p1, v1, p2}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$msetTelephonyCountryCodeAndLastKnownCountryCode(Lcom/android/server/uwb/UwbCountryCode;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 321
    :cond_3a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    .line 322
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_70

    .line 323
    iget-object p1, p0, Lcom/android/server/uwb/UwbCountryCode$1;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {p1}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$fgetmMccMncOemOverrideList(Lcom/android/server/uwb/UwbCountryCode;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_70

    .line 324
    iget-object p1, p0, Lcom/android/server/uwb/UwbCountryCode$1;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    .line 325
    invoke-static {p1}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$mshouldOverrideCountryCodeForMccMncs(Lcom/android/server/uwb/UwbCountryCode;)Z

    move-result p1

    .line 326
    iget-object p2, p0, Lcom/android/server/uwb/UwbCountryCode$1;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {p2}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$fgetmIsMccMncOemOverrideEnabled(Lcom/android/server/uwb/UwbCountryCode;)Z

    move-result p2

    if-eq p2, p1, :cond_70

    .line 328
    const-string p2, "OEM override for mcc mnc changed"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    iget-object p2, p0, Lcom/android/server/uwb/UwbCountryCode$1;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    invoke-static {p2, p1}, Lcom/android/server/uwb/UwbCountryCode;->-$$Nest$fputmIsMccMncOemOverrideEnabled(Lcom/android/server/uwb/UwbCountryCode;Z)V

    .line 331
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode$1;->this$0:Lcom/android/server/uwb/UwbCountryCode;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCode(Z)Landroid/util/Pair;

    :cond_70
    return-void
.end method
