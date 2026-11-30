.class public Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaApi;
.super Ljava/lang/Object;
.source "EapAkaApi.java"


# instance fields
.field private final mAppVersion:Ljava/lang/String;

.field private final mBypassEapAkaResponse:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private final mSimSubscriptionId:I

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method constructor <init>(Landroid/content/Context;ILcom/android/wifi/x/com/android/libraries/entitlement/http/HttpClient;Ljava/lang/String;)V
    .registers 5

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    iput-object p1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaApi;->mContext:Landroid/content/Context;

    .line 154
    iput p2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaApi;->mSimSubscriptionId:I

    .line 156
    iput-object p4, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaApi;->mBypassEapAkaResponse:Ljava/lang/String;

    .line 157
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaApi;->getAppVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaApi;->mAppVersion:Ljava/lang/String;

    .line 158
    const-class p3, Landroid/telephony/TelephonyManager;

    .line 159
    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    .line 160
    invoke-virtual {p1, p2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaApi;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    return-void
.end method

.method private getAppVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 1002
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 1003
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-object p0

    .line 1007
    :catch_10
    const-string p0, ""

    return-object p0
.end method

.method public static getImsiEap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    if-eqz p0, :cond_4c

    .line 1035
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_4c

    if-eqz p1, :cond_4c

    const/4 v0, 0x0

    const/4 v1, 0x3

    .line 1041
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1042
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 1043
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    const-string v3, "0"

    if-ne v1, v2, :cond_22

    .line 1044
    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1046
    :cond_22
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "@"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".mnc"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".mcc"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".3gppnetwork.org"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1036
    :cond_4c
    new-instance p2, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;

    const-string v0, "Invalid imsi or mccmnc. imsi: %s, mccmnc: %s"

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1038
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0xb

    invoke-direct {p2, p1, p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(ILjava/lang/String;)V

    throw p2
.end method
