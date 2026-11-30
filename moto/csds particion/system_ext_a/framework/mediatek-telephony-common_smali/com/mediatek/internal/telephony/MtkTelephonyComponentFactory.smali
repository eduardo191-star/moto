.class public Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;
.super Lcom/android/internal/telephony/TelephonyComponentFactory;
.source "MtkTelephonyComponentFactory.java"


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkTelephonyComponentFactory"

.field private static blacklist sInstance:Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 181
    invoke-direct {p0}, Lcom/android/internal/telephony/TelephonyComponentFactory;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;
    .registers 1

    .line 186
    sget-object v0, Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;->sInstance:Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;

    if-nez v0, :cond_b

    .line 187
    new-instance v0, Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;->sInstance:Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;

    .line 189
    :cond_b
    sget-object v0, Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;->sInstance:Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;

    return-object v0
.end method


# virtual methods
.method public blacklist initCarrierExpress()V
    .registers 3

    .line 544
    const-string v0, "MtkTelephonyComponentFactory"

    const-string v1, "Creating CarrierExpress"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    invoke-static {}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->init()V

    .line 546
    return-void
.end method

.method public blacklist initGwsdService(Landroid/content/Context;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;

    .line 551
    const-string v0, "ro.vendor.mtk_gwsd_capability"

    const-string v1, "ro.vendor.mtk_protocol1_rat_config"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "no"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "MtkTelephonyComponentFactory"

    if-eqz v1, :cond_1a

    .line 552
    const-string v0, "initGwsdService wifi only project rat = no, return directly!"

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    return-void

    .line 557
    :cond_1a
    const-string v1, "ro.vendor.mtk_telephony_add_on_policy"

    const-string v3, "0"

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9a

    .line 558
    const-string v1, "ro.vendor.mtk_gwsd_support"

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "1"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9a

    .line 559
    const-string v1, "com.mediatek.gwsd.service.GwsdService"

    .line 560
    .local v1, "className":Ljava/lang/String;
    const-string v5, ""

    .line 561
    .local v5, "classPackage":Ljava/lang/String;
    const/4 v6, 0x0

    .line 564
    .local v6, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_3b
    invoke-static {v0, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "2"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4a

    .line 565
    const-string v7, "/system_ext/framework/mediatek-gwsdv2.jar"

    move-object v5, v7

    .line 568
    :cond_4a
    invoke-static {v0, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_57

    .line 569
    const-string v0, "/system_ext/framework/mediatek-gwsd.jar"

    move-object v5, v0

    .line 571
    :cond_57
    new-instance v0, Ldalvik/system/PathClassLoader;

    .line 572
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-direct {v0, v5, v3}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 573
    .local v0, "classLoader":Ldalvik/system/PathClassLoader;
    const/4 v3, 0x0

    invoke-static {v1, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    move-object v6, v4

    .line 574
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "class = "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 575
    const-string v4, "getInstance"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v3

    invoke-virtual {v6, v4, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 576
    .local v3, "method":Ljava/lang/reflect/Method;
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_90} :catch_92

    .line 579
    nop

    .end local v0    # "classLoader":Ldalvik/system/PathClassLoader;
    .end local v3    # "method":Ljava/lang/reflect/Method;
    goto :goto_9a

    .line 577
    :catch_92
    move-exception v0

    .line 578
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "className":Ljava/lang/String;
    .end local v5    # "classPackage":Ljava/lang/String;
    .end local v6    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_9a
    :goto_9a
    return-void
.end method

.method public blacklist initMultiSimSettingController(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/MultiSimSettingController;
    .registers 4
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 216
    invoke-static {p1, p2}, Lcom/mediatek/internal/telephony/MtkMultiSimSettingController;->init(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/MultiSimSettingController;

    move-result-object v0

    return-object v0
.end method

.method public blacklist initRadioManager(Landroid/content/Context;I[Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "numPhones"    # I
    .param p3, "sCommandsInterfaces"    # [Lcom/android/internal/telephony/CommandsInterface;

    .line 267
    invoke-static {p1, p2, p3}, Lcom/mediatek/internal/telephony/RadioManager;->init(Landroid/content/Context;I[Lcom/android/internal/telephony/CommandsInterface;)Lcom/mediatek/internal/telephony/RadioManager;

    .line 268
    return-void
.end method

.method public blacklist initVoDataService(Landroid/content/Context;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;

    .line 588
    const-string v0, "MtkTelephonyComponentFactory"

    const-string v1, "com.mediatek.vodata.service.VoDataService"

    .line 589
    .local v1, "className":Ljava/lang/String;
    const-string v2, "/system_ext/framework/mediatek-vodata.jar"

    .line 590
    .local v2, "classPackage":Ljava/lang/String;
    const/4 v3, 0x0

    .line 592
    .local v3, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_7
    new-instance v4, Ldalvik/system/PathClassLoader;

    .line 593
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-direct {v4, v2, v5}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 594
    .local v4, "classLoader":Ldalvik/system/PathClassLoader;
    const/4 v5, 0x0

    invoke-static {v1, v5, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v6

    move-object v3, v6

    .line 595
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "class = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    const-string v6, "getInstance"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v5

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 597
    .local v5, "method":Ljava/lang/reflect/Method;
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_40} :catch_42

    .line 600
    nop

    .end local v4    # "classLoader":Ldalvik/system/PathClassLoader;
    .end local v5    # "method":Ljava/lang/reflect/Method;
    goto :goto_48

    .line 598
    :catch_42
    move-exception v4

    .line 599
    .local v4, "e":Ljava/lang/Exception;
    const-string v5, "not found VoData library"

    invoke-static {v0, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_48
    return-void
.end method

.method public blacklist makeAutoDataSwitchController(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/data/PhoneSwitcher;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;)Lcom/android/internal/telephony/data/AutoDataSwitchController;
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "phoneSwitcher"    # Lcom/android/internal/telephony/data/PhoneSwitcher;
    .param p4, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;
    .param p5, "phoneSwitcherCallback"    # Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;

    .line 531
    new-instance v6, Lcom/mediatek/internal/telephony/data/MtkAutoDataSwitchController;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/mediatek/internal/telephony/data/MtkAutoDataSwitchController;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/data/PhoneSwitcher;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;)V

    return-object v6
.end method

.method public blacklist makeCallManager()Lcom/android/internal/telephony/CallManager;
    .registers 2

    .line 481
    new-instance v0, Lcom/mediatek/internal/telephony/MtkCallManager;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/MtkCallManager;-><init>()V

    return-object v0
.end method

.method public blacklist makeCatService(Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;Lcom/android/internal/telephony/uicc/IccRecords;Landroid/content/Context;Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/UiccProfile;ILandroid/os/Looper;)Lcom/android/internal/telephony/cat/CatService;
    .registers 23
    .param p1, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p2, "ca"    # Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .param p3, "ir"    # Lcom/android/internal/telephony/uicc/IccRecords;
    .param p4, "context"    # Landroid/content/Context;
    .param p5, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;
    .param p6, "uiccProfile"    # Lcom/android/internal/telephony/uicc/UiccProfile;
    .param p7, "slotId"    # I
    .param p8, "looper"    # Landroid/os/Looper;

    .line 276
    move-object/from16 v9, p6

    move/from16 v10, p7

    const/4 v0, 0x1

    .line 277
    .local v0, "phoneType":I
    const/4 v1, -0x1

    const-string v2, "MtkCatService"

    if-eq v10, v1, :cond_34

    .line 278
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1, v10}, Landroid/telephony/TelephonyManager;->getCurrentPhoneTypeForSlot(I)I

    move-result v0

    .line 279
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "makeCatService phoneType : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " slotId: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v11, v0

    goto :goto_35

    .line 277
    :cond_34
    move v11, v0

    .line 282
    .end local v0    # "phoneType":I
    .local v11, "phoneType":I
    :goto_35
    if-eqz v9, :cond_47

    .line 283
    const/4 v0, 0x2

    if-ne v11, v0, :cond_40

    .line 284
    invoke-virtual {v9, v0}, Lcom/android/internal/telephony/uicc/UiccProfile;->getApplication(I)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v0

    move-object v12, v0

    .end local p2    # "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .local v0, "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    goto :goto_49

    .line 286
    .end local v0    # "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .restart local p2    # "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    :cond_40
    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Lcom/android/internal/telephony/uicc/UiccProfile;->getApplicationIndex(I)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v0

    move-object v12, v0

    .end local p2    # "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .restart local v0    # "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    goto :goto_49

    .line 282
    .end local v0    # "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .restart local p2    # "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    :cond_47
    move-object/from16 v12, p2

    .line 289
    .end local p2    # "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .local v12, "ca":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    :goto_49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeCatService  ca = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    if-eqz p1, :cond_81

    if-eqz v12, :cond_81

    if-eqz p3, :cond_81

    if-eqz p4, :cond_81

    if-eqz p5, :cond_81

    if-nez v9, :cond_6c

    goto :goto_81

    .line 296
    :cond_6c
    new-instance v13, Lcom/mediatek/internal/telephony/cat/MtkCatService;

    move-object v0, v13

    move-object v1, p1

    move-object v2, v12

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/mediatek/internal/telephony/cat/MtkCatService;-><init>(Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;Lcom/android/internal/telephony/uicc/IccRecords;Landroid/content/Context;Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/UiccProfile;ILandroid/os/Looper;)V

    return-object v13

    .line 292
    :cond_81
    :goto_81
    const-string v0, "makeCatService exception, will not create MtkCatservice!!!!"

    invoke-static {v2, v0}, Lcom/mediatek/internal/telephony/cat/MtkCatLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist makeCdmaInboundSmsHandler(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;Landroid/os/Looper;)Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "storageMonitor"    # Lcom/android/internal/telephony/SmsStorageMonitor;
    .param p3, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p4, "smsDispatcher"    # Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;
    .param p5, "looper"    # Landroid/os/Looper;

    .line 443
    new-instance v6, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaInboundSmsHandler;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;Landroid/os/Looper;)V

    return-object v6
.end method

.method public blacklist makeCdmaSMSDispatcher(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)Lcom/android/internal/telephony/cdma/CdmaSMSDispatcher;
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "smsDispatchersController"    # Lcom/android/internal/telephony/SmsDispatchersController;

    .line 450
    new-instance v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSMSDispatcher;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)V

    return-object v0
.end method

.method public blacklist makeCdmaSubscriptionSourceManager(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Landroid/os/Handler;ILjava/lang/Object;)Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p3, "h"    # Landroid/os/Handler;
    .param p4, "what"    # I
    .param p5, "obj"    # Ljava/lang/Object;

    .line 235
    new-instance v0, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSubscriptionSourceManager;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/cdma/MtkCdmaSubscriptionSourceManager;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    return-object v0
.end method

.method public blacklist makeCommandParamsFactory(Lcom/android/internal/telephony/cat/RilMessageDecoder;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;)Lcom/android/internal/telephony/cat/CommandParamsFactory;
    .registers 5
    .param p1, "caller"    # Lcom/android/internal/telephony/cat/RilMessageDecoder;
    .param p2, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;
    .param p3, "context"    # Landroid/content/Context;

    .line 308
    new-instance v0, Lcom/mediatek/internal/telephony/cat/MtkCommandParamsFactory;

    invoke-direct {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/cat/MtkCommandParamsFactory;-><init>(Lcom/android/internal/telephony/cat/RilMessageDecoder;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;)V

    return-object v0
.end method

.method public blacklist makeDataConfigManager(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/DataConfigManager;
    .registers 5
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 512
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-direct {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeDataHelper(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 537
    invoke-static {p1, p2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->makeMtkDataHelper(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    .line 538
    return-void
.end method

.method public blacklist makeDataNetwork(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Landroid/util/SparseArray;Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;ILcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;)Lcom/android/internal/telephony/data/DataNetwork;
    .registers 21
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;
    .param p3, "looper"    # Landroid/os/Looper;
    .param p5, "dataProfile"    # Landroid/telephony/data/DataProfile;
    .param p6, "networkRequestList"    # Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .param p7, "transport"    # I
    .param p8, "dataAllowedReason"    # Lcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;
    .param p9, "callback"    # Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;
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

    .line 505
    .local p4, "dataServiceManagers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/data/DataServiceManager;>;"
    new-instance v10, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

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

    invoke-direct/range {v0 .. v9}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;Landroid/os/Looper;Landroid/util/SparseArray;Landroid/telephony/data/DataProfile;Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;ILcom/android/internal/telephony/data/DataEvaluation$DataAllowedReason;Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;)V

    return-object v10
.end method

.method public blacklist makeDataNetworkController(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/DataNetworkController;
    .registers 5
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 493
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    invoke-direct {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeDataProfileManager(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)Lcom/android/internal/telephony/data/DataProfileManager;
    .registers 15
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "dataNetworkController"    # Lcom/android/internal/telephony/data/DataNetworkController;
    .param p3, "dataServiceManager"    # Lcom/android/internal/telephony/data/DataServiceManager;
    .param p4, "looper"    # Landroid/os/Looper;
    .param p5, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;
    .param p6, "callback"    # Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;

    .line 521
    new-instance v7, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    move-object v0, v7

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V

    return-object v7
.end method

.method public blacklist makeDefaultPhoneNotifier(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/DefaultPhoneNotifier;
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 240
    const-string v0, "MtkTelephonyComponentFactory"

    const-string v1, "makeDefaultPhoneNotifier mtk"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    new-instance v0, Lcom/mediatek/internal/telephony/MtkPhoneNotifier;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkPhoneNotifier;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeDeviceStateMonitor(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/DeviceStateMonitor;
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 487
    new-instance v0, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkDeviceStateMonitor;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeDisplayInfoController(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/DisplayInfoController;
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 313
    new-instance v0, Lcom/mediatek/internal/telephony/MtkDisplayInfoController;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkDisplayInfoController;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeGsmCdmaCallTracker(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 222
    new-instance v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeGsmInboundSmsHandler(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "storageMonitor"    # Lcom/android/internal/telephony/SmsStorageMonitor;
    .param p3, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p4, "looper"    # Landroid/os/Looper;

    .line 417
    invoke-static {p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;->makeInboundSmsHandler(Landroid/content/Context;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)Lcom/mediatek/internal/telephony/gsm/MtkGsmInboundSmsHandler;

    move-result-object v0

    return-object v0
.end method

.method public blacklist makeGsmSMSDispatcher(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;)Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;
    .registers 5
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "smsDispatchersController"    # Lcom/android/internal/telephony/SmsDispatchersController;
    .param p3, "gsmInboundSmsHandler"    # Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    .line 367
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;

    invoke-direct {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;)V

    return-object v0
.end method

.method public blacklist makeIccPhoneBookInterfaceManager(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 456
    const-string v0, "MtkTelephonyComponentFactory"

    const-string v1, "makeIccPhoneBookInterfaceManager mtk"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object v0
.end method

.method public blacklist makeIccSmsInterfaceManager(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/IccSmsInterfaceManager;
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 351
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeImsPhone(Landroid/content/Context;Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/imsphone/ImsPhone;
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneNotifier"    # Lcom/android/internal/telephony/PhoneNotifier;
    .param p3, "defaultPhone"    # Lcom/android/internal/telephony/Phone;
    .param p4, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 473
    :try_start_0
    new-instance v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/PhoneNotifier;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    .line 474
    :catch_6
    move-exception v0

    .line 475
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "MtkTelephonyComponentFactory"

    const-string v2, "makeImsPhone"

    invoke-static {v1, v2, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 476
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist makeImsPhoneCallTracker(Lcom/android/internal/telephony/imsphone/ImsPhone;)Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;
    .registers 3
    .param p1, "imsPhone"    # Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 462
    new-instance v0, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/FeatureFlagsImpl;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;->makeImsPhoneCallTracker(Lcom/android/internal/telephony/imsphone/ImsPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    move-result-object v0

    return-object v0
.end method

.method public blacklist makeImsPhoneCallTracker(Lcom/android/internal/telephony/imsphone/ImsPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;
    .registers 4
    .param p1, "imsPhone"    # Lcom/android/internal/telephony/imsphone/ImsPhone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 467
    new-instance v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeImsSmsDispatcher(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)Lcom/android/internal/telephony/ImsSmsDispatcher;
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "smsDispatchersController"    # Lcom/android/internal/telephony/SmsDispatchersController;

    .line 359
    new-instance v0, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkImsSmsDispatcher;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;)V

    return-object v0
.end method

.method public blacklist makeInboundSmsTracker(Landroid/content/Context;Landroid/database/Cursor;Z)Lcom/android/internal/telephony/InboundSmsTracker;
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cursor"    # Landroid/database/Cursor;
    .param p3, "isCurrentFormat3gpp2"    # Z

    .line 398
    new-instance v0, Lcom/mediatek/internal/telephony/MtkInboundSmsTracker;

    invoke-direct {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/MtkInboundSmsTracker;-><init>(Landroid/content/Context;Landroid/database/Cursor;Z)V

    return-object v0
.end method

.method public blacklist makeInboundSmsTracker(Landroid/content/Context;[BJIZLjava/lang/String;Ljava/lang/String;IIIZLjava/lang/String;ZII)Lcom/android/internal/telephony/InboundSmsTracker;
    .registers 35
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pdu"    # [B
    .param p3, "timestamp"    # J
    .param p5, "destPort"    # I
    .param p6, "is3gpp2"    # Z
    .param p7, "address"    # Ljava/lang/String;
    .param p8, "displayAddr"    # Ljava/lang/String;
    .param p9, "referenceNumber"    # I
    .param p10, "sequenceNumber"    # I
    .param p11, "messageCount"    # I
    .param p12, "is3gpp2WapPdu"    # Z
    .param p13, "messageBody"    # Ljava/lang/String;
    .param p14, "isClass0"    # Z
    .param p15, "subId"    # I
    .param p16, "smsSource"    # I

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

    .line 388
    new-instance v17, Lcom/mediatek/internal/telephony/MtkInboundSmsTracker;

    move-object/from16 v0, v17

    invoke-direct/range {v0 .. v16}, Lcom/mediatek/internal/telephony/MtkInboundSmsTracker;-><init>(Landroid/content/Context;[BJIZLjava/lang/String;Ljava/lang/String;IIIZLjava/lang/String;ZII)V

    return-object v17
.end method

.method public blacklist makeInboundSmsTracker(Landroid/content/Context;[BJIZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZII)Lcom/android/internal/telephony/InboundSmsTracker;
    .registers 29
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pdu"    # [B
    .param p3, "timestamp"    # J
    .param p5, "destPort"    # I
    .param p6, "is3gpp2"    # Z
    .param p7, "is3gpp2WapPdu"    # Z
    .param p8, "address"    # Ljava/lang/String;
    .param p9, "displayAddr"    # Ljava/lang/String;
    .param p10, "messageBody"    # Ljava/lang/String;
    .param p11, "isClass0"    # Z
    .param p12, "subId"    # I
    .param p13, "smsSource"    # I

    .line 377
    new-instance v14, Lcom/mediatek/internal/telephony/MtkInboundSmsTracker;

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

    invoke-direct/range {v0 .. v13}, Lcom/mediatek/internal/telephony/MtkInboundSmsTracker;-><init>(Landroid/content/Context;[BJIZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZII)V

    return-object v14
.end method

.method public blacklist makePhone(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;IILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 17
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p3, "notifier"    # Lcom/android/internal/telephony/PhoneNotifier;
    .param p4, "phoneId"    # I
    .param p5, "precisePhoneType"    # I
    .param p6, "telephonyComponentFactory"    # Lcom/android/internal/telephony/TelephonyComponentFactory;
    .param p7, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 197
    new-instance v8, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    move-object v0, v8

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;IILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v8
.end method

.method public bridge synthetic blacklist makePhone(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;IILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/Phone;
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 181
    invoke-virtual/range {p0 .. p7}, Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;->makePhone(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/PhoneNotifier;IILcom/android/internal/telephony/TelephonyComponentFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object p1

    return-object p1
.end method

.method public blacklist makePhoneSwitcher(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/PhoneSwitcher;
    .registers 6
    .param p1, "maxDataAttachModemCount"    # I
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "looper"    # Landroid/os/Looper;
    .param p4, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 336
    invoke-static {p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->mtkMake(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;

    move-result-object v0

    return-object v0
.end method

.method public blacklist makeProxyController(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/ProxyController;
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "flags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 436
    new-instance v0, Lcom/mediatek/internal/telephony/MtkProxyController;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/MtkProxyController;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeRil(Landroid/content/Context;IILjava/lang/Integer;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/RIL;
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "allowedNetworkTypes"    # I
    .param p3, "cdmaSubscription"    # I
    .param p4, "instanceId"    # Ljava/lang/Integer;
    .param p5, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 204
    new-instance v6, Lcom/mediatek/internal/telephony/MtkRIL;

    move-object v0, v6

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/mediatek/internal/telephony/MtkRIL;-><init>(Landroid/content/Context;IILjava/lang/Integer;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v6
.end method

.method public blacklist makeRilMessageDecoder(Landroid/os/Handler;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;I)Lcom/android/internal/telephony/cat/RilMessageDecoder;
    .registers 6
    .param p1, "caller"    # Landroid/os/Handler;
    .param p2, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "slotId"    # I

    .line 302
    new-instance v0, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/cat/MtkRilMessageDecoder;-><init>(Landroid/os/Handler;Lcom/android/internal/telephony/uicc/IccFileHandler;Landroid/content/Context;I)V

    return-object v0
.end method

.method public blacklist makeServiceStateTracker(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/ServiceStateTracker;
    .registers 5
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 210
    new-instance v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-direct {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeSignalStrengthController(Lcom/android/internal/telephony/GsmCdmaPhone;)Lcom/android/internal/telephony/SignalStrengthController;
    .registers 3
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 606
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/MtkSignalStrengthController;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object v0
.end method

.method public blacklist makeSmartDataSwitchAssistant(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 324
    invoke-static {p1, p2}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->makeSmartDataSwitchAssistant(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    .line 325
    return-void
.end method

.method public blacklist makeSmsBroadcastUndelivered(Landroid/content/Context;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "gsmInboundSmsHandler"    # Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;
    .param p3, "cdmaInboundSmsHandler"    # Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;

    .line 406
    invoke-static {p1, p2, p3}, Lcom/mediatek/internal/telephony/MtkSmsBroadcastUndelivered;->initialize(Landroid/content/Context;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;Lcom/android/internal/telephony/cdma/CdmaInboundSmsHandler;)V

    .line 408
    return-void
.end method

.method public blacklist makeSmsDispatchersController(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/SmsUsageMonitor;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/SmsDispatchersController;
    .registers 8
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "storageMonitor"    # Lcom/android/internal/telephony/SmsStorageMonitor;
    .param p3, "usageMonitor"    # Lcom/android/internal/telephony/SmsUsageMonitor;
    .param p4, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 429
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;

    iget-object v1, p1, Lcom/android/internal/telephony/Phone;->mSmsStorageMonitor:Lcom/android/internal/telephony/SmsStorageMonitor;

    iget-object v2, p1, Lcom/android/internal/telephony/Phone;->mSmsUsageMonitor:Lcom/android/internal/telephony/SmsUsageMonitor;

    invoke-direct {v0, p1, v1, v2, p4}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsStorageMonitor;Lcom/android/internal/telephony/SmsUsageMonitor;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public bridge synthetic blacklist makeSmsHeader()Lcom/android/internal/telephony/SmsHeader;
    .registers 2

    .line 181
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkTelephonyComponentFactory;->makeSmsHeader()Lcom/mediatek/internal/telephony/MtkSmsHeader;

    move-result-object v0

    return-object v0
.end method

.method public blacklist makeSmsHeader()Lcom/mediatek/internal/telephony/MtkSmsHeader;
    .registers 2

    .line 422
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSmsHeader;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/MtkSmsHeader;-><init>()V

    return-object v0
.end method

.method public blacklist makeSmsStorageMonitor(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/SmsStorageMonitor;
    .registers 3
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 342
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/MtkSmsStorageMonitor;-><init>(Lcom/android/internal/telephony/Phone;)V

    return-object v0
.end method

.method public blacklist makeSmsUsageMonitor(Landroid/content/Context;)Lcom/android/internal/telephony/SmsUsageMonitor;
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 346
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSmsUsageMonitor;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/MtkSmsUsageMonitor;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public blacklist makeSubscriptionManagerService(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 228
    new-instance v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    invoke-direct {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeSuppServManager(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 329
    invoke-static {p1, p2}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->makeSuppServManager(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)Lcom/mediatek/internal/telephony/MtkSuppServManager;

    move-result-object v0

    .line 330
    .local v0, "ssManager":Lcom/mediatek/internal/telephony/MtkSuppServManager;
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->init()V

    .line 331
    return-void
.end method

.method public blacklist makeTelephonyNetworkFactories(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/TelephonyNetworkFactory;
    .registers 5
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 319
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkTelephonyNetworkFactory;

    invoke-direct {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/data/MtkTelephonyNetworkFactory;-><init>(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v0
.end method

.method public blacklist makeUiccController(Landroid/content/Context;)Lcom/android/internal/telephony/uicc/UiccController;
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 247
    const-string v0, "MtkTelephonyComponentFactory"

    const-string v1, "makeUiccController mtk"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public blacklist makeUiccProfile(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/IccCardStatus;ILcom/android/internal/telephony/uicc/UiccCard;Ljava/lang/Object;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/uicc/UiccProfile;
    .registers 17
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p3, "ics"    # Lcom/android/internal/telephony/uicc/IccCardStatus;
    .param p4, "phoneId"    # I
    .param p5, "uiccCard"    # Lcom/android/internal/telephony/uicc/UiccCard;
    .param p6, "lock"    # Ljava/lang/Object;
    .param p7, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 255
    new-instance v8, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;

    move-object v0, v8

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/mediatek/internal/telephony/uicc/MtkUiccProfile;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/IccCardStatus;ILcom/android/internal/telephony/uicc/UiccCard;Ljava/lang/Object;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    return-object v8
.end method

.method public blacklist makeUiccSlot(Landroid/content/Context;Z)Lcom/android/internal/telephony/uicc/UiccSlot;
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "isActive"    # Z

    .line 260
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;-><init>(Landroid/content/Context;Z)V

    return-object v0
.end method

.method public blacklist makeWapPushOverSms(Landroid/content/Context;)Lcom/android/internal/telephony/WapPushOverSms;
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 411
    new-instance v0, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/MtkWapPushOverSms;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
