.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;
.super Ljava/lang/Object;
.source "NetworkNotificationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NetworkNotificationManager"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$Dependencies;

.field private final mNotificationManager:Landroid/app/NotificationManager;

.field private final mNotificationTypeMap:Landroid/util/SparseIntArray;

.field private final mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/telephony/TelephonyManager;)V
    .registers 4

    .line 101
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;-><init>(Landroid/content/Context;Landroid/telephony/TelephonyManager;Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$Dependencies;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Landroid/telephony/TelephonyManager;Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$Dependencies;)V
    .registers 4

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mContext:Landroid/content/Context;

    .line 109
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$Dependencies;

    .line 110
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 111
    sget-object p2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 p3, 0x0

    .line 112
    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p2

    const-string p3, "notification"

    .line 113
    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/NotificationManager;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    .line 114
    new-instance p2, Landroid/util/SparseIntArray;

    invoke-direct {p2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationTypeMap:Landroid/util/SparseIntArray;

    .line 115
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    return-void
.end method

.method protected static approximateTransportType(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I
    .registers 2

    .line 127
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isVPN()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x4

    return p0

    :cond_8
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->getFirstTransportType(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result p0

    return p0
.end method

.method private static getFirstTransportType(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x40

    if-ge v0, v1, :cond_11

    .line 135
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v1, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_e

    return v0

    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_11
    const/4 p0, -0x1

    return p0
.end method

.method private static getIcon(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_7

    const p0, 0x7f08006c

    return p0

    :cond_7
    const p0, 0x7f08006b

    return p0
.end method

.method private getTransportName(I)Ljava/lang/String;
    .registers 4

    .line 141
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030009

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 143
    :try_start_d
    aget-object p0, v0, p1
    :try_end_f
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_d .. :try_end_f} :catch_10

    return-object p0

    .line 145
    :catch_10
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f0e0038

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private maybeNotifyViaDialog(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;Landroid/app/PendingIntent;)Z
    .registers 12

    .line 352
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->LOST_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    const/4 v0, 0x0

    if-eq p2, p0, :cond_e

    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NO_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    if-eq p2, p0, :cond_e

    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PARTIAL_CONNECTIVITY:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    if-eq p2, p0, :cond_e

    return v0

    :cond_e
    const p0, 0x7f050004

    .line 357
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-nez p0, :cond_18

    return v0

    :cond_18
    const/4 p0, 0x1

    .line 364
    :try_start_19
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p1

    if-eqz p1, :cond_3b

    invoke-virtual {p3}, Landroid/app/PendingIntent;->isActivity()Z

    move-result p1

    if-eqz p1, :cond_3b

    .line 367
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x21

    if-lt p1, p2, :cond_3b

    .line 375
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p1

    .line 376
    invoke-virtual {p1, p0}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityLaunchAllowed(Z)V

    .line 377
    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    :goto_36
    move-object v7, p1

    goto :goto_3d

    :catch_38
    move-exception v0

    move-object p1, v0

    goto :goto_48

    :cond_3b
    const/4 p1, 0x0

    goto :goto_36

    :goto_3d
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p3

    .line 381
    invoke-virtual/range {v0 .. v7}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_47
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_19 .. :try_end_47} :catch_38

    goto :goto_4f

    .line 383
    :goto_48
    sget-object p2, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->TAG:Ljava/lang/String;

    const-string p3, "Error sending dialog PendingIntent"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4f
    return p0
.end method

.method static nameOf(I)Ljava/lang/String;
    .registers 1

    .line 455
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->getFromId(I)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 456
    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const-string p0, "UNKNOWN"

    return-object p0
.end method

.method public static priority(Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)I
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 468
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_20

    const/4 v2, 0x2

    if-eq p0, v1, :cond_1f

    const/4 v1, 0x3

    if-eq p0, v2, :cond_1e

    const/4 v2, 0x5

    if-eq p0, v1, :cond_1d

    const/4 v1, 0x4

    if-eq p0, v1, :cond_1b

    if-eq p0, v2, :cond_1a

    return v0

    :cond_1a
    return v1

    :cond_1b
    const/4 p0, 0x6

    return p0

    :cond_1d
    return v2

    :cond_1e
    return v1

    :cond_1f
    return v2

    :cond_20
    return v1
.end method

.method public static tagFor(I)Ljava/lang/String;
    .registers 2

    .line 450
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "ConnectivityNotification:%d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public clearNotification(I)V
    .registers 7

    .line 401
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationTypeMap:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v0

    if-gez v0, :cond_9

    return-void

    .line 404
    :cond_9
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->tagFor(I)Ljava/lang/String;

    move-result-object v0

    .line 405
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationTypeMap:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v1

    .line 407
    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->TAG:Ljava/lang/String;

    .line 408
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->nameOf(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 407
    const-string v4, "clearing notification tag=%s event=%s"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    :try_start_26
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v2, v0, v1}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V
    :try_end_2b
    .catch Ljava/lang/NullPointerException; {:try_start_26 .. :try_end_2b} :catch_2c

    goto :goto_40

    :catch_2c
    move-exception v2

    .line 413
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->TAG:Ljava/lang/String;

    .line 414
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->nameOf(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 413
    const-string v1, "failed to clear notification tag=%s event=%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 416
    :goto_40
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationTypeMap:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->delete(I)V

    return-void
.end method

.method public clearNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)V
    .registers 4

    .line 392
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationTypeMap:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    .line 393
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->getFromId(I)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    move-result-object v0

    if-eq p2, v0, :cond_d

    return-void

    .line 397
    :cond_d
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(I)V

    return-void
.end method

.method public setProvNotificationVisible(ZILjava/lang/String;)V
    .registers 13

    if-eqz p1, :cond_2f

    .line 426
    const-string p1, ":"

    invoke-virtual {p3, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 427
    new-instance p3, Landroid/content/Intent;

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-direct {p3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 429
    :try_start_10
    const-string v1, "provision.phone.id"

    const/4 v2, 0x1

    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p3, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    :try_end_1c
    .catch Ljava/lang/NumberFormatException; {:try_start_10 .. :try_end_1c} :catch_1c

    .line 431
    :catch_1c
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mContext:Landroid/content/Context;

    const/high16 v1, 0x4000000

    invoke-static {p1, v0, p3, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    .line 433
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->SIGN_IN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    move v3, p2

    invoke-virtual/range {v2 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->showNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/app/PendingIntent;Z)V

    return-void

    :cond_2f
    move-object v2, p0

    move v3, p2

    .line 435
    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(I)V

    return-void
.end method

.method public showNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/app/PendingIntent;Z)V
    .registers 27

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    const/4 v5, 0x0

    .line 286
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 179
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->tagFor(I)Ljava/lang/String;

    move-result-object v7

    .line 180
    iget v8, v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->eventId:I

    .line 183
    const-string v9, ""

    if-eqz v3, :cond_73

    .line 184
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->approximateTransportType(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result v10

    .line 185
    iget-object v11, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkInfo:Landroid/net/NetworkInfo;

    invoke-virtual {v11}, Landroid/net/NetworkInfo;->getExtraInfo()Ljava/lang/String;

    move-result-object v11

    .line 186
    iget-object v12, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    if-eqz v12, :cond_48

    invoke-virtual {v12}, Landroid/net/LinkProperties;->getCaptivePortalData()Landroid/net/CaptivePortalData;

    move-result-object v12

    if-eqz v12, :cond_48

    iget-object v12, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    .line 187
    invoke-virtual {v12}, Landroid/net/LinkProperties;->getCaptivePortalData()Landroid/net/CaptivePortalData;

    move-result-object v12

    .line 188
    invoke-virtual {v12}, Landroid/net/CaptivePortalData;->getVenueFriendlyName()Ljava/lang/CharSequence;

    move-result-object v12

    .line 187
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_48

    .line 189
    iget-object v9, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v9}, Landroid/net/LinkProperties;->getCaptivePortalData()Landroid/net/CaptivePortalData;

    move-result-object v9

    invoke-virtual {v9}, Landroid/net/CaptivePortalData;->getVenueFriendlyName()Ljava/lang/CharSequence;

    move-result-object v9

    goto :goto_67

    .line 190
    :cond_48
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_50

    move-object v9, v11

    goto :goto_67

    .line 193
    :cond_50
    iget-object v11, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v11}, Landroid/net/NetworkCapabilities;->getSsid()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/net/wifi/WifiInfo;->sanitizeSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_5d

    goto :goto_67

    .line 194
    :cond_5d
    iget-object v9, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$Dependencies;

    invoke-virtual {v9}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$Dependencies;->getBidiFormatter()Landroid/text/BidiFormatter;

    move-result-object v9

    invoke-virtual {v9, v11}, Landroid/text/BidiFormatter;->unicodeWrap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 197
    :goto_67
    iget-object v11, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/16 v12, 0xc

    invoke-virtual {v11, v12}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v11

    if-nez v11, :cond_74

    goto/16 :goto_2ec

    :cond_73
    move v10, v5

    .line 206
    :cond_74
    iget-object v11, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationTypeMap:Landroid/util/SparseIntArray;

    invoke-virtual {v11, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v11

    .line 207
    invoke-static {v11}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->getFromId(I)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    move-result-object v11

    .line 208
    invoke-static {v11}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->priority(Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)I

    move-result v12

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->priority(Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)I

    move-result v13

    if-le v12, v13, :cond_9c

    .line 209
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->TAG:Ljava/lang/String;

    .line 211
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v2, v1, v11}, [Ljava/lang/Object;

    move-result-object v1

    .line 209
    const-string v2, "ignoring notification %s for network %s with existing notification %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 214
    :cond_9c
    invoke-virtual/range {p0 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(I)V

    .line 217
    sget-object v12, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->TAG:Ljava/lang/String;

    .line 219
    invoke-static {v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->nameOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v0, v10}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->getTransportName(I)Ljava/lang/String;

    move-result-object v14

    invoke-static/range {p6 .. p6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    filled-new-array {v7, v13, v14, v9, v15}, [Ljava/lang/Object;

    move-result-object v13

    .line 217
    const-string v14, "showNotification tag=%s event=%s transport=%s name=%s highPriority=%s"

    invoke-static {v14, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    iget-object v13, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-virtual {v13}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v13

    if-eqz p6, :cond_de

    .line 223
    invoke-direct {v0, v13, v2, v4}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->maybeNotifyViaDialog(Landroid/content/res/Resources;Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;Landroid/app/PendingIntent;)Z

    move-result v14

    if-eqz v14, :cond_de

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notified via dialog for event "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->nameOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 230
    :cond_de
    iget-object v14, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 231
    invoke-virtual {v14}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->getResourcesContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v10}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->getIcon(I)I

    move-result v15

    .line 230
    invoke-static {v14, v15}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v14

    .line 232
    sget-object v15, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PARTIAL_CONNECTIVITY:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    if-ne v2, v15, :cond_fb

    const v5, 0x7f050006

    .line 233
    invoke-virtual {v13, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v5

    if-eqz v5, :cond_fb

    const/4 v5, 0x1

    goto :goto_fc

    :cond_fb
    const/4 v5, 0x0

    :goto_fc
    move/from16 v16, v5

    if-eqz v5, :cond_105

    .line 235
    const-string v5, "Showing partial connectivity as NO_INTERNET"

    invoke-static {v12, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    :cond_105
    sget-object v5, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NO_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    move-object/from16 v17, v6

    if-eq v2, v5, :cond_10d

    if-eqz v16, :cond_124

    :cond_10d
    const/4 v6, 0x1

    if-ne v10, v6, :cond_124

    .line 239
    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v3

    const v5, 0x7f0e003f

    invoke-virtual {v13, v5, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const v5, 0x7f0e0040

    .line 240
    invoke-virtual {v13, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_226

    .line 241
    :cond_124
    sget-object v6, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PRIVATE_DNS_BROKEN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    if-ne v2, v6, :cond_152

    if-nez v10, :cond_133

    const v3, 0x7f0e0030

    .line 243
    invoke-virtual {v13, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x1

    goto :goto_149

    :cond_133
    const/4 v6, 0x1

    if-ne v10, v6, :cond_142

    .line 245
    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v3

    const v5, 0x7f0e003f

    invoke-virtual {v13, v5, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_149

    :cond_142
    const v3, 0x7f0e0039

    .line 247
    invoke-virtual {v13, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_149
    const v5, 0x7f0e003a

    .line 249
    invoke-virtual {v13, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_226

    :cond_152
    const/4 v6, 0x1

    if-ne v2, v15, :cond_16b

    if-ne v10, v6, :cond_16b

    const v3, 0x7f0e0033

    .line 252
    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v13, v3, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const v5, 0x7f0e0034

    .line 253
    invoke-virtual {v13, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_226

    :cond_16b
    move-object/from16 v18, v9

    .line 254
    sget-object v9, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->LOST_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    if-ne v2, v9, :cond_187

    if-ne v10, v6, :cond_187

    .line 256
    filled-new-array/range {v18 .. v18}, [Ljava/lang/Object;

    move-result-object v3

    const v5, 0x7f0e003f

    invoke-virtual {v13, v5, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const v5, 0x7f0e0040

    .line 257
    invoke-virtual {v13, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_226

    .line 258
    :cond_187
    sget-object v9, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->SIGN_IN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    if-ne v2, v9, :cond_1ff

    if-eqz v10, :cond_1c0

    const v3, 0x7f0e0032

    if-eq v10, v6, :cond_1ac

    const v5, 0x7f0e0031

    .line 286
    filled-new-array/range {v17 .. v17}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v13, v5, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 287
    filled-new-array/range {v18 .. v18}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v13, v3, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_1a5
    move-object/from16 v19, v5

    move-object v5, v3

    move-object/from16 v3, v19

    goto/16 :goto_226

    :cond_1ac
    const v5, 0x7f0e003e

    .line 261
    filled-new-array/range {v17 .. v17}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v13, v5, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 262
    filled-new-array/range {v18 .. v18}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v13, v3, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1a5

    :cond_1c0
    const v5, 0x7f0e002d

    .line 265
    invoke-virtual {v13, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 268
    iget-object v3, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v3}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v3

    .line 270
    instance-of v6, v3, Landroid/net/TelephonyNetworkSpecifier;

    if-eqz v6, :cond_1d8

    .line 271
    check-cast v3, Landroid/net/TelephonyNetworkSpecifier;

    invoke-virtual {v3}, Landroid/net/TelephonyNetworkSpecifier;->getSubscriptionId()I

    move-result v3

    goto :goto_1db

    :cond_1d8
    const v3, 0x7fffffff

    .line 274
    :goto_1db
    iget-object v6, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v6, v3}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 275
    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v3

    .line 276
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1f3

    const v3, 0x7f0e002f

    .line 277
    invoke-virtual {v13, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1a5

    :cond_1f3
    const v6, 0x7f0e002e

    .line 280
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v13, v6, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1a5

    .line 290
    :cond_1ff
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NETWORK_SWITCH:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    if-ne v2, v3, :cond_2ca

    .line 291
    invoke-direct {v0, v10}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->getTransportName(I)Ljava/lang/String;

    move-result-object v3

    .line 292
    invoke-static/range {p4 .. p4}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->approximateTransportType(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result v5

    invoke-direct {v0, v5}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->getTransportName(I)Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f0e0035

    .line 293
    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v13, v6, v9}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const v9, 0x7f0e0036

    .line 294
    filled-new-array {v5, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v13, v9, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move-object v3, v6

    :goto_226
    if-eqz v11, :cond_22a

    const/4 v6, 0x1

    goto :goto_22b

    :cond_22a
    const/4 v6, 0x0

    :goto_22b
    if-eqz p6, :cond_232

    if-nez v6, :cond_232

    .line 313
    const-string v6, "NETWORK_ALERTS"

    goto :goto_234

    :cond_232
    const-string v6, "NETWORK_STATUS"

    .line 314
    :goto_234
    new-instance v9, Landroid/app/Notification$Builder;

    iget-object v10, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mContext:Landroid/content/Context;

    invoke-direct {v9, v10, v6}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 315
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object v9

    sget-object v10, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NETWORK_SWITCH:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    if-ne v2, v10, :cond_249

    const/4 v11, 0x1

    goto :goto_24a

    :cond_249
    const/4 v11, 0x0

    .line 316
    :goto_24a
    invoke-virtual {v9, v11}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v9

    .line 317
    invoke-virtual {v9, v14}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v9

    const v11, 0x7f050002

    .line 318
    invoke-virtual {v13, v11}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v11

    invoke-virtual {v9, v11}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v9

    .line 319
    invoke-virtual {v9, v3}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v9

    iget-object v11, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mContext:Landroid/content/Context;

    const v12, 0x106001c

    .line 320
    invoke-virtual {v11, v12}, Landroid/content/Context;->getColor(I)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object v9

    .line 321
    invoke-virtual {v9, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 322
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v3

    const/4 v4, 0x1

    .line 323
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 324
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    sget-object v9, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->SIGN_IN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    if-ne v2, v9, :cond_28d

    const v11, 0x7f050005

    .line 328
    invoke-virtual {v13, v11}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v11

    if-eqz v11, :cond_28d

    goto :goto_28e

    :cond_28d
    const/4 v4, 0x0

    .line 327
    :goto_28e
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    if-ne v2, v10, :cond_2a1

    .line 331
    new-instance v4, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v4}, Landroid/app/Notification$BigTextStyle;-><init>()V

    invoke-virtual {v4, v5}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    goto :goto_2a4

    .line 333
    :cond_2a1
    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    :goto_2a4
    if-ne v2, v9, :cond_2b2

    .line 337
    new-instance v2, Landroid/app/Notification$TvExtender;

    invoke-direct {v2}, Landroid/app/Notification$TvExtender;-><init>()V

    invoke-virtual {v2, v6}, Landroid/app/Notification$TvExtender;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$TvExtender;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->extend(Landroid/app/Notification$Extender;)Landroid/app/Notification$Builder;

    .line 340
    :cond_2b2
    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    .line 342
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationTypeMap:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v1, v8}, Landroid/util/SparseIntArray;->put(II)V

    .line 344
    :try_start_2bb
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v0, v7, v8, v2}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V
    :try_end_2c0
    .catch Ljava/lang/NullPointerException; {:try_start_2bb .. :try_end_2c0} :catch_2c1

    return-void

    :catch_2c1
    move-exception v0

    .line 346
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->TAG:Ljava/lang/String;

    const-string v2, "setNotificationVisible: visible notificationManager error"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_2ca
    if-eq v2, v5, :cond_2ec

    if-ne v2, v15, :cond_2cf

    goto :goto_2ec

    .line 302
    :cond_2cf
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unknown notification type "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " on network transport "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    invoke-direct {v0, v10}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->getTransportName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 302
    invoke-static {v12, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2ec
    :goto_2ec
    return-void
.end method

.method public showToast(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 5

    .line 440
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->approximateTransportType(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->getTransportName(I)Ljava/lang/String;

    move-result-object p1

    .line 441
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->approximateTransportType(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result p2

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->getTransportName(I)Ljava/lang/String;

    move-result-object p2

    .line 442
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e0037

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 444
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->mContext:Landroid/content/Context;

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
