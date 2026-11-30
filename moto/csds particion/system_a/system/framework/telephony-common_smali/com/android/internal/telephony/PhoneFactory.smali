.class public Lcom/android/internal/telephony/PhoneFactory;
.super Ljava/lang/Object;
.source "PhoneFactory.java"


# static fields
.field private static blacklist sCellularNetworkValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator; = null

.field private static blacklist sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface; = null

.field private static greylist sContext:Landroid/content/Context; = null
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation
.end field

.field private static blacklist sEuiccCardController:Lcom/android/internal/telephony/euicc/EuiccCardController; = null
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private static blacklist sEuiccController:Lcom/android/internal/telephony/euicc/EuiccController; = null
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private static blacklist sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags; = null
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private static blacklist sIntentBroadcaster:Lcom/android/internal/telephony/IntentBroadcaster; = null

.field private static final blacklist sLocalLogs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/android/internal/telephony/LocalLog;",
            ">;"
        }
    .end annotation
.end field

.field static final blacklist sLockProxyPhones:Ljava/lang/Object;

.field private static greylist sMadeDefaults:Z = false
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation
.end field

.field private static blacklist sMetricsCollector:Lcom/android/internal/telephony/metrics/MetricsCollector;

.field private static blacklist sNotificationChannelController:Lcom/android/internal/telephony/util/NotificationChannelController;

.field private static blacklist sPhone:Lcom/android/internal/telephony/Phone;

.field private static blacklist sPhoneConfigurationManager:Lcom/android/internal/telephony/PhoneConfigurationManager;

.field private static greylist sPhoneNotifier:Lcom/android/internal/telephony/PhoneNotifier;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation
.end field

.field private static blacklist sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

.field private static blacklist sPhones:[Lcom/android/internal/telephony/Phone;

.field private static blacklist sProxyController:Lcom/android/internal/telephony/ProxyController;

.field private static blacklist sRadioHalCapabilities:Lcom/android/internal/telephony/RadioInterfaceCapabilityController;

.field private static blacklist sSimultaneousCallingTracker:Lcom/android/internal/telephony/SimultaneousCallingTracker;

.field private static blacklist sSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

.field private static blacklist sTelephonyNetworkFactories:[Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

.field private static blacklist sUiccController:Lcom/android/internal/telephony/uicc/UiccController;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 81
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLockProxyPhones:Ljava/lang/Object;

    .line 107
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLocalLogs:Ljava/util/HashMap;

    .line 110
    new-instance v0, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist addLocalLog(Ljava/lang/String;I)V
    .registers 5

    .line 543
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLocalLogs:Ljava/util/HashMap;

    monitor-enter v0

    .line 544
    :try_start_3
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 547
    new-instance v1, Lcom/android/internal/telephony/LocalLog;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 548
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    goto :goto_31

    .line 545
    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "key "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " already present"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 548
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_13

    throw p0
.end method

.method public static greylist-max-r calculatePreferredNetworkType(I)I
    .registers 5
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 470
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    const-string v1, "PhoneFactory"

    if-nez v0, :cond_14

    .line 471
    const-string p0, "Invalid phoneId return default network mode "

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    sget p0, Lcom/android/internal/telephony/RILConstants;->PREFERRED_NETWORK_MODE:I

    invoke-static {p0}, Landroid/telephony/RadioAccessFamily;->getRafFromNetworkType(I)I

    move-result p0

    return p0

    .line 474
    :cond_14
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/Phone;->getAllowedNetworkTypes(I)J

    move-result-wide v2

    long-to-int v0, v2

    .line 476
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "calculatePreferredNetworkType: phoneId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " networkType = "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private static blacklist createPhone(Landroid/content/Context;I)Lcom/android/internal/telephony/Phone;
    .registers 11

    .line 370
    sget v0, Lcom/android/internal/telephony/RILConstants;->PREFERRED_NETWORK_MODE:I

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->getPhoneType(I)I

    move-result v0

    .line 371
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Creating Phone with type = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PhoneFactory"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_28

    const/4 v0, 0x6

    :cond_28
    move v6, v0

    .line 376
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v0

    const-class v1, Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v1

    .line 378
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v3, v0, p1

    sget-object v4, Lcom/android/internal/telephony/PhoneFactory;->sPhoneNotifier:Lcom/android/internal/telephony/PhoneNotifier;

    .line 380
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v7

    sget-object v8, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    move-object v2, p0

    move v5, p1

    .line 378
    invoke-virtual/range {v1 .. v8}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makePhone(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;IILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    .line 596
    new-instance v0, Lcom/android/internal/telephony/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p1, v1}, Lcom/android/internal/telephony/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 597
    const-string p1, "PhoneFactory:"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 598
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " sMadeDefaults="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/android/internal/telephony/PhoneFactory;->sMadeDefaults:Z

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 600
    sget-object p1, Lcom/android/internal/telephony/PhoneFactory;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    invoke-virtual {p1, p0, v0, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 601
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 603
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p1

    const/4 v1, 0x0

    .line 604
    :goto_2f
    array-length v2, p1

    if-ge v1, v2, :cond_75

    .line 605
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 606
    aget-object v2, p1, v1

    .line 609
    :try_start_37
    invoke-virtual {v2, p0, v0, p2}, Lcom/android/internal/telephony/Phone;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_3a} :catch_55

    .line 615
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 616
    const-string v2, "++++++++++++++++++++++++++++++++"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 618
    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sTelephonyNetworkFactories:[Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0, v0, p2}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 620
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 621
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 622
    const-string v2, "++++++++++++++++++++++++++++++++"

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_72

    :catch_55
    move-exception v2

    .line 611
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Telephony DebugService: Could not get Phone["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] e="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_72
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 625
    :cond_75
    const-string p1, "UiccController:"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 626
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 628
    :try_start_7d
    sget-object p1, Lcom/android/internal/telephony/PhoneFactory;->sUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {p1, p0, v0, p2}, Lcom/android/internal/telephony/uicc/UiccController;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_82} :catch_83

    goto :goto_87

    :catch_83
    move-exception p1

    .line 630
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 632
    :goto_87
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 633
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 634
    const-string p1, "++++++++++++++++++++++++++++++++"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 636
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 637
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 638
    const-string p1, "++++++++++++++++++++++++++++++++"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 640
    const-string p1, "sRadioHalCapabilities:"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 641
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 643
    :try_start_a5
    sget-object p1, Lcom/android/internal/telephony/PhoneFactory;->sRadioHalCapabilities:Lcom/android/internal/telephony/RadioInterfaceCapabilityController;

    invoke-virtual {p1, p0, v0, p2}, Lcom/android/internal/telephony/RadioInterfaceCapabilityController;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_aa} :catch_ab

    goto :goto_af

    :catch_ab
    move-exception p1

    .line 645
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 647
    :goto_af
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 648
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 649
    const-string p1, "++++++++++++++++++++++++++++++++"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 651
    const-string p1, "LocalLogs:"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 652
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 653
    sget-object p1, Lcom/android/internal/telephony/PhoneFactory;->sLocalLogs:Ljava/util/HashMap;

    monitor-enter p1

    .line 654
    :try_start_c5
    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_cd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 655
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 656
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 657
    sget-object v3, Lcom/android/internal/telephony/PhoneFactory;->sLocalLogs:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {v2, p0, v0, p2}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 658
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    goto :goto_cd

    :catchall_ee
    move-exception p0

    goto/16 :goto_17d

    .line 660
    :cond_f1
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 661
    monitor-exit p1
    :try_end_f5
    .catchall {:try_start_c5 .. :try_end_f5} :catchall_ee

    .line 662
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 663
    const-string p1, "++++++++++++++++++++++++++++++++"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 665
    const-string p1, "SharedPreferences:"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 666
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 668
    :try_start_105
    sget-object p1, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    if-eqz p1, :cond_143

    .line 669
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 670
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    .line 671
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_119
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_143

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 672
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_13e
    .catch Ljava/lang/Exception; {:try_start_105 .. :try_end_13e} :catch_13f

    goto :goto_119

    :catch_13f
    move-exception p1

    .line 676
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 678
    :cond_143
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 679
    const-string p1, "++++++++++++++++++++++++++++++++"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 680
    const-string p1, "DebugEvents:"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 681
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 683
    :try_start_153
    invoke-static {p0, v0, p2}, Landroid/telephony/AnomalyReporter;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_156
    .catch Ljava/lang/Exception; {:try_start_153 .. :try_end_156} :catch_157

    goto :goto_15b

    :catch_157
    move-exception p0

    .line 685
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 687
    :goto_15b
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 688
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 690
    const-string p0, "++++++++++++++++++++++++++++++++"

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 691
    const-string p0, "Flag Configurations:"

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 692
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 693
    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->reflectAndPrintFlagConfigs(Lcom/android/internal/telephony/IndentingPrintWriter;)V

    .line 694
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 695
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 696
    const-string p0, "++++++++++++++++++++++++++++++++"

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 661
    :goto_17d
    :try_start_17d
    monitor-exit p1
    :try_end_17e
    .catchall {:try_start_17d .. :try_end_17e} :catchall_ee

    throw p0
.end method

.method public static blacklist getCommandsInterfaces()[Lcom/android/internal/telephony/CommandsInterface;
    .registers 2

    .line 527
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLockProxyPhones:Ljava/lang/Object;

    monitor-enter v0

    .line 528
    :try_start_3
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    .line 529
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static greylist getDefaultPhone()Lcom/android/internal/telephony/Phone;
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 385
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLockProxyPhones:Ljava/lang/Object;

    monitor-enter v0

    .line 386
    :try_start_3
    sget-boolean v1, Lcom/android/internal/telephony/PhoneFactory;->sMadeDefaults:Z

    if-eqz v1, :cond_d

    .line 389
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhone:Lcom/android/internal/telephony/Phone;

    monitor-exit v0

    return-object v1

    :catchall_b
    move-exception v1

    goto :goto_15

    .line 387
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Default phones haven\'t been made yet!"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 390
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_b

    throw v1
.end method

.method public static greylist-max-r getDefaultSubscription()I
    .registers 1
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 484
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultSubId()I

    move-result v0

    return v0
.end method

.method public static blacklist getMetricsCollector()Lcom/android/internal/telephony/metrics/MetricsCollector;
    .registers 1

    .line 571
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sMetricsCollector:Lcom/android/internal/telephony/metrics/MetricsCollector;

    return-object v0
.end method

.method public static blacklist getNetworkFactory(I)Lcom/android/internal/telephony/data/TelephonyNetworkFactory;
    .registers 4

    .line 438
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLockProxyPhones:Ljava/lang/Object;

    monitor-enter v0

    .line 439
    :try_start_3
    sget-boolean v1, Lcom/android/internal/telephony/PhoneFactory;->sMadeDefaults:Z

    if-eqz v1, :cond_24

    const v1, 0x7fffffff

    if-ne p0, v1, :cond_15

    .line 445
    sget-object p0, Lcom/android/internal/telephony/PhoneFactory;->sPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p0

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_2c

    .line 451
    :cond_15
    :goto_15
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sTelephonyNetworkFactories:[Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    if-eqz v1, :cond_21

    if-ltz p0, :cond_21

    array-length v2, v1

    if-ge p0, v2, :cond_21

    .line 453
    aget-object p0, v1, p0

    goto :goto_22

    :cond_21
    const/4 p0, 0x0

    .line 458
    :goto_22
    monitor-exit v0

    return-object p0

    .line 440
    :cond_24
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Default phones haven\'t been made yet!"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 459
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_13

    throw p0
.end method

.method public static greylist getPhone(I)Lcom/android/internal/telephony/Phone;
    .registers 4
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 398
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLockProxyPhones:Ljava/lang/Object;

    monitor-enter v0

    .line 399
    :try_start_3
    sget-boolean v1, Lcom/android/internal/telephony/PhoneFactory;->sMadeDefaults:Z

    if-eqz v1, :cond_1e

    const v1, 0x7fffffff

    if-ne p0, v1, :cond_11

    .line 406
    sget-object p0, Lcom/android/internal/telephony/PhoneFactory;->sPhone:Lcom/android/internal/telephony/Phone;

    goto :goto_1c

    :catchall_f
    move-exception p0

    goto :goto_26

    :cond_11
    if-ltz p0, :cond_1b

    .line 411
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    array-length v2, v1

    if-ge p0, v2, :cond_1b

    .line 412
    aget-object p0, v1, p0

    goto :goto_1c

    :cond_1b
    const/4 p0, 0x0

    .line 418
    :goto_1c
    monitor-exit v0

    return-object p0

    .line 400
    :cond_1e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Default phones haven\'t been made yet!"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 419
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_f

    throw p0
.end method

.method public static greylist-max-r getPhones()[Lcom/android/internal/telephony/Phone;
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 424
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLockProxyPhones:Ljava/lang/Object;

    monitor-enter v0

    .line 425
    :try_start_3
    sget-boolean v1, Lcom/android/internal/telephony/PhoneFactory;->sMadeDefaults:Z

    if-eqz v1, :cond_d

    .line 428
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    monitor-exit v0

    return-object v1

    :catchall_b
    move-exception v1

    goto :goto_15

    .line 426
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Default phones haven\'t been made yet!"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 429
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_b

    throw v1
.end method

.method public static blacklist getSmsController()Lcom/android/internal/telephony/SmsController;
    .registers 3

    .line 515
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLockProxyPhones:Ljava/lang/Object;

    monitor-enter v0

    .line 516
    :try_start_3
    sget-boolean v1, Lcom/android/internal/telephony/PhoneFactory;->sMadeDefaults:Z

    if-eqz v1, :cond_11

    .line 519
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sProxyController:Lcom/android/internal/telephony/ProxyController;

    invoke-virtual {v1}, Lcom/android/internal/telephony/ProxyController;->getSmsController()Lcom/android/internal/telephony/SmsController;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    goto :goto_19

    .line 517
    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Default phones haven\'t been made yet!"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 520
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_f

    throw v1
.end method

.method public static blacklist isSMSPromptEnabled()Z
    .registers 4

    .line 489
    const-string v0, "PhoneFactory"

    const/4 v1, 0x0

    .line 492
    :try_start_3
    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "multi_sim_sms_prompt"

    invoke-static {v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2
    :try_end_f
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_3 .. :try_end_f} :catch_10

    goto :goto_16

    .line 495
    :catch_10
    const-string v2, "Settings Exception Reading Dual Sim SMS Prompt Values"

    invoke-static {v0, v2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v1

    :goto_16
    if-nez v2, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v1, 0x1

    .line 498
    :goto_1a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SMS Prompt option:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public static blacklist localLog(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 561
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLocalLogs:Ljava/util/HashMap;

    monitor-enter v0

    .line 562
    :try_start_3
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 565
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    .line 566
    monitor-exit v0

    return-void

    :catchall_14
    move-exception p0

    goto :goto_32

    .line 563
    :cond_16
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "key "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 566
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_14

    throw p0
.end method

.method public static greylist makeDefaultPhone(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 19
    .param p1    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 129
    sget-object v8, Lcom/android/internal/telephony/PhoneFactory;->sLockProxyPhones:Ljava/lang/Object;

    monitor-enter v8

    .line 130
    :try_start_7
    sget-boolean v1, Lcom/android/internal/telephony/PhoneFactory;->sMadeDefaults:Z

    if-nez v1, :cond_221

    .line 131
    sput-object v0, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    .line 134
    invoke-static {}, Lcom/android/internal/telephony/TelephonyDevController;->create()Lcom/android/internal/telephony/TelephonyDevController;

    .line 136
    invoke-static {}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->getInstance()Lcom/android/internal/telephony/metrics/TelephonyMetrics;

    move-result-object v1

    .line 137
    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->setContext(Landroid/content/Context;)V
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_ad

    const/4 v9, 0x0

    move v1, v9

    :catch_19
    :goto_19
    const/4 v10, 0x1

    add-int/2addr v1, v10

    .line 147
    :try_start_1b
    new-instance v2, Landroid/net/LocalServerSocket;

    const-string v3, "com.android.internal.telephony"

    invoke-direct {v2, v3}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_22} :catch_20f
    .catchall {:try_start_1b .. :try_end_22} :catchall_ad

    .line 166
    :try_start_22
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v1

    const-class v2, Lcom/android/internal/telephony/TelephonyComponentFactory;

    .line 167
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v11

    .line 170
    new-instance v1, Lcom/android/internal/telephony/metrics/MetricsCollector;

    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-direct {v1, v0, v2}, Lcom/android/internal/telephony/metrics/MetricsCollector;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sMetricsCollector:Lcom/android/internal/telephony/metrics/MetricsCollector;

    .line 172
    invoke-virtual {v11, v0, v7}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeDefaultPhoneNotifier(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/DefaultPhoneNotifier;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhoneNotifier:Lcom/android/internal/telephony/PhoneNotifier;

    .line 174
    invoke-static/range {p0 .. p0}, Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;->getDefault(Landroid/content/Context;)I

    move-result v12

    .line 175
    const-string v1, "PhoneFactory"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cdma Subscription set to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v13

    .line 182
    new-array v14, v13, [I

    .line 183
    new-array v1, v13, [Lcom/android/internal/telephony/Phone;

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    .line 184
    new-array v1, v13, [Lcom/android/internal/telephony/RIL;

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    .line 185
    new-array v1, v13, [Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sTelephonyNetworkFactories:[Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    move v15, v9

    :goto_70
    if-ge v15, v13, :cond_b0

    .line 190
    sget v1, Lcom/android/internal/telephony/RILConstants;->PREFERRED_NETWORK_MODE:I

    aput v1, v14, v15

    .line 192
    const-string v1, "PhoneFactory"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Network Mode set to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, v14, v15

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    sget-object v16, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    aget v1, v14, v15

    .line 194
    invoke-static {v1}, Landroid/telephony/RadioAccessFamily;->getRafFromNetworkType(I)I

    move-result v3

    .line 195
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object v1, v11

    move-object/from16 v2, p0

    move v4, v12

    move-object/from16 v6, p1

    .line 193
    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeRil(Landroid/content/Context;IILjava/lang/Integer;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/RIL;

    move-result-object v1

    aput-object v1, v16, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_70

    :catchall_ad
    move-exception v0

    goto/16 :goto_223

    .line 197
    :cond_b0
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {v11, v0, v13, v1}, Lcom/android/internal/telephony/TelephonyComponentFactory;->initRadioManager(Landroid/content/Context;I[Lcom/android/internal/telephony/CommandsInterface;)V

    if-lez v13, :cond_ce

    .line 200
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v1, v1, v9

    .line 201
    invoke-interface {v1, v9}, Lcom/android/internal/telephony/CommandsInterface;->getHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object v1

    .line 200
    invoke-static {v0, v1}, Lcom/android/internal/telephony/RadioConfig;->make(Landroid/content/Context;Lcom/android/internal/telephony/HalVersion;)Lcom/android/internal/telephony/RadioConfig;

    move-result-object v1

    .line 202
    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v2, v2, v9

    invoke-static {v1, v2}, Lcom/android/internal/telephony/RadioInterfaceCapabilityController;->init(Lcom/android/internal/telephony/RadioConfig;Lcom/android/internal/telephony/CommandsInterface;)Lcom/android/internal/telephony/RadioInterfaceCapabilityController;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sRadioHalCapabilities:Lcom/android/internal/telephony/RadioInterfaceCapabilityController;

    goto :goto_db

    .line 206
    :cond_ce
    sget-object v1, Lcom/android/internal/telephony/HalVersion;->UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    invoke-static {v0, v1}, Lcom/android/internal/telephony/RadioConfig;->make(Landroid/content/Context;Lcom/android/internal/telephony/HalVersion;)Lcom/android/internal/telephony/RadioConfig;

    move-result-object v1

    const/4 v2, 0x0

    .line 207
    invoke-static {v1, v2}, Lcom/android/internal/telephony/RadioInterfaceCapabilityController;->init(Lcom/android/internal/telephony/RadioConfig;Lcom/android/internal/telephony/CommandsInterface;)Lcom/android/internal/telephony/RadioInterfaceCapabilityController;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sRadioHalCapabilities:Lcom/android/internal/telephony/RadioInterfaceCapabilityController;

    .line 214
    :goto_db
    invoke-static/range {p0 .. p0}, Lcom/android/internal/telephony/uicc/UiccController;->make(Landroid/content/Context;)Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 216
    const-string v1, "PhoneFactory"

    const-string v2, "Creating SubscriptionManagerService"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v11, v0, v1, v7}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeSubscriptionManagerService(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 224
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v1

    const-class v2, Lcom/android/internal/telephony/MultiSimSettingController;

    .line 225
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 224
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v1

    .line 225
    invoke-virtual {v1, v0, v7}, Lcom/android/internal/telephony/TelephonyComponentFactory;->initMultiSimSettingController(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/MultiSimSettingController;

    .line 227
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.telephony.euicc"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11f

    .line 229
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-static {v0, v1}, Lcom/android/internal/telephony/euicc/EuiccController;->init(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/euicc/EuiccController;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sEuiccController:Lcom/android/internal/telephony/euicc/EuiccController;

    .line 230
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-static {v0, v1}, Lcom/android/internal/telephony/euicc/EuiccCardController;->init(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/euicc/EuiccCardController;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sEuiccCardController:Lcom/android/internal/telephony/euicc/EuiccCardController;

    :cond_11f
    move v1, v9

    :goto_120
    if-ge v1, v13, :cond_12d

    .line 234
    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    invoke-static {v0, v1}, Lcom/android/internal/telephony/PhoneFactory;->createPhone(Landroid/content/Context;I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_120

    :cond_12d
    if-lez v13, :cond_135

    .line 240
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v9

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhone:Lcom/android/internal/telephony/Phone;

    .line 245
    :cond_135
    invoke-static {v0, v10}, Lcom/android/internal/telephony/SmsApplication;->getDefaultSmsApplication(Landroid/content/Context;Z)Landroid/content/ComponentName;

    move-result-object v1

    .line 246
    const-string v2, "NONE"

    if-eqz v1, :cond_141

    .line 248
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 250
    :cond_141
    const-string v1, "PhoneFactory"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "defaultSmsApplication: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    invoke-static/range {p0 .. p0}, Lcom/android/internal/telephony/SmsApplication;->initSmsPackageMonitor(Landroid/content/Context;)V

    .line 255
    sput-boolean v10, Lcom/android/internal/telephony/PhoneFactory;->sMadeDefaults:Z

    .line 259
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v1

    const-class v2, Lcom/android/internal/telephony/TelephonyComponentFactory;

    .line 260
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 259
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v1

    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    sget-object v3, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    .line 260
    invoke-virtual {v1, v2, v3}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeSuppServManager(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V

    .line 263
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    invoke-virtual {v11, v1, v2}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeSmartDataSwitchAssistant(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V

    .line 266
    invoke-virtual {v11, v0}, Lcom/android/internal/telephony/TelephonyComponentFactory;->initVoDataService(Landroid/content/Context;)V

    .line 269
    invoke-virtual {v11, v0}, Lcom/android/internal/telephony/TelephonyComponentFactory;->initGwsdService(Landroid/content/Context;)V

    .line 272
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.telephony.ims"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_197

    move v1, v9

    :goto_18b
    if-ge v1, v13, :cond_19e

    .line 278
    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->createImsPhone()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_18b

    .line 281
    :cond_197
    const-string v1, "PhoneFactory"

    const-string v2, "IMS is not supported on this device, skipping ImsResolver."

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    :cond_19e
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    invoke-virtual {v11, v1, v2}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeDataHelper(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V

    .line 287
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    invoke-static {v1, v7}, Lcom/android/internal/telephony/PhoneConfigurationManager;->init(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/PhoneConfigurationManager;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhoneConfigurationManager:Lcom/android/internal/telephony/PhoneConfigurationManager;

    .line 288
    invoke-interface/range {p1 .. p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->simultaneousCallingIndications()Z

    move-result v1

    if-eqz v1, :cond_1bb

    .line 289
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    .line 290
    invoke-static {v1, v7}, Lcom/android/internal/telephony/SimultaneousCallingTracker;->init(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/SimultaneousCallingTracker;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sSimultaneousCallingTracker:Lcom/android/internal/telephony/SimultaneousCallingTracker;

    .line 293
    :cond_1bb
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/internal/telephony/data/CellularNetworkValidator;->make(Landroid/content/Context;)Lcom/android/internal/telephony/data/CellularNetworkValidator;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sCellularNetworkValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;

    .line 295
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhoneConfigurationManager:Lcom/android/internal/telephony/PhoneConfigurationManager;

    .line 296
    invoke-virtual {v1}, Lcom/android/internal/telephony/PhoneConfigurationManager;->getNumberOfModemsWithSimultaneousDataConnections()I

    move-result v1

    .line 298
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v2

    const-class v3, Lcom/android/internal/telephony/data/PhoneSwitcher;

    .line 299
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 298
    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    .line 300
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {v2, v1, v3, v4, v7}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makePhoneSwitcher(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    .line 303
    invoke-static/range {p0 .. p1}, Lcom/android/internal/telephony/ProxyController;->getInstance(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/ProxyController;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sProxyController:Lcom/android/internal/telephony/ProxyController;

    .line 305
    invoke-static/range {p0 .. p0}, Lcom/android/internal/telephony/IntentBroadcaster;->getInstance(Landroid/content/Context;)Lcom/android/internal/telephony/IntentBroadcaster;

    move-result-object v1

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sIntentBroadcaster:Lcom/android/internal/telephony/IntentBroadcaster;

    .line 307
    new-instance v1, Lcom/android/internal/telephony/util/NotificationChannelController;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/util/NotificationChannelController;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sNotificationChannelController:Lcom/android/internal/telephony/util/NotificationChannelController;

    :goto_1f6
    if-ge v9, v13, :cond_20b

    .line 311
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sTelephonyNetworkFactories:[Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    .line 312
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    sget-object v2, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v9

    invoke-virtual {v11, v1, v2, v7}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeTelephonyNetworkFactories(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    move-result-object v1

    aput-object v1, v0, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1f6

    .line 315
    :cond_20b
    invoke-virtual {v11}, Lcom/android/internal/telephony/TelephonyComponentFactory;->initCarrierExpress()V
    :try_end_20e
    .catchall {:try_start_22 .. :try_end_20e} :catchall_ad

    goto :goto_221

    :catch_20f
    const/4 v2, 0x3

    if-gt v1, v2, :cond_219

    const-wide/16 v2, 0x7d0

    .line 158
    :try_start_214
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_217
    .catch Ljava/lang/InterruptedException; {:try_start_214 .. :try_end_217} :catch_19
    .catchall {:try_start_214 .. :try_end_217} :catchall_ad

    goto/16 :goto_19

    .line 155
    :cond_219
    :try_start_219
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "PhoneFactory probably already running"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 317
    :cond_221
    :goto_221
    monitor-exit v8

    return-void

    :goto_223
    monitor-exit v8
    :try_end_224
    .catchall {:try_start_219 .. :try_end_224} :catchall_ad

    throw v0
.end method

.method public static blacklist makeDefaultPhones(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 119
    sput-object p1, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 120
    invoke-static {p0, p1}, Lcom/android/internal/telephony/PhoneFactory;->makeDefaultPhone(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-void
.end method

.method public static blacklist makeImsPhone(Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/Phone;
    .registers 4

    .line 508
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-static {v0, p0, p1, v1}, Lcom/android/internal/telephony/imsphone/ImsPhoneFactory;->makePhone(Landroid/content/Context;Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/imsphone/ImsPhone;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist onMultiSimConfigChanged(Landroid/content/Context;I)V
    .registers 13

    .line 328
    sget-object v0, Lcom/android/internal/telephony/PhoneFactory;->sLockProxyPhones:Ljava/lang/Object;

    monitor-enter v0

    .line 329
    :try_start_3
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    array-length v2, v1

    if-ne v2, p1, :cond_d

    .line 330
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    goto/16 :goto_98

    :cond_d
    if-le v2, p1, :cond_11

    .line 335
    monitor-exit v0

    return-void

    .line 337
    :cond_11
    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/Phone;

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    .line 338
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/CommandsInterface;

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    .line 339
    sget-object v1, Lcom/android/internal/telephony/PhoneFactory;->sTelephonyNetworkFactories:[Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    sput-object v1, Lcom/android/internal/telephony/PhoneFactory;->sTelephonyNetworkFactories:[Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    .line 341
    invoke-static {p0}, Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;->getDefault(Landroid/content/Context;)I

    move-result v1

    .line 345
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v3

    const-class v4, Lcom/android/internal/telephony/TelephonyComponentFactory;

    .line 346
    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v9

    :goto_3f
    if-ge v2, p1, :cond_88

    .line 348
    sget-object v10, Lcom/android/internal/telephony/PhoneFactory;->sCommandsInterfaces:[Lcom/android/internal/telephony/CommandsInterface;

    sget v3, Lcom/android/internal/telephony/RILConstants;->PREFERRED_NETWORK_MODE:I

    .line 349
    invoke-static {v3}, Landroid/telephony/RadioAccessFamily;->getRafFromNetworkType(I)I

    move-result v5

    .line 351
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget-object v8, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    move-object v3, v9

    move-object v4, p0

    move v6, v1

    .line 348
    invoke-virtual/range {v3 .. v8}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeRil(Landroid/content/Context;IILjava/lang/Integer;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/RIL;

    move-result-object v3

    aput-object v3, v10, v2

    .line 352
    sget-object v3, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    invoke-static {p0, v2}, Lcom/android/internal/telephony/PhoneFactory;->createPhone(Landroid/content/Context;I)Lcom/android/internal/telephony/Phone;

    move-result-object v4

    aput-object v4, v3, v2

    .line 353
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const-string v4, "android.hardware.telephony.ims"

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_73

    .line 355
    sget-object v3, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->createImsPhone()V

    .line 358
    :cond_73
    sget-object v3, Lcom/android/internal/telephony/PhoneFactory;->sTelephonyNetworkFactories:[Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    .line 359
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    sget-object v5, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v5, v5, v2

    sget-object v6, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-virtual {v9, v4, v5, v6}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeTelephonyNetworkFactories(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3f

    .line 363
    :cond_88
    sget-object p0, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    sget-object p1, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    invoke-virtual {v9, p0, p1}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeSmartDataSwitchAssistant(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V

    .line 365
    sget-object p0, Lcom/android/internal/telephony/PhoneFactory;->sContext:Landroid/content/Context;

    sget-object p1, Lcom/android/internal/telephony/PhoneFactory;->sPhones:[Lcom/android/internal/telephony/Phone;

    invoke-virtual {v9, p0, p1}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeDataHelper(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V

    .line 366
    monitor-exit v0

    return-void

    :goto_98
    monitor-exit v0
    :try_end_99
    .catchall {:try_start_3 .. :try_end_99} :catchall_a

    throw p0
.end method

.method private static blacklist reflectAndPrintFlagConfigs(Lcom/android/internal/telephony/IndentingPrintWriter;)V
    .registers 8

    .line 582
    :try_start_0
    const-class v0, Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 583
    array-length v1, v0

    if-nez v1, :cond_f

    .line 584
    const-string v0, "NONE"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 587
    :cond_f
    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_3f

    aget-object v3, v0, v2

    .line 588
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "-> "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/android/internal/telephony/PhoneFactory;->sFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_37} :catch_3a

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 591
    :catch_3a
    const-string v0, "[ERROR]"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_3f
    return-void
.end method
