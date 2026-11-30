.class public Lcom/android/internal/telephony/CarrierKeyDownloadManager;
.super Landroid/os/Handler;
.source "CarrierKeyDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/CarrierKeyDownloadManager$DefaultNetworkCallback;
    }
.end annotation


# static fields
.field private static final blacklist CARRIER_KEY_TYPES:[I


# instance fields
.field private blacklist mAllowedOverMeteredNetwork:Z

.field private final blacklist mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field public blacklist mCarrierId:I

.field private blacklist mConnectivityManager:Landroid/net/ConnectivityManager;

.field private final blacklist mContext:Landroid/content/Context;

.field private blacklist mDefaultNetworkCallback:Lcom/android/internal/telephony/CarrierKeyDownloadManager$DefaultNetworkCallback;

.field private blacklist mDeleteOldKeyAfterDownload:Z

.field public blacklist mDownloadId:J
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public final blacklist mDownloadManager:Landroid/app/DownloadManager;

.field private final blacklist mDownloadReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mIsRequiredToHandleUnlock:Z

.field public blacklist mKeyAvailability:I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private blacklist mKeyguardManager:Landroid/app/KeyguardManager;

.field public blacklist mMccMncForDownload:Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private final blacklist mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private blacklist mURL:Ljava/lang/String;

.field private blacklist mUserManager:Landroid/os/UserManager;

.field private final blacklist mUserUnlockedReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic blacklist $r8$lambda$DT9lb5Cjh4s_4XW7fCmCHYGCwt8(Lcom/android/internal/telephony/CarrierKeyDownloadManager;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->lambda$new$0(IIII)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmConnectivityManager(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)Landroid/net/ConnectivityManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsRequiredToHandleUnlock(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mIsRequiredToHandleUnlock:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhone(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)Lcom/android/internal/telephony/Phone;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsRequiredToHandleUnlock(Lcom/android/internal/telephony/CarrierKeyDownloadManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mIsRequiredToHandleUnlock:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleAlarmOrConfigChange(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->handleAlarmOrConfigChange()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlogd(Lcom/android/internal/telephony/CarrierKeyDownloadManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$munregisterDefaultNetworkCb(Lcom/android/internal/telephony/CarrierKeyDownloadManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->unregisterDefaultNetworkCb(I)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 113
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->CARRIER_KEY_TYPES:[I

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;)V
    .registers 6

    .line 134
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    const/4 v0, 0x0

    .line 96
    iput v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mKeyAvailability:I

    .line 120
    iput-boolean v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mAllowedOverMeteredNetwork:Z

    .line 121
    iput-boolean v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDeleteOldKeyAfterDownload:Z

    .line 125
    const-string v0, ""

    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    const/4 v0, -0x1

    .line 127
    iput v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mCarrierId:I

    .line 194
    new-instance v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager$1;-><init>(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mUserUnlockedReceiver:Landroid/content/BroadcastReceiver;

    .line 204
    new-instance v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$2;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager$2;-><init>(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadReceiver:Landroid/content/BroadcastReceiver;

    .line 216
    new-instance v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager$3;-><init>(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)V

    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 135
    iput-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 136
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mContext:Landroid/content/Context;

    .line 137
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 138
    const-string v3, "com.android.internal.telephony.carrier_key_download_alarm"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 139
    const-string v3, "com.android.internal.telephony.ACTION_CARRIER_CERTIFICATE_DOWNLOAD"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 140
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v3

    if-eqz v3, :cond_48

    .line 141
    const-string v3, "android.intent.action.USER_UNLOCKED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    :cond_48
    const/4 v3, 0x0

    .line 143
    invoke-virtual {v1, v0, v2, v3, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 144
    const-string v0, "download"

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadManager:Landroid/app/DownloadManager;

    .line 145
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 146
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 147
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result p1

    if-eqz p1, :cond_79

    .line 148
    const-class p1, Landroid/app/KeyguardManager;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mKeyguardManager:Landroid/app/KeyguardManager;

    goto :goto_83

    .line 150
    :cond_79
    const-class p1, Landroid/os/UserManager;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mUserManager:Landroid/os/UserManager;

    .line 152
    :goto_83
    const-class p1, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/CarrierConfigManager;

    .line 155
    new-instance v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)V

    new-instance v2, Lcom/android/internal/telephony/CarrierKeyDownloadManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/CarrierKeyDownloadManager;)V

    invoke-virtual {p1, v0, v2}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    .line 190
    const-class p1, Landroid/net/ConnectivityManager;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    return-void
.end method

.method private blacklist carrierUsesKeys()Z
    .registers 8

    .line 550
    const-string v0, "allow_metered_network_for_cert_download_bool"

    const-string v1, "imsi_key_download_url_string"

    const-string v2, "imsi_key_availability_int"

    iget-object v3, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mContext:Landroid/content/Context;

    const-string v4, "carrier_config"

    .line 551
    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/CarrierConfigManager;

    const/4 v4, 0x0

    if-nez v3, :cond_14

    return v4

    .line 555
    :cond_14
    iget-object v5, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v5

    .line 558
    :try_start_1a
    filled-new-array {v2, v1, v0}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v3
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_22} :catch_23

    goto :goto_29

    .line 563
    :catch_23
    const-string v3, "CarrierConfigLoader is not available."

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    const/4 v3, 0x0

    :goto_29
    if-eqz v3, :cond_85

    .line 565
    invoke-virtual {v3}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_32

    goto :goto_85

    .line 569
    :cond_32
    invoke-virtual {v3, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mKeyAvailability:I

    .line 570
    invoke-virtual {v3, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mURL:Ljava/lang/String;

    .line 571
    invoke-virtual {v3, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mAllowedOverMeteredNetwork:Z

    .line 574
    iget v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mKeyAvailability:I

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mURL:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_51

    goto :goto_65

    .line 579
    :cond_51
    sget-object v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->CARRIER_KEY_TYPES:[I

    array-length v1, v0

    move v2, v4

    :goto_55
    if-ge v2, v1, :cond_64

    aget v3, v0, v2

    .line 580
    invoke-virtual {p0, v3}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->isKeyEnabled(I)Z

    move-result v3

    if-eqz v3, :cond_61

    const/4 p0, 0x1

    return p0

    :cond_61
    add-int/lit8 v2, v2, 0x1

    goto :goto_55

    :cond_64
    return v4

    .line 575
    :cond_65
    :goto_65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Carrier not enabled or invalid values. mKeyAvailability="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mKeyAvailability:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mURL="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mURL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    :cond_85
    :goto_85
    return v4
.end method

.method public static blacklist cleanCertString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 834
    const-string v0, "-----BEGIN CERTIFICATE-----"

    .line 835
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const-string v1, "-----END CERTIFICATE-----"

    .line 836
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x19

    .line 834
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private blacklist cleanupDownloadInfo()V
    .registers 3

    .line 360
    const-string v0, "Cleaning up download info"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    .line 361
    iput-wide v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadId:J

    .line 362
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 363
    const-string v0, ""

    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    goto :goto_17

    :cond_14
    const/4 v0, 0x0

    .line 365
    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    :goto_17
    const/4 v0, -0x1

    .line 367
    iput v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mCarrierId:I

    return-void
.end method

.method private blacklist cleanupRenewalAlarms()V
    .registers 5

    .line 371
    const-string v0, "Cleaning up existing renewal alarms"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 372
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v0

    .line 373
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.internal.telephony.carrier_key_download_alarm"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 374
    const-string v2, "android.telephony.extra.SLOT_INDEX"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 375
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    invoke-static {v0, v2, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 377
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AlarmManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlarmManager;

    .line 378
    invoke-virtual {p0, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method private static blacklist convertToString(Landroid/app/DownloadManager;J)Ljava/lang/String;
    .registers 7

    .line 608
    const-string v0, "CarrierKeyDownloadManager"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/FileInputStream;

    .line 609
    invoke-virtual {p0, p1, p2}, Landroid/app/DownloadManager;->openDownloadedFile(J)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_10
    .catch Ljava/util/zip/ZipException; {:try_start_3 .. :try_end_10} :catch_44
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_10} :catch_42

    .line 610
    :try_start_10
    new-instance p0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p0, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_15
    .catchall {:try_start_10 .. :try_end_15} :catchall_46

    .line 611
    :try_start_15
    new-instance p1, Ljava/io/BufferedReader;

    new-instance p2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p1, p2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 612
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 615
    :goto_26
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_37

    .line 616
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_26

    :catchall_35
    move-exception p1

    goto :goto_48

    .line 618
    :cond_37
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_3b
    .catchall {:try_start_15 .. :try_end_3b} :catchall_35

    .line 619
    :try_start_3b
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_46

    :try_start_3e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_41
    .catch Ljava/util/zip/ZipException; {:try_start_3e .. :try_end_41} :catch_44
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_41} :catch_42

    return-object p1

    :catch_42
    move-exception p0

    goto :goto_5a

    :catch_44
    move-exception p0

    goto :goto_6f

    :catchall_46
    move-exception p0

    goto :goto_51

    .line 608
    :goto_48
    :try_start_48
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    goto :goto_50

    :catchall_4c
    move-exception p0

    :try_start_4d
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_50
    throw p1
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_46

    :goto_51
    :try_start_51
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_55

    goto :goto_59

    :catchall_55
    move-exception p1

    :try_start_56
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_59
    throw p0
    :try_end_5a
    .catch Ljava/util/zip/ZipException; {:try_start_56 .. :try_end_5a} :catch_44
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_5a} :catch_42

    .line 624
    :goto_5a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Unexpected exception in convertToString e="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 621
    :goto_6f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Stream is not gzipped e="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private static blacklist convertToStringNoGZip(Landroid/app/DownloadManager;J)Ljava/lang/String;
    .registers 5

    .line 588
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 589
    :try_start_5
    new-instance v1, Ljava/io/FileInputStream;

    .line 590
    invoke-virtual {p0, p1, p2}, Landroid/app/DownloadManager;->openDownloadedFile(J)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_12} :catch_37

    .line 594
    :try_start_12
    new-instance p0, Ljava/io/BufferedReader;

    new-instance p1, Ljava/io/InputStreamReader;

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p0, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 597
    :goto_1e
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2f

    .line 598
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_2c
    .catchall {:try_start_12 .. :try_end_2c} :catchall_2d

    goto :goto_1e

    :catchall_2d
    move-exception p0

    goto :goto_39

    .line 600
    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_37

    .line 604
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_37
    move-exception p0

    goto :goto_42

    .line 589
    :goto_39
    :try_start_39
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception p1

    :try_start_3e
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_41
    throw p0
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_42} :catch_37

    .line 601
    :goto_42
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist downloadKey()Z
    .registers 11

    .line 745
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "starting download from: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mURL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 748
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v0

    const-string v1, "mccmnc or carrierId is UnKnown"

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eqz v0, :cond_33

    .line 749
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2f

    iget v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mCarrierId:I

    if-ne v0, v3, :cond_2d

    goto :goto_2f

    :cond_2d
    const/4 v0, 0x0

    goto :goto_67

    .line 751
    :cond_2f
    :goto_2f
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    return v2

    .line 755
    :cond_33
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    .line 756
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->getSimCarrierId()I

    move-result v4

    .line 757
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const-string v6, "CarrierKeyDownloadManager"

    if-eqz v5, :cond_4a

    if-eq v4, v3, :cond_46

    goto :goto_4a

    .line 761
    :cond_46
    invoke-static {v6, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 758
    :cond_4a
    :goto_4a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "downloading key for mccmnc : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", carrierId : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v3, v4

    .line 768
    :goto_67
    :try_start_67
    new-instance v6, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {v6, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 769
    iget-object v4, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadReceiver:Landroid/content/BroadcastReceiver;

    iget-object v8, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v9, 0x2

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 772
    new-instance v1, Landroid/app/DownloadManager$Request;

    iget-object v4, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mURL:Ljava/lang/String;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 776
    iget-boolean v4, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mAllowedOverMeteredNetwork:Z

    invoke-virtual {v1, v4}, Landroid/app/DownloadManager$Request;->setAllowedOverMetered(Z)Landroid/app/DownloadManager$Request;

    const/4 v4, 0x2

    .line 777
    invoke-virtual {v1, v4}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 778
    const-string v4, "Accept-Encoding"

    const-string v5, "gzip"

    invoke-virtual {v1, v4, v5}, Landroid/app/DownloadManager$Request;->addRequestHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 779
    iget-object v4, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadManager:Landroid/app/DownloadManager;

    invoke-virtual {v4, v1}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide v4

    .line 780
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v1

    if-nez v1, :cond_a7

    .line 781
    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    .line 782
    iput v3, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mCarrierId:I

    goto :goto_a7

    :catch_a5
    move-exception v0

    goto :goto_d3

    .line 784
    :cond_a7
    :goto_a7
    iput-wide v4, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadId:J

    .line 785
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saving values mccmnc: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", downloadId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", carrierId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mCarrierId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V
    :try_end_d1
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_d1} :catch_a5

    const/4 p0, 0x1

    return p0

    .line 788
    :goto_d3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "exception trying to download key from url: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mURL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ",  Exception = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 789
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 788
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    return v2
.end method

.method public static blacklist getKeyInformation([B)Landroid/util/Pair;
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Landroid/util/Pair<",
            "Ljava/security/PublicKey;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 802
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 803
    const-string p0, "X.509"

    invoke-static {p0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object p0

    .line 804
    invoke-virtual {p0, v0}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    .line 805
    new-instance v0, Landroid/util/Pair;

    .line 806
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private blacklist handleAlarmOrConfigChange()V
    .registers 5

    .line 288
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v0

    if-eqz v0, :cond_86

    .line 289
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->carrierUsesKeys()Z

    move-result v0

    if-eqz v0, :cond_6c

    .line 290
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->areCarrierKeysAbsentOrExpiring()Z

    move-result v0

    if-eqz v0, :cond_66

    .line 291
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 292
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1e

    move v0, v2

    goto :goto_1f

    :cond_1e
    move v0, v1

    :goto_1f
    if-eqz v0, :cond_28

    .line 293
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->downloadKey()Z

    move-result v3

    if-eqz v3, :cond_28

    move v1, v2

    .line 297
    :cond_28
    iget-object v2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v2

    if-eqz v1, :cond_38

    .line 299
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->unregisterDefaultNetworkCb(I)V

    goto :goto_66

    .line 303
    :cond_38
    iget-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mKeyguardManager:Landroid/app/KeyguardManager;

    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mIsRequiredToHandleUnlock:Z

    .line 304
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hasActiveDataConnection = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "    isDeviceLocked = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mIsRequiredToHandleUnlock:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    if-nez v0, :cond_63

    .line 307
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->registerDefaultNetworkCb(I)V

    .line 309
    :cond_63
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->resetRenewalAlarm()V

    .line 312
    :cond_66
    :goto_66
    const-string v0, "handleAlarmOrConfigChange :: areCarrierKeysAbsentOrExpiring returned false"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    goto :goto_a8

    .line 314
    :cond_6c
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->cleanupRenewalAlarms()V

    .line 315
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->isOtherSlotHasCarrier()Z

    move-result v0

    if-nez v0, :cond_82

    .line 317
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->getSimCarrierId()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->getSimOperator()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/Phone;->deleteCarrierInfoForImsiEncryption(ILjava/lang/String;)V

    .line 319
    :cond_82
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->cleanupDownloadInfo()V

    goto :goto_a8

    .line 322
    :cond_86
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->carrierUsesKeys()Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 323
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->areCarrierKeysAbsentOrExpiring()Z

    move-result v0

    if-eqz v0, :cond_a8

    .line 324
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->downloadKey()Z

    move-result v0

    if-nez v0, :cond_a8

    .line 329
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->resetRenewalAlarm()V

    goto :goto_a8

    .line 334
    :cond_9c
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->cleanupRenewalAlarms()V

    .line 335
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->getSimCarrierId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/Phone;->deleteCarrierInfoForImsiEncryption(I)V

    :cond_a8
    :goto_a8
    return-void
.end method

.method public static blacklist isKeyEnabled(II)Z
    .registers 3

    .line 0
    const/4 v0, 0x1

    sub-int/2addr p0, v0

    shr-int p0, p1, p0

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private blacklist isOtherSlotHasCarrier()Z
    .registers 5

    .line 341
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 344
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 345
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleAlarmOrConfigChange ActiveSubscriptionInfoList = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_27

    .line 346
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_28

    :cond_27
    const/4 v2, 0x0

    :goto_28
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 345
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    .line 347
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 348
    iget-object v2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v3

    if-eq v2, v3, :cond_36

    .line 349
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v1

    iget-object v2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v2

    if-ne v1, v2, :cond_36

    .line 352
    const-string v0, "handleAlarmOrConfigChange same operator sim in another slot"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_61
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic blacklist lambda$new$0(IIII)V
    .registers 7

    .line 157
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result p4

    const-string v0, "Carrier Config changed: slotIndex="

    if-eqz p4, :cond_79

    .line 158
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarrierConfig changed slotIndex = "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " subId = "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " CarrierId = "

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " phoneId = "

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 160
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 158
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 162
    iget-object p2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p2

    if-ne p1, p2, :cond_b4

    if-gtz p3, :cond_4c

    iget-object p2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    .line 163
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_b4

    .line 165
    :cond_4c
    iput p3, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mCarrierId:I

    .line 166
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->updateSimOperator()V

    .line 169
    iget-object p2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mKeyguardManager:Landroid/app/KeyguardManager;

    invoke-virtual {p2}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result p2

    if-eqz p2, :cond_62

    .line 170
    const-string p1, "Device is Locked"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 171
    iput-boolean p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mIsRequiredToHandleUnlock:Z

    goto :goto_b4

    .line 173
    :cond_62
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 174
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_b4

    .line 178
    :cond_79
    iget-object p2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {p2}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p2

    .line 180
    const-string p3, "CarrierKeyDownloadManager"

    if-eqz p2, :cond_a1

    iget-object p2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p2

    if-ne p1, p2, :cond_a1

    .line 181
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->handleAlarmOrConfigChange()V

    goto :goto_b4

    .line 184
    :cond_a1
    const-string p1, "User is locked"

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mUserUnlockedReceiver:Landroid/content/BroadcastReceiver;

    new-instance p2, Landroid/content/IntentFilter;

    const-string p3, "android.intent.action.USER_UNLOCKED"

    invoke-direct {p2, p3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_b4
    :goto_b4
    return-void
.end method

.method private blacklist logd(Ljava/lang/String;)V
    .registers 4

    .line 890
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarrierKeyDownloadManager ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 891
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 4

    .line 885
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarrierKeyDownloadManager ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 886
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist onDownloadComplete(JLjava/lang/String;I)V
    .registers 10

    .line 512
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDownloadComplete: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 514
    new-instance v0, Landroid/app/DownloadManager$Query;

    invoke-direct {v0}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v1, 0x1

    .line 515
    new-array v2, v1, [J

    const/4 v3, 0x0

    aput-wide p1, v2, v3

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    .line 516
    iget-object v2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadManager:Landroid/app/DownloadManager;

    invoke-virtual {v2, v0}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v0

    if-nez v0, :cond_2b

    return-void

    .line 521
    :cond_2b
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_9d

    .line 522
    const-string v2, "status"

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    const/16 v4, 0x8

    .line 523
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-ne v4, v2, :cond_98

    .line 525
    :try_start_3f
    iget-object v2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadManager:Landroid/app/DownloadManager;

    invoke-static {v2, p1, p2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->convertToString(Landroid/app/DownloadManager;J)Ljava/lang/String;

    move-result-object v2

    .line 526
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5b

    .line 527
    const-string v2, "fallback to no gzip"

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 528
    iget-object v2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadManager:Landroid/app/DownloadManager;

    invoke-static {v2, p1, p2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->convertToStringNoGZip(Landroid/app/DownloadManager;J)Ljava/lang/String;

    move-result-object v2

    goto :goto_5b

    :catchall_57
    move-exception p3

    goto :goto_8e

    :catch_59
    move-exception p3

    goto :goto_68

    .line 531
    :cond_5b
    :goto_5b
    invoke-virtual {p0, v2, p3, p4}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->parseJsonAndPersistKey(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_5e} :catch_59
    .catchall {:try_start_3f .. :try_end_5e} :catchall_57

    .line 536
    iget-object p3, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadManager:Landroid/app/DownloadManager;

    new-array p4, v1, [J

    aput-wide p1, p4, v3

    invoke-virtual {p3, p4}, Landroid/app/DownloadManager;->remove([J)I

    goto :goto_98

    .line 533
    :goto_68
    :try_start_68
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error in download:"

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ". "

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V
    :try_end_84
    .catchall {:try_start_68 .. :try_end_84} :catchall_57

    .line 536
    iget-object p3, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadManager:Landroid/app/DownloadManager;

    new-array p4, v1, [J

    aput-wide p1, p4, v3

    invoke-virtual {p3, p4}, Landroid/app/DownloadManager;->remove([J)I

    goto :goto_98

    :goto_8e
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadManager:Landroid/app/DownloadManager;

    new-array p4, v1, [J

    aput-wide p1, p4, v3

    invoke-virtual {p0, p4}, Landroid/app/DownloadManager;->remove([J)I

    .line 537
    throw p3

    .line 539
    :cond_98
    :goto_98
    const-string p1, "Completed downloading keys"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 541
    :cond_9d
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-void
.end method

.method private blacklist onPostDownloadProcessing()V
    .registers 3

    .line 277
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->resetRenewalAlarm()V

    .line 278
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v0

    if-eqz v0, :cond_e

    const-wide/16 v0, -0x1

    .line 279
    iput-wide v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadId:J

    goto :goto_11

    .line 281
    :cond_e
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->cleanupDownloadInfo()V

    .line 284
    :goto_11
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method private blacklist registerDefaultNetworkCb(I)V
    .registers 4

    .line 845
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegisterDefaultNetworkCb for slotId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 846
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDefaultNetworkCallback:Lcom/android/internal/telephony/CarrierKeyDownloadManager$DefaultNetworkCallback;

    if-nez v0, :cond_27

    const/4 v0, -0x1

    if-eq p1, v0, :cond_27

    .line 848
    new-instance v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager$DefaultNetworkCallback;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager$DefaultNetworkCallback;-><init>(Lcom/android/internal/telephony/CarrierKeyDownloadManager;I)V

    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDefaultNetworkCallback:Lcom/android/internal/telephony/CarrierKeyDownloadManager$DefaultNetworkCallback;

    .line 849
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {p1, v0, p0}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    :cond_27
    return-void
.end method

.method private blacklist unregisterDefaultNetworkCb(I)V
    .registers 4

    .line 857
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unregisterDefaultNetworkCb for slotId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 858
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDefaultNetworkCallback:Lcom/android/internal/telephony/CarrierKeyDownloadManager$DefaultNetworkCallback;

    if-eqz p1, :cond_20

    .line 859
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    const/4 p1, 0x0

    .line 860
    iput-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDefaultNetworkCallback:Lcom/android/internal/telephony/CarrierKeyDownloadManager$DefaultNetworkCallback;

    :cond_20
    return-void
.end method


# virtual methods
.method public blacklist areCarrierKeysAbsentOrExpiring()Z
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 721
    sget-object v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->CARRIER_KEY_TYPES:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_54

    aget v4, v0, v3

    .line 722
    invoke-virtual {p0, v4}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->isKeyEnabled(I)Z

    move-result v5

    if-nez v5, :cond_12

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 727
    :cond_12
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 728
    invoke-virtual {v0, v4, v2}, Lcom/android/internal/telephony/Phone;->getCarrierInfoForImsiEncryption(IZ)Landroid/telephony/ImsiEncryptionInfo;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_30

    .line 730
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Key not found for: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    return v1

    .line 732
    :cond_30
    invoke-virtual {v0}, Landroid/telephony/ImsiEncryptionInfo;->getCarrierId()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_3f

    .line 733
    const-string v0, "carrier key is unknown carrier, so prefer to reDownload"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 734
    iput-boolean v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDeleteOldKeyAfterDownload:Z

    return v1

    .line 737
    :cond_3f
    invoke-virtual {v0}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object p0

    .line 738
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x6c258c00

    cmp-long p0, v3, v5

    if-gez p0, :cond_54

    move v2, v1

    :cond_54
    return v2
.end method

.method public blacklist getExpirationDate()J
    .registers 12
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 388
    sget-object v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->CARRIER_KEY_TYPES:[I

    array-length v1, v0

    const-wide v2, 0x7fffffffffffffffL

    const/4 v4, 0x0

    move-wide v6, v2

    move v5, v4

    :goto_b
    if-ge v5, v1, :cond_3b

    aget v8, v0, v5

    .line 389
    invoke-virtual {p0, v8}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->isKeyEnabled(I)Z

    move-result v9

    if-nez v9, :cond_16

    goto :goto_38

    .line 392
    :cond_16
    iget-object v9, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 393
    invoke-virtual {v9, v8, v4}, Lcom/android/internal/telephony/Phone;->getCarrierInfoForImsiEncryption(IZ)Landroid/telephony/ImsiEncryptionInfo;

    move-result-object v8

    if-eqz v8, :cond_38

    .line 394
    invoke-virtual {v8}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object v9

    if-eqz v9, :cond_38

    .line 395
    invoke-virtual {v8}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    cmp-long v9, v6, v9

    if-lez v9, :cond_38

    .line 396
    invoke-virtual {v8}, Landroid/telephony/ImsiEncryptionInfo;->getExpirationTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    :cond_38
    :goto_38
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    :cond_3b
    cmp-long p0, v6, v2

    if-eqz p0, :cond_5f

    .line 405
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x240c8400

    add-long/2addr v0, v2

    cmp-long p0, v6, v0

    if-gez p0, :cond_4c

    goto :goto_5f

    .line 410
    :cond_4c
    new-instance p0, Ljava/util/Random;

    invoke-direct {p0}, Ljava/util/Random;-><init>()V

    const v0, 0x48190800

    .line 413
    invoke-virtual {p0, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    const v0, 0x240c8400

    add-int/2addr p0, v0

    int-to-long v0, p0

    sub-long/2addr v6, v0

    goto :goto_68

    .line 406
    :cond_5f
    :goto_5f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    add-long v6, v0, v2

    :goto_68
    return-wide v6
.end method

.method public blacklist getSimCarrierId()I
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 474
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 475
    iget v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mCarrierId:I

    if-lez v0, :cond_b

    goto :goto_11

    :cond_b
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v0

    :goto_11
    return v0

    .line 477
    :cond_12
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getSimCarrierId()I

    move-result p0

    return p0
.end method

.method public blacklist getSimOperator()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 461
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 462
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->updateSimOperator()V

    .line 463
    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    return-object p0

    .line 465
    :cond_c
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/telephony/TelephonyManager;->getSimOperator(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6

    .line 259
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_4b

    const/4 v1, 0x1

    if-eq v0, v1, :cond_e

    const/4 p1, 0x2

    if-eq v0, p1, :cond_4b

    const/4 p1, 0x3

    if-eq v0, p1, :cond_4b

    goto :goto_4e

    .line 263
    :cond_e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 264
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 265
    iget-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/telephony/TelephonyManager;->getSimOperator(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2d

    :cond_29
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->getSimOperator()Ljava/lang/String;

    move-result-object p1

    .line 266
    :goto_2d
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 267
    iget-object v2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getSimCarrierId()I

    move-result v2

    goto :goto_3e

    :cond_3a
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->getSimCarrierId()I

    move-result v2

    .line 268
    :goto_3e
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->isValidDownload(Ljava/lang/String;JI)Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 269
    invoke-direct {p0, v0, v1, p1, v2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->onDownloadComplete(JLjava/lang/String;I)V

    .line 270
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->onPostDownloadProcessing()V

    goto :goto_4e

    .line 261
    :cond_4b
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->handleAlarmOrConfigChange()V

    :cond_4e
    :goto_4e
    return-void
.end method

.method public blacklist isKeyEnabled(I)Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 701
    iget p0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mKeyAvailability:I

    invoke-static {p1, p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->isKeyEnabled(II)Z

    move-result p0

    return p0
.end method

.method public blacklist isValidDownload(Ljava/lang/String;JI)Z
    .registers 7
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 488
    iget-wide v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadId:J

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    .line 489
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "download ID="

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " for completed download does not match stored id="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p2, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDownloadId:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    return v1

    .line 494
    :cond_26
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_67

    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_67

    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    .line 495
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_67

    iget v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mCarrierId:I

    if-eq v0, p4, :cond_41

    goto :goto_67

    .line 502
    :cond_41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Matched MccMnc =  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", carrierId = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", downloadId: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    .line 497
    :cond_67
    :goto_67
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "currentMccMnc="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " storedMccMnc ="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "currentCarrierId = "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "  storedCarrierId = "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mCarrierId:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    return v1
.end method

.method public blacklist parseJsonAndPersistKey(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 23
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    move-object/from16 v10, p0

    move-object/from16 v0, p2

    .line 642
    const-string v11, "key-type"

    const-string v12, "certificate"

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_fd

    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_fd

    const/4 v13, -0x1

    move/from16 v14, p3

    if-ne v14, v13, :cond_1b

    goto/16 :goto_fd

    :cond_1b
    const/4 v1, 0x3

    const/4 v15, 0x0

    .line 648
    :try_start_1d
    invoke-virtual {v0, v15, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v16

    .line 649
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 650
    new-instance v1, Lorg/json/JSONObject;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 651
    const-string v2, "carrier-keys"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    move v8, v15

    .line 652
    :goto_33
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v8, v1, :cond_fc

    .line 653
    invoke-virtual {v9, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 656
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 657
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_54

    :catch_48
    move-exception v0

    goto/16 :goto_cf

    :catch_4b
    move-exception v0

    goto/16 :goto_e4

    .line 659
    :cond_4e
    const-string v2, "public-key"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 664
    :goto_54
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_84

    .line 665
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 666
    const-string v4, "EPDG"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_68

    const/4 v3, 0x1

    goto :goto_85

    .line 668
    :cond_68
    const-string v4, "WLAN"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_84

    .line 669
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid key-type specified: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v10, v3}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    :cond_84
    const/4 v3, 0x2

    .line 672
    :goto_85
    const-string v4, "key-identifier"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 674
    invoke-static {v2}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->cleanCertString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->getKeyInformation([B)Landroid/util/Pair;

    move-result-object v1

    .line 675
    iget-boolean v2, v10, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDeleteOldKeyAfterDownload:Z

    if-eqz v2, :cond_af

    .line 676
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v2

    if-eqz v2, :cond_a8

    .line 677
    iget-object v2, v10, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v5, 0x0

    invoke-virtual {v2, v13, v5}, Lcom/android/internal/telephony/Phone;->deleteCarrierInfoForImsiEncryption(ILjava/lang/String;)V

    goto :goto_ad

    .line 680
    :cond_a8
    iget-object v2, v10, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2, v13}, Lcom/android/internal/telephony/Phone;->deleteCarrierInfoForImsiEncryption(I)V

    .line 683
    :goto_ad
    iput-boolean v15, v10, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mDeleteOldKeyAfterDownload:Z

    .line 685
    :cond_af
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/security/PublicKey;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    move-object/from16 v1, p0

    move-object/from16 v7, v16

    move/from16 v17, v8

    move-object v8, v0

    move-object/from16 v18, v9

    move/from16 v9, p3

    invoke-virtual/range {v1 .. v9}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->savePublicKey(Ljava/security/PublicKey;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;I)V
    :try_end_c9
    .catch Lorg/json/JSONException; {:try_start_1d .. :try_end_c9} :catch_4b
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_c9} :catch_48

    add-int/lit8 v8, v17, 0x1

    move-object/from16 v9, v18

    goto/16 :goto_33

    .line 690
    :goto_cf
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception getting certificate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    goto :goto_fc

    .line 688
    :goto_e4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Json parsing error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    :cond_fc
    :goto_fc
    return-void

    .line 644
    :cond_fd
    :goto_fd
    const-string v0, "jsonStr or mcc, mnc: is empty or carrierId is UNKNOWN_CARRIER_ID"

    invoke-direct {v10, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->loge(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist resetRenewalAlarm()V
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 427
    invoke-direct {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->cleanupRenewalAlarms()V

    .line 428
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v0

    .line 429
    invoke-virtual {p0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->getExpirationDate()J

    move-result-wide v1

    .line 430
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "minExpirationDate: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    .line 431
    iget-object v3, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mContext:Landroid/content/Context;

    const-string v4, "alarm"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/AlarmManager;

    .line 433
    new-instance v4, Landroid/content/Intent;

    const-string v5, "com.android.internal.telephony.carrier_key_download_alarm"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 434
    const-string v5, "android.telephony.extra.SLOT_INDEX"

    invoke-virtual {v4, v5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 435
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mContext:Landroid/content/Context;

    const/high16 v5, 0xc000000

    const/4 v6, 0x0

    invoke-static {v0, v6, v4, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 437
    invoke-virtual {v3, v6, v1, v2, v0}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 438
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setRenewalAlarm: action="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " time="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist savePublicKey(Ljava/security/PublicKey;ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;I)V
    .registers 18
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 822
    new-instance v8, Landroid/telephony/ImsiEncryptionInfo;

    new-instance v6, Ljava/util/Date;

    move-wide v0, p4

    invoke-direct {v6, p4, p5}, Ljava/util/Date;-><init>(J)V

    move-object v0, v8

    move-object v1, p6

    move-object/from16 v2, p7

    move v3, p2

    move-object v4, p3

    move-object v5, p1

    move/from16 v7, p8

    invoke-direct/range {v0 .. v7}, Landroid/telephony/ImsiEncryptionInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/security/PublicKey;Ljava/util/Date;I)V

    move-object v0, p0

    .line 824
    iget-object v0, v0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0, v8}, Lcom/android/internal/telephony/Phone;->setCarrierInfoForImsiEncryption(Landroid/telephony/ImsiEncryptionInfo;)V

    return-void
.end method

.method public blacklist updateSimOperator()V
    .registers 3

    .line 447
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->imsiKeyRetryDownloadOnPhoneUnlock()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 448
    iget-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 449
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_32

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_32

    .line 450
    iput-object v0, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    .line 451
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSimOperator, Initialized mMccMncForDownload = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->mMccMncForDownload:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/CarrierKeyDownloadManager;->logd(Ljava/lang/String;)V

    :cond_32
    return-void
.end method
