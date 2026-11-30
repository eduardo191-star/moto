.class public Lcom/android/internal/telephony/TelephonyComponentFactory;
.super Ljava/lang/Object;
.source "TelephonyComponentFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;
    }
.end annotation


# static fields
.field public static final blacklist LOG_TAG:Ljava/lang/String; = "TelephonyComponentFactory"

.field private static final blacklist TAG:Ljava/lang/String; = "TelephonyComponentFactory"

.field private static blacklist sInstance:Lcom/android/internal/telephony/TelephonyComponentFactory;


# instance fields
.field private blacklist mInjectedComponents:Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;

.field private final blacklist mTelephonyFacade:Lcom/android/internal/telephony/TelephonyFacade;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/internal/telephony/TelephonyComponentFactory;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    new-instance v0, Lcom/android/internal/telephony/TelephonyFacade;

    invoke-direct {v0}, Lcom/android/internal/telephony/TelephonyFacade;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->mTelephonyFacade:Lcom/android/internal/telephony/TelephonyFacade;

    return-void
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;
    .registers 1

    .line 283
    sget-object v0, Lcom/android/internal/telephony/TelephonyComponentFactory;->sInstance:Lcom/android/internal/telephony/TelephonyComponentFactory;

    if-nez v0, :cond_b

    .line 284
    new-instance v0, Lcom/android/internal/telephony/TelephonyComponentFactory;

    invoke-direct {v0}, Lcom/android/internal/telephony/TelephonyComponentFactory;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/TelephonyComponentFactory;->sInstance:Lcom/android/internal/telephony/TelephonyComponentFactory;

    .line 286
    :cond_b
    sget-object v0, Lcom/android/internal/telephony/TelephonyComponentFactory;->sInstance:Lcom/android/internal/telephony/TelephonyComponentFactory;

    return-object v0
.end method


# virtual methods
.method public blacklist getCdmaSubscriptionSourceManagerInstance(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Landroid/os/Handler;ILjava/lang/Object;)Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;
    .registers 6

    .line 614
    invoke-static {p1, p2, p3, p4, p5}, Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;->getInstance(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Landroid/os/Handler;ILjava/lang/Object;)Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;

    move-result-object p0

    return-object p0
.end method

.method public blacklist initCarrierExpress()V
    .registers 1

    .line 0
    return-void
.end method

.method public blacklist initGwsdService(Landroid/content/Context;)V
    .registers 2

    .line 0
    return-void
.end method

.method public blacklist initMultiSimSettingController(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/MultiSimSettingController;
    .registers 3
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 656
    invoke-static {p1, p2}, Lcom/android/internal/telephony/MultiSimSettingController;->init(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/MultiSimSettingController;

    move-result-object p0

    return-object p0
.end method

.method public blacklist initRadioManager(Landroid/content/Context;I[Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 4

    .line 0
    return-void
.end method

.method public blacklist initVoDataService(Landroid/content/Context;)V
    .registers 2

    .line 0
    return-void
.end method

.method public blacklist inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;
    .registers 3

    .line 324
    iget-object v0, p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->mInjectedComponents:Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;

    if-eqz v0, :cond_11

    invoke-static {v0, p1}, Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;->-$$Nest$misComponentInjected(Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 325
    iget-object p0, p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->mInjectedComponents:Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;

    invoke-static {p0}, Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;->-$$Nest$fgetmInjectedInstance(Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object p0

    return-object p0

    .line 327
    :cond_11
    sget-object p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->sInstance:Lcom/android/internal/telephony/TelephonyComponentFactory;

    return-object p0
.end method

.method public blacklist injectTheComponentFactory(Landroid/content/res/XmlResourceParser;)V
    .registers 5

    .line 302
    iget-object v0, p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->mInjectedComponents:Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;

    if-eqz v0, :cond_c

    .line 303
    sget-object p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->TAG:Ljava/lang/String;

    const-string p1, "Already injected."

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    if-eqz p1, :cond_4e

    .line 308
    new-instance v0, Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;-><init>(Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents-IA;)V

    iput-object v0, p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->mInjectedComponents:Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;

    .line 309
    invoke-static {v0, p1}, Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;->-$$Nest$mparseXml(Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;Lorg/xmlpull/v1/XmlPullParser;)V

    .line 310
    iget-object p1, p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->mInjectedComponents:Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;

    invoke-static {p1}, Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;->-$$Nest$mmakeInjectedInstance(Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;)V

    .line 311
    iget-object p1, p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->mInjectedComponents:Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;

    invoke-static {p1}, Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;->-$$Nest$mgetValidatedPaths(Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 312
    sget-object v0, Lcom/android/internal/telephony/TelephonyComponentFactory;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Total components injected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_43

    .line 313
    iget-object p0, p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->mInjectedComponents:Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;

    invoke-static {p0}, Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;->-$$Nest$fgetmComponentNames(Lcom/android/internal/telephony/TelephonyComponentFactory$InjectedComponents;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    goto :goto_44

    :cond_43
    const/4 p0, 0x0

    :goto_44
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 312
    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4e
    return-void
.end method

.method public blacklist makeAccessNetworksManager(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)Lcom/android/internal/telephony/data/AccessNetworksManager;
    .registers 4

    .line 595
    new-instance p0, Lcom/android/internal/telephony/data/AccessNetworksManager;

    new-instance v0, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/data/AccessNetworksManager;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeAccessNetworksManager(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/AccessNetworksManager;
    .registers 4
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 608
    new-instance p0, Lcom/android/internal/telephony/data/AccessNetworksManager;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/AccessNetworksManager;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeAppSmsManager(Landroid/content/Context;)Lcom/android/internal/telephony/AppSmsManager;
    .registers 2

    .line 575
    new-instance p0, Lcom/android/internal/telephony/AppSmsManager;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/AppSmsManager;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public blacklist makeAutoDataSwitchController(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/data/PhoneSwitcher;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;)Lcom/android/internal/telephony/data/AutoDataSwitchController;
    .registers 12
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/PhoneSwitcher;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 816
    new-instance p0, Lcom/android/internal/telephony/data/AutoDataSwitchController;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/data/AutoDataSwitchController;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/data/PhoneSwitcher;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;)V

    return-object p0
.end method

.method public blacklist makeCallManager()Lcom/android/internal/telephony/CallManager;
    .registers 1

    .line 344
    new-instance p0, Lcom/android/internal/telephony/CallManager;

    invoke-direct {p0}, Lcom/android/internal/telephony/CallManager;-><init>()V

    return-object p0
.end method

.method public blacklist makeCarrierActionAgent(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/CarrierActionAgent;
    .registers 2

    .line 386
    new-instance p0, Lcom/android/internal/telephony/CarrierActionAgent;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierActionAgent;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object p0
.end method

.method public blacklist makeCarrierResolver(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/CarrierResolver;
    .registers 2

    .line 390
    new-instance p0, Lcom/android/internal/telephony/CarrierResolver;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierResolver;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object p0
.end method

.method public blacklist makeCarrierSignalAgent(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/CarrierSignalAgent;
    .registers 2

    .line 382
    new-instance p0, Lcom/android/internal/telephony/CarrierSignalAgent;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/CarrierSignalAgent;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object p0
.end method

.method public blacklist makeCatService(Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;Lcom/android/internal/telephony/uicc/IccRecords;Landroid/content/Context;Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/UiccProfile;ILandroid/os/Looper;)Lcom/android/internal/telephony/cat/CatService;
    .registers 19

    .line 874
    new-instance v9, Lcom/android/internal/telephony/cat/CatService;

    move-object v0, v9

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/android/internal/telephony/cat/CatService;-><init>(Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;Lcom/android/internal/telephony/uicc/IccRecords;Landroid/content/Context;Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/UiccProfile;ILandroid/os/Looper;)V

    return-object v9
.end method

.method public blacklist makeCdmaInboundSmsHandler(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;Landroid/os/Looper;)Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;
    .registers 12

    .line 520
    new-instance p0, Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;Landroid/os/Looper;)V

    return-object p0
.end method

.method public blacklist makeCdmaSMSDispatcher(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;
    .registers 3

    .line 473
    new-instance p0, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)V

    return-object p0
.end method

.method public blacklist makeCdmaSubscriptionSourceManager(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Landroid/os/Handler;ILjava/lang/Object;)Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;
    .registers 6

    .line 713
    new-instance p0, Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object p0
.end method

.method public blacklist makeCellularNetworkSecuritySafetySource(Landroid/content/Context;)Lcom/android/internal/telephony/security/CellularNetworkSecuritySafetySource;
    .registers 2

    .line 769
    invoke-static {p1}, Lcom/android/internal/telephony/security/CellularNetworkSecuritySafetySource;->getInstance(Landroid/content/Context;)Lcom/android/internal/telephony/security/CellularNetworkSecuritySafetySource;

    move-result-object p0

    return-object p0
.end method

.method public blacklist makeCommandParamsFactory(Lcom/android/internal/telephony/cat/RilMessageDecoder;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;)Lcom/android/internal/telephony/cat/CommandParamsFactory;
    .registers 4

    .line 890
    new-instance p0, Lcom/android/internal/telephony/cat/CommandParamsFactory;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/cat/CommandParamsFactory;-><init>(Lcom/android/internal/telephony/cat/RilMessageDecoder;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;)V

    return-object p0
.end method

.method public blacklist makeDataConfigManager(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/DataConfigManager;
    .registers 4
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 803
    new-instance p0, Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataConfigManager;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeDataHelper(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 3

    .line 0
    return-void
.end method

.method public blacklist makeDataNetwork(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Landroid/util/SparseArray;Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;ILcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;)Lcom/android/internal/telephony/data/DataNetwork;
    .registers 21
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/util/SparseArray;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Landroid/telephony/data/DataProfile;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p8    # Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p9    # Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Lcom/android/internal/telephony/flags/FeatureFlags;",
            "Landroid/os/Looper;",
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/telephony/data/DataServiceManager;",
            ">;",
            "Landroid/telephony/data/DataProfile;",
            "Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;",
            "I",
            "Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;",
            "Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;",
            ")",
            "Lcom/android/internal/telephony/data/DataNetwork;"
        }
    .end annotation

    .line 797
    new-instance v10, Lcom/android/internal/telephony/data/DataNetwork;

    move-object v0, v10

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lcom/android/internal/telephony/data/DataNetwork;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Landroid/util/SparseArray;Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;ILcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;)V

    return-object v10
.end method

.method public blacklist makeDataNetworkController(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/DataNetworkController;
    .registers 4
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 707
    new-instance p0, Lcom/android/internal/telephony/data/DataNetworkController;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/DataNetworkController;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeDataProfileManager(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)Lcom/android/internal/telephony/data/DataProfileManager;
    .registers 14
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataServiceManager;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 744
    new-instance p0, Lcom/android/internal/telephony/data/DataProfileManager;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/telephony/data/DataProfileManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V

    return-object p0
.end method

.method public blacklist makeDataSettingsManager(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)Lcom/android/internal/telephony/data/DataSettingsManager;
    .registers 12
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/data/DataNetworkController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 762
    new-instance p0, Lcom/android/internal/telephony/data/DataSettingsManager;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/data/DataSettingsManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    return-object p0
.end method

.method public blacklist makeDefaultPhoneNotifier(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/DefaultPhoneNotifier;
    .registers 3
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 833
    new-instance p0, Lcom/android/internal/telephony/DefaultPhoneNotifier;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/DefaultPhoneNotifier;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeDeviceStateMonitor(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/DeviceStateMonitor;
    .registers 3
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 583
    new-instance p0, Lcom/android/internal/telephony/DeviceStateMonitor;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/DeviceStateMonitor;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeDisplayInfoController(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/DisplayInfoController;
    .registers 3

    .line 645
    new-instance p0, Lcom/android/internal/telephony/DisplayInfoController;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/DisplayInfoController;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeEmergencyNumberTracker(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/emergency/EmergencyNumberTracker;
    .registers 4
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 365
    new-instance p0, Lcom/android/internal/telephony/emergency/EmergencyNumberTracker;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/emergency/EmergencyNumberTracker;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeEriManager(Lcom/android/internal/telephony/Phone;I)Lcom/android/internal/telephony/cdma/EriManager;
    .registers 3

    .line 415
    new-instance p0, Lcom/android/internal/telephony/cdma/EriManager;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/cdma/EriManager;-><init>(Lcom/android/internal/telephony/Phone;I)V

    return-object p0
.end method

.method public blacklist makeGsmCdmaCallTracker(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .registers 3
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 337
    new-instance p0, Lcom/android/internal/telephony/GsmCdmaCallTracker;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/GsmCdmaCallTracker;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeGsmInboundSmsHandler(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;
    .registers 5

    .line 503
    invoke-static {p1, p2, p3, p4}, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;->makeInboundSmsHandler(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    move-result-object p0

    return-object p0
.end method

.method public blacklist makeGsmSMSDispatcher(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;)Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;
    .registers 4

    .line 482
    new-instance p0, Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;)V

    return-object p0
.end method

.method public blacklist makeIccPhoneBookInterfaceManager(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;
    .registers 2

    .line 394
    new-instance p0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object p0
.end method

.method public blacklist makeIccSmsInterfaceManager(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/IccSmsInterfaceManager;
    .registers 3
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 402
    new-instance p0, Lcom/android/internal/telephony/IccSmsInterfaceManager;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/IccSmsInterfaceManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeIdentifierDisclosureNotifier(Lcom/android/internal/telephony/security/CellularNetworkSecuritySafetySource;)Lcom/android/internal/telephony/security/CellularIdentifierDisclosureNotifier;
    .registers 2

    .line 775
    invoke-static {p1}, Lcom/android/internal/telephony/security/CellularIdentifierDisclosureNotifier;->getInstance(Lcom/android/internal/telephony/security/CellularNetworkSecuritySafetySource;)Lcom/android/internal/telephony/security/CellularIdentifierDisclosureNotifier;

    move-result-object p0

    return-object p0
.end method

.method public blacklist makeImsExternalCallTracker(Lcom/android/internal/telephony/imsphone/ImsPhone;)Lcom/android/internal/telephony/imsphone/ImsExternalCallTracker;
    .registers 3

    .line 560
    new-instance p0, Lcom/android/internal/telephony/imsphone/ImsExternalCallTracker;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/imsphone/ImsExternalCallTracker;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhone;Ljava/util/concurrent/Executor;)V

    return-object p0
.end method

.method public blacklist makeImsNrSaModeHandler(Lcom/android/internal/telephony/imsphone/ImsPhone;)Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;
    .registers 3

    .line 568
    new-instance p0, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/imsphone/ImsNrSaModeHandler;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhone;Landroid/os/Looper;)V

    return-object p0
.end method

.method public blacklist makeImsPhone(Landroid/content/Context;Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/imsphone/ImsPhone;
    .registers 5

    .line 849
    new-instance p0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/imsphone/ImsPhone;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeImsPhoneCallTracker(Lcom/android/internal/telephony/imsphone/ImsPhone;)Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;
    .registers 3

    .line 543
    new-instance v0, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeImsPhoneCallTracker(Lcom/android/internal/telephony/imsphone/ImsPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    move-result-object p0

    return-object p0
.end method

.method public blacklist makeImsPhoneCallTracker(Lcom/android/internal/telephony/imsphone/ImsPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;
    .registers 4
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 555
    new-instance p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    new-instance v0, Lcom/android/internal/telephony/TelephonyComponentFactory$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/internal/telephony/TelephonyComponentFactory$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {p0, p1, v0, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhone;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$ConnectorFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeImsSmsDispatcher(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)Lcom/android/internal/telephony/ImsSmsDispatcher;
    .registers 4

    .line 465
    new-instance p0, Lcom/android/internal/telephony/ImsSmsDispatcher;

    new-instance v0, Lcom/android/internal/telephony/TelephonyComponentFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/telephony/TelephonyComponentFactory$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/ImsSmsDispatcher;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/ImsSmsDispatcher$FeatureConnectorFactory;)V

    return-object p0
.end method

.method public blacklist makeInboundSmsTracker(Landroid/content/Context;Landroid/database/Cursor;Z)Lcom/android/internal/telephony/InboundSmsTracker;
    .registers 4

    .line 450
    new-instance p0, Lcom/android/internal/telephony/InboundSmsTracker;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/InboundSmsTracker;-><init>(Landroid/content/Context;Landroid/database/Cursor;Z)V

    return-object p0
.end method

.method public blacklist makeInboundSmsTracker(Landroid/content/Context;[BJIZLjava/lang/String;Ljava/lang/String;IIIZLjava/lang/String;ZII)Lcom/android/internal/telephony/InboundSmsTracker;
    .registers 35

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move-object/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    .line 440
    new-instance v17, Lcom/android/internal/telephony/InboundSmsTracker;

    move-object/from16 v0, v17

    invoke-direct/range {v0 .. v16}, Lcom/android/internal/telephony/InboundSmsTracker;-><init>(Landroid/content/Context;[BJIZLjava/lang/String;Ljava/lang/String;IIIZLjava/lang/String;ZII)V

    return-object v17
.end method

.method public blacklist makeInboundSmsTracker(Landroid/content/Context;[BJIZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZII)Lcom/android/internal/telephony/InboundSmsTracker;
    .registers 29

    .line 429
    new-instance v14, Lcom/android/internal/telephony/InboundSmsTracker;

    move-object v0, v14

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    invoke-direct/range {v0 .. v13}, Lcom/android/internal/telephony/InboundSmsTracker;-><init>(Landroid/content/Context;[BJIZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZII)V

    return-object v14
.end method

.method public blacklist makeLinkBandwidthEstimator(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)Lcom/android/internal/telephony/data/LinkBandwidthEstimator;
    .registers 4

    .line 693
    new-instance v0, Lcom/android/internal/telephony/data/LinkBandwidthEstimator;

    iget-object p0, p0, Lcom/android/internal/telephony/TelephonyComponentFactory;->mTelephonyFacade:Lcom/android/internal/telephony/TelephonyFacade;

    invoke-direct {v0, p1, p2, p0}, Lcom/android/internal/telephony/data/LinkBandwidthEstimator;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/TelephonyFacade;)V

    return-object v0
.end method

.method public blacklist makeLocaleTracker(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/NitzStateMachine;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/LocaleTracker;
    .registers 5
    .param p4    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 625
    new-instance p0, Lcom/android/internal/telephony/LocaleTracker;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/LocaleTracker;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/NitzStateMachine;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeNitzStateMachine(Lcom/android/internal/telephony/GsmCdmaPhone;)Lcom/android/internal/telephony/NitzStateMachine;
    .registers 2

    .line 374
    invoke-static {p1}, Lcom/android/internal/telephony/nitz/NitzStateMachineImpl;->createInstance(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/nitz/NitzStateMachineImpl;

    move-result-object p0

    return-object p0
.end method

.method public blacklist makeNullCipherNotifier(Lcom/android/internal/telephony/security/CellularNetworkSecuritySafetySource;)Lcom/android/internal/telephony/security/NullCipherNotifier;
    .registers 2

    .line 897
    invoke-static {p1}, Lcom/android/internal/telephony/security/NullCipherNotifier;->getInstance(Lcom/android/internal/telephony/security/CellularNetworkSecuritySafetySource;)Lcom/android/internal/telephony/security/NullCipherNotifier;

    move-result-object p0

    return-object p0
.end method

.method public blacklist makePhone(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;IILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/Phone;
    .registers 16
    .param p7    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 632
    new-instance p0, Lcom/android/internal/telephony/GsmCdmaPhone;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/android/internal/telephony/GsmCdmaPhone;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;IILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makePhoneSwitcher(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/PhoneSwitcher;
    .registers 5
    .param p4    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 638
    invoke-static {p1, p2, p3, p4}, Lcom/android/internal/telephony/data/PhoneSwitcher;->make(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object p0

    return-object p0
.end method

.method public blacklist makeProxyController(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/ProxyController;
    .registers 3

    .line 686
    new-instance p0, Lcom/android/internal/telephony/ProxyController;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/ProxyController;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeRil(Landroid/content/Context;IILjava/lang/Integer;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/RIL;
    .registers 12
    .param p5    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 664
    new-instance p0, Lcom/android/internal/telephony/RIL;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/telephony/RIL;-><init>(Landroid/content/Context;IILjava/lang/Integer;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeRilMessageDecoder(Landroid/os/Handler;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;I)Lcom/android/internal/telephony/cat/RilMessageDecoder;
    .registers 5

    .line 882
    new-instance p0, Lcom/android/internal/telephony/cat/RilMessageDecoder;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/cat/RilMessageDecoder;-><init>(Landroid/os/Handler;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;)V

    return-object p0
.end method

.method public blacklist makeServiceStateTracker(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/ServiceStateTracker;
    .registers 4
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 357
    new-instance p0, Lcom/android/internal/telephony/ServiceStateTracker;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/ServiceStateTracker;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeSignalStrengthController(Lcom/android/internal/telephony/GsmCdmaPhone;)Lcom/android/internal/telephony/SignalStrengthController;
    .registers 2

    .line 672
    new-instance p0, Lcom/android/internal/telephony/SignalStrengthController;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object p0
.end method

.method public blacklist makeSimActivationTracker(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/SimActivationTracker;
    .registers 2

    .line 378
    new-instance p0, Lcom/android/internal/telephony/SimActivationTracker;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SimActivationTracker;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object p0
.end method

.method public blacklist makeSmartDataSwitchAssistant(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 3

    .line 0
    return-void
.end method

.method public blacklist makeSmsBroadcastUndelivered(Landroid/content/Context;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;)V
    .registers 4

    .line 491
    invoke-static {p1, p2, p3}, Lcom/android/internal/telephony/SmsBroadcastUndelivered;->initialize(Landroid/content/Context;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;)V

    return-void
.end method

.method public blacklist makeSmsDispatchersController(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/SmsUsageMonitor;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/SmsDispatchersController;
    .registers 5
    .param p4    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 531
    new-instance p0, Lcom/android/internal/telephony/SmsDispatchersController;

    iget-object p2, p1, Lcom/android/internal/telephony/Phone;->mSmsStorageMonitor:Lcom/android/internal/telephony/SmsStorageMonitor;

    iget-object p3, p1, Lcom/android/internal/telephony/Phone;->mSmsUsageMonitor:Lcom/android/internal/telephony/SmsUsageMonitor;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/SmsDispatchersController;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/SmsUsageMonitor;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeSmsHeader()Lcom/android/internal/telephony/SmsHeader;
    .registers 1

    .line 457
    new-instance p0, Lcom/android/internal/telephony/SmsHeader;

    invoke-direct {p0}, Lcom/android/internal/telephony/SmsHeader;-><init>()V

    return-object p0
.end method

.method public blacklist makeSmsStorageMonitor(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/SmsStorageMonitor;
    .registers 2

    .line 348
    new-instance p0, Lcom/android/internal/telephony/SmsStorageMonitor;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsStorageMonitor;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object p0
.end method

.method public blacklist makeSmsUsageMonitor(Landroid/content/Context;)Lcom/android/internal/telephony/SmsUsageMonitor;
    .registers 2

    .line 352
    new-instance p0, Lcom/android/internal/telephony/SmsUsageMonitor;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SmsUsageMonitor;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public blacklist makeSubscriptionManagerService(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .registers 4

    .line 784
    new-instance p0, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeSuppServManager(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 3

    .line 0
    return-void
.end method

.method public blacklist makeTelephonyNetworkFactories(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/TelephonyNetworkFactory;
    .registers 4
    .param p1    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 808
    new-instance p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;-><init>(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeUiccController(Landroid/content/Context;)Lcom/android/internal/telephony/uicc/UiccController;
    .registers 2

    .line 717
    new-instance p0, Lcom/android/internal/telephony/uicc/UiccController;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/UiccController;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public blacklist makeUiccProfile(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/IccCardStatus;ILcom/android/internal/telephony/uicc/UiccCard;Ljava/lang/Object;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/uicc/UiccProfile;
    .registers 16
    .param p7    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 411
    new-instance p0, Lcom/android/internal/telephony/uicc/UiccProfile;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/android/internal/telephony/uicc/UiccProfile;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/IccCardStatus;ILcom/android/internal/telephony/uicc/UiccCard;Ljava/lang/Object;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object p0
.end method

.method public blacklist makeUiccSlot(Landroid/content/Context;Z)Lcom/android/internal/telephony/uicc/UiccSlot;
    .registers 3

    .line 724
    new-instance p0, Lcom/android/internal/telephony/uicc/UiccSlot;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/uicc/UiccSlot;-><init>(Landroid/content/Context;Z)V

    return-object p0
.end method

.method public blacklist makeWapPushOverSms(Landroid/content/Context;)Lcom/android/internal/telephony/WapPushOverSms;
    .registers 2

    .line 495
    new-instance p0, Lcom/android/internal/telephony/WapPushOverSms;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/WapPushOverSms;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public blacklist makeWspTypeDecoder([B)Lcom/android/internal/telephony/WspTypeDecoder;
    .registers 2

    .line 419
    new-instance p0, Lcom/android/internal/telephony/WspTypeDecoder;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/WspTypeDecoder;-><init>([B)V

    return-object p0
.end method
