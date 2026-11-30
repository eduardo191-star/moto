.class public Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "EntryPointCustomizationPolicy.java"


# direct methods
.method public static synthetic $r8$lambda$1_NFKfj7pbCdDTeA_lxOBOk2Kc8(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)Landroid/content/pm/ApplicationInfo;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$getSecureVaultAppInfo$8()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3mfogWG-6x0gguyY0FZytFQtK5s(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$updateShareActivitiesState$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$B4Vg7CTYKsPdIH5MXagv3oTFB-Q(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$disguiseLauncherActivity$10(Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EO4b9DsvCtssku8zAg8c8OeI800(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$setLauncherActivitiesEnabledSettingInMainUser$9(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$H3q7iuZ_G2JEpEWr1rkjrUDRqdA(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$getLabelId$3()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$J_50q0lR29A3eomhPROGSWHDFfc(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Landroid/net/Uri;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$saveCustomIconAsync$15(Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JfOv80l6ErFvxBol3nnfpWw6zKs(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$getLabelString$4()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RCuhvF1K8ZsYjV7Yb-TWZDucf-I(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$maybeChangeIconAndLabel$13()V

    return-void
.end method

.method public static synthetic $r8$lambda$YzOthGosKtmNyifiO1tyURxMDJs()V
    .registers 0

    .line 0
    invoke-static {}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$deleteCustomIconAsync$17()V

    return-void
.end method

.method public static synthetic $r8$lambda$ahRi4OKb-5QC6tzWAJqKhMRawoM(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$disguiseShareActivity$12(Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$c7Y2FW8ZJBC2Jlb49hwADKaBWog(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$changeSecureVaultIconAndLabel$1(Ljava/lang/String;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fIJ7HsFVAIKuwOpkrMQ6CUQTMFI(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;ZLandroid/net/Uri;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$setCustomIcon$0(ZLandroid/net/Uri;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jeQyVP8qm0IgoloRsOVcX-uwoGw(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;II)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$hasLauncherActivityEnabledInMainUser$7(II)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oa1qeKdHk7Tl-g7ikF5hlV_YIy0(Landroid/net/Uri;Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$saveCustomIconAsync$14(Landroid/net/Uri;Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$p9WppnalF-GCjVVtlU4tye0rWxY(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$getIconId$2()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$t54eCQRcFfDEAuQjY0Sus5hdQaQ(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$updateShareActivitiesState$6(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uglkmmcPL2TWBdJ3xo5wyQoTUdU(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$disguiseShareActivity$11()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wphfsoFAlKNbHNpG9KVI9btD6os()V
    .registers 0

    .line 0
    invoke-static {}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->lambda$deleteCustomIconAsync$16()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private applyCurrentStealthModeSetting()V
    .registers 5

    .line 502
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz v0, :cond_2e

    const/4 v3, 0x0

    if-ne v0, v2, :cond_15

    goto :goto_16

    :cond_15
    move v1, v3

    .line 505
    :goto_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applyCurrentStealthModeSetting "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 506
    invoke-direct {p0, v1, v3}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setLauncherActivitiesEnabledInternal(ZI)V

    goto :goto_38

    .line 508
    :cond_2e
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->hasLauncherActivityEnabledInMainUserInternal()Z

    move-result v0

    if-eqz v0, :cond_35

    move v1, v2

    .line 509
    :cond_35
    invoke-direct {p0, v1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->updateStealthModeSetting(I)V

    :goto_38
    return-void
.end method

.method private applyDisguisedIconAndLabel(Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 3

    .line 391
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->disguiseLauncherActivity(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 392
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->disguiseShareActivity(Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method private buildCustomLabelPersistenceValue(ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 555
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 556
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 557
    const-string p1, "|"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 558
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private changeSecureVaultIconAndLabelInternal(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 5

    if-nez p3, :cond_4

    const/4 p3, -0x1

    goto :goto_8

    .line 435
    :cond_4
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    .line 436
    :goto_8
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getMotoSecureProxyManager()Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->updateLabelAndIcon(Landroid/content/ComponentName;Ljava/lang/String;I)V

    const/4 p2, 0x1

    .line 437
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setAppState(Landroid/content/ComponentName;Z)V

    return-void
.end method

.method private deleteCustomIconAsync()V
    .registers 2

    .line 578
    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda13;-><init>()V

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 582
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private disguiseLauncherActivity(Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 4

    .line 396
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda10;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invoke(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private disguiseShareActivity(Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 4

    .line 406
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda11;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invoke(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private getDisguisedIconInternal()Ljava/lang/Integer;
    .registers 4

    .line 481
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->hasDisguisedIconAndLabel()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 485
    :cond_8
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 486
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "mipmap"

    const-string v2, "com.motorola.securevault"

    .line 485
    invoke-static {v0, p0, v1, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private getDisguisedLabelInternal()Ljava/lang/String;
    .registers 6

    .line 463
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->hasDisguisedIconAndLabel()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 466
    :cond_8
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 467
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 468
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 469
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4a

    .line 470
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 471
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "string"

    const-string v3, "com.motorola.securevault"

    invoke-static {v1, v0, v2, v3}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 473
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v3, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationStringResource(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 476
    :cond_4a
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr p0, v1

    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSecureVaultAppInfo()Landroid/content/pm/ApplicationInfo;
    .registers 2

    .line 318
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invoke(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ApplicationInfo;

    return-object p0
.end method

.method private getSecureVaultComponentName()Landroid/content/ComponentName;
    .registers 3

    .line 375
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 376
    const-string v0, "com.motorola.securevault"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    if-eqz p0, :cond_19

    .line 378
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    return-object p0

    .line 380
    :cond_19
    new-instance p0, Landroid/content/ComponentName;

    const-string v1, "com.motorola.securevault.MainActivityLauncher"

    invoke-direct {p0, v0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method private getVaultShareComponentName()Landroid/content/ComponentName;
    .registers 3

    .line 386
    new-instance p0, Landroid/content/ComponentName;

    const-string v0, "com.motorola.securevault"

    const-string v1, "com.motorola.securevault.ShareActivity"

    invoke-direct {p0, v0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method private hasDisguisedIconAndLabel()Z
    .registers 6

    .line 451
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 452
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 454
    const-string v4, "0"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 455
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 456
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result p0

    if-ne p0, v3, :cond_38

    goto :goto_39

    :cond_38
    return v3

    :cond_39
    :goto_39
    return v1
.end method

.method private hasLauncherActivityEnabledInMainUserInternal()Z
    .registers 7

    .line 514
    const-string v0, "com.motorola.securevault"

    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->resolveLaunchableActivitiesInMainUser(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 515
    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 516
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 517
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 518
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 519
    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 520
    new-instance v3, Landroid/content/ComponentName;

    iget-object v4, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v5, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    invoke-virtual {p0, v3}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_3e

    return v5

    .line 524
    :cond_3e
    invoke-virtual {p0, v3}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v3

    if-nez v3, :cond_1f

    iget-boolean v2, v2, Landroid/content/pm/ActivityInfo;->enabled:Z

    if-eqz v2, :cond_1f

    return v5

    :cond_49
    return v1
.end method

.method private synthetic lambda$changeSecureVaultIconAndLabel$1(Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 8

    const/4 v0, 0x1

    if-eqz p1, :cond_22

    .line 160
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_22

    if-lez p2, :cond_22

    .line 163
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->buildCustomLabelPersistenceValue(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 164
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 166
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "com.motorola.securevault"

    invoke-static {v3, v4, p2}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceEntryName(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    goto :goto_27

    .line 169
    :cond_22
    const-string v1, "0"

    const/4 p1, 0x0

    move-object v2, p1

    move-object p2, v1

    :goto_27
    invoke-direct {p0, p1, v2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->applyDisguisedIconAndLabel(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 171
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, p2}, Lcom/motorola/server/security/securevault/PersistenceController;->put(ILjava/lang/String;)Z

    .line 172
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(ILjava/lang/String;)Z

    .line 173
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private static synthetic lambda$deleteCustomIconAsync$16()V
    .registers 2

    .line 580
    const-string v0, "/data/system/media/"

    const-string v1, "customicon.png"

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/FileUtils;->deleteFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic lambda$deleteCustomIconAsync$17()V
    .registers 1

    .line 579
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda16;-><init>()V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private synthetic lambda$disguiseLauncherActivity$10(Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 5

    .line 397
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_17

    .line 399
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getSecureVaultComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->changeSecureVaultIconAndLabelInternal(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_17
    return-void
.end method

.method private synthetic lambda$disguiseShareActivity$11()Ljava/lang/Boolean;
    .registers 3

    .line 409
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "com.motorola.securevault"

    const-string v1, "disguise_share_activity"

    invoke-static {p0, v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationIntResource(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$disguiseShareActivity$12(Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 7

    .line 407
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result v0

    if-lez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 408
    :goto_13
    new-instance v1, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda15;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V

    invoke-static {v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result v1

    .line 412
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "disguiseShareActivity - state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " enabledFromApp: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    if-eqz v0, :cond_44

    if-eqz v1, :cond_44

    .line 414
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getVaultShareComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->changeSecureVaultIconAndLabelInternal(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_4e

    :cond_44
    if-eqz v0, :cond_4e

    .line 417
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getVaultShareComponentName()Landroid/content/ComponentName;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->changeSecureVaultIconAndLabelInternal(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_4e
    :goto_4e
    return-void
.end method

.method private synthetic lambda$getIconId$2()Ljava/lang/Integer;
    .registers 4

    .line 182
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 183
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "mipmap"

    const-string v2, "com.motorola.securevault"

    .line 182
    invoke-static {v0, p0, v1, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getLabelId$3()Ljava/lang/Integer;
    .registers 6

    .line 192
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 195
    const-string v2, "0"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    .line 196
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v2, :cond_1b

    return-object v4

    .line 199
    :cond_1b
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 200
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 201
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 202
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "string"

    const-string v2, "com.motorola.securevault"

    invoke-static {p0, v0, v1, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_43
    return-object v4
.end method

.method private synthetic lambda$getLabelString$4()Ljava/lang/String;
    .registers 5

    .line 214
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 217
    const-string v1, "0"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    return-object v2

    .line 221
    :cond_17
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 222
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_35

    .line 223
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_35

    .line 224
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_33

    goto :goto_35

    :cond_33
    move-object v2, p0

    nop

    :cond_35
    :goto_35
    return-object v2
.end method

.method private synthetic lambda$getSecureVaultAppInfo$8()Landroid/content/pm/ApplicationInfo;
    .registers 3

    .line 319
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 320
    const-string v0, "com.motorola.securevault"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$hasLauncherActivityEnabledInMainUser$7(II)Ljava/lang/Boolean;
    .registers 6

    .line 279
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 280
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p1

    .line 281
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 282
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object p1

    .line 283
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->resolveLaunchableActivitiesInMainUser(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 284
    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p2

    .line 285
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p2, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 286
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 287
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_35
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_63

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/pm/ResolveInfo;

    .line 288
    iget-object p2, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 289
    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v2, p2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_56

    .line 293
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 295
    :cond_56
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v0

    if-nez v0, :cond_35

    iget-boolean p2, p2, Landroid/content/pm/ActivityInfo;->enabled:Z

    if-eqz p2, :cond_35

    .line 298
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 301
    :cond_63
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private synthetic lambda$maybeChangeIconAndLabel$13()V
    .registers 3

    .line 444
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getDisguisedLabelInternal()Ljava/lang/String;

    move-result-object v0

    .line 445
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getDisguisedIconInternal()Ljava/lang/Integer;

    move-result-object v1

    .line 446
    invoke-direct {p0, v0, v1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->applyDisguisedIconAndLabel(Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method private static synthetic lambda$saveCustomIconAsync$14(Landroid/net/Uri;Landroid/content/Context;)V
    .registers 4

    .line 567
    const-string v0, "customicon.png"

    const-string v1, "/data/system/media/"

    :try_start_4
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 568
    invoke-static {p0, v1, v0}, Lcom/motorola/server/security/securevault/utils/FileUtils;->saveFile(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_f} :catch_10

    goto :goto_13

    .line 571
    :catch_10
    invoke-static {v1, v0}, Lcom/motorola/server/security/securevault/utils/FileUtils;->deleteFile(Ljava/lang/String;Ljava/lang/String;)V

    :goto_13
    return-void
.end method

.method private synthetic lambda$saveCustomIconAsync$15(Landroid/net/Uri;)V
    .registers 4

    .line 564
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 565
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda17;

    invoke-direct {v1, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda17;-><init>(Landroid/net/Uri;)V

    .line 564
    invoke-static {v0, p0, v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContext(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;)V

    return-void
.end method

.method private synthetic lambda$setCustomIcon$0(ZLandroid/net/Uri;)Ljava/lang/Boolean;
    .registers 5

    .line 113
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(IZ)Z

    move-result v0

    if-nez v0, :cond_13

    .line 114
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :cond_13
    const/16 v0, 0x12

    if-nez p1, :cond_2d

    .line 118
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->deleteCustomIconAsync()V

    .line 119
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const-string p1, "0"

    .line 120
    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(ILjava/lang/String;)Z

    move-result p0

    .line 119
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 123
    :cond_2d
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 124
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_46

    .line 126
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 129
    :cond_46
    invoke-direct {p0, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->saveCustomIconAsync(Landroid/net/Uri;)V

    .line 130
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(ILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5e

    .line 131
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 134
    :cond_5e
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0
.end method

.method private synthetic lambda$setLauncherActivitiesEnabledSettingInMainUser$9(Z)V
    .registers 3

    const/4 v0, 0x0

    .line 327
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setLauncherActivitiesEnabledInternal(ZI)V

    if-eqz p1, :cond_8

    const/4 v0, 0x2

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    .line 328
    :goto_9
    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->updateStealthModeSetting(I)V

    if-eqz p1, :cond_11

    .line 330
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->maybeChangeIconAndLabel()V

    :cond_11
    return-void
.end method

.method private synthetic lambda$updateShareActivitiesState$5()V
    .registers 3

    .line 257
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result v0

    if-lez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 258
    :goto_13
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setShareActivityEnabled(Landroid/content/Context;Z)V

    .line 259
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getDisguisedLabelInternal()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getDisguisedIconInternal()Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->disguiseShareActivity(Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method private synthetic lambda$updateShareActivitiesState$6(Landroid/content/Context;)V
    .registers 4

    const/4 v0, 0x1

    .line 262
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setShareActivityEnabled(Landroid/content/Context;Z)V

    .line 263
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setTransferByShareActivityEnabled(Landroid/content/Context;Z)V

    .line 264
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setTransferByShareActivityEnabled(Landroid/content/Context;Z)V

    return-void
.end method

.method private maybeChangeIconAndLabel()V
    .registers 2

    .line 441
    const-string v0, "maybeChangeIconAndLabel()"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 443
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda14;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invoke(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private resetStealthModeInternal()V
    .registers 2

    const/4 v0, 0x0

    .line 269
    invoke-direct {p0, v0, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setLauncherActivitiesEnabledInternal(ZI)V

    const/4 v0, 0x1

    .line 270
    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->updateStealthModeSetting(I)V

    return-void
.end method

.method private resolveLaunchableActivitiesInMainUser(Ljava/lang/String;)Ljava/util/List;
    .registers 4

    const/4 v0, 0x0

    .line 351
    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 352
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 353
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 354
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 355
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 356
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/16 p1, 0x200

    .line 357
    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private saveCustomIconAsync(Landroid/net/Uri;)V
    .registers 4

    .line 563
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda12;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Landroid/net/Uri;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 574
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setActivityEnabled(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 5

    if-eqz p3, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x2

    .line 245
    :goto_5
    :try_start_5
    new-instance p3, Landroid/content/ComponentName;

    const-string v0, "com.motorola.securevault"

    invoke-direct {p3, v0, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const p2, -0x7fffffff

    .line 248
    invoke-virtual {p1, p3, p0, p2}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_16} :catch_17

    goto :goto_1f

    :catch_17
    move-exception p0

    .line 251
    const-string p1, "SecureVault"

    const-string p2, "setShareActivityEnabled"

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1f
    return-void
.end method

.method private setAppState(Landroid/content/ComponentName;Z)V
    .registers 10

    .line 364
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getIPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/pm/IPackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;I)I

    move-result v0

    if-eqz p2, :cond_12

    const/4 p2, 0x1

    :goto_10
    move v3, p2

    goto :goto_14

    :cond_12
    const/4 p2, 0x2

    goto :goto_10

    :goto_14
    if-eq v0, v3, :cond_30

    .line 369
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p2

    invoke-virtual {p2}, Lcom/motorola/server/security/securevault/Injector;->getIPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v1

    .line 371
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v6

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v2, p1

    .line 369
    invoke-interface/range {v1 .. v6}, Landroid/content/pm/IPackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;IIILjava/lang/String;)V

    :cond_30
    return-void
.end method

.method private setLauncherActivitiesEnabledInternal(ZI)V
    .registers 6

    .line 540
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setLauncherActivitiesEnabledInternal enabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " userId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    if-eqz p1, :cond_20

    const/4 p1, 0x1

    goto :goto_21

    :cond_20
    const/4 p1, 0x2

    .line 542
    :goto_21
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p2

    .line 543
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p2

    .line 544
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    .line 545
    const-string v0, "com.motorola.securevault"

    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->resolveLaunchableActivitiesInMainUser(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 546
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_40
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 547
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 548
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const v0, -0x7fffffff

    .line 549
    invoke-virtual {p2, v1, p1, v0}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    goto :goto_40

    :cond_5e
    return-void
.end method

.method private setShareActivityEnabled(Landroid/content/Context;Z)V
    .registers 4

    .line 233
    const-string v0, "com.motorola.securevault.ShareActivity"

    invoke-direct {p0, p1, v0, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setActivityEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method private setTransferByShareActivityEnabled(Landroid/content/Context;Z)V
    .registers 4

    .line 237
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getTransferByShareActivityName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setActivityEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method private updateStealthModeSetting(I)V
    .registers 5

    .line 492
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateStealthModeSetting "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 493
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 495
    :try_start_18
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v2, 0x5

    invoke-virtual {p0, v2, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(II)Z
    :try_end_24
    .catchall {:try_start_18 .. :try_end_24} :catchall_28

    .line 497
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_28
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 498
    throw p0
.end method


# virtual methods
.method public changeSecureVaultIconAndLabel(ILjava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 145
    invoke-virtual {p0, v0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->changeSecureVaultIconAndLabel(Landroid/content/ComponentName;ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public changeSecureVaultIconAndLabel(Landroid/content/ComponentName;II)Z
    .registers 11

    .line 71
    const-string p1, "com.motorola.securevault"

    const-string v0, "changeSecureVaultIconAndLabel"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 75
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    if-lez p3, :cond_4c

    if-lez p2, :cond_4c

    .line 85
    :try_start_1b
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1, p3}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationStringResource(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 87
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 89
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v6

    invoke-virtual {v6}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, p1, p2}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceEntryName(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    .line 91
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v6

    invoke-virtual {v6}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, p1, p3}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceEntryName(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 93
    invoke-direct {p0, v2, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->buildCustomLabelPersistenceValue(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_47
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1b .. :try_end_47} :catch_4a
    .catchall {:try_start_1b .. :try_end_47} :catchall_48

    goto :goto_51

    :catchall_48
    move-exception p0

    goto :goto_88

    :catch_4a
    move-exception p0

    goto :goto_7f

    :cond_4c
    const/4 v1, 0x0

    .line 95
    const-string p2, "0"

    move-object p1, p2

    move-object v5, v1

    :goto_51
    :try_start_51
    invoke-direct {p0, v1, v5}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->applyDisguisedIconAndLabel(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 96
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p3

    invoke-virtual {p3}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p3

    invoke-virtual {p3, v2, p2}, Lcom/motorola/server/security/securevault/PersistenceController;->put(ILjava/lang/String;)Z

    .line 97
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p2

    invoke-virtual {p2}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p2

    const/4 p3, 0x1

    invoke-virtual {p2, p3, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->put(ILjava/lang/String;)Z

    .line 98
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/PersistenceController;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V
    :try_end_7a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_51 .. :try_end_7a} :catch_4a
    .catchall {:try_start_51 .. :try_end_7a} :catchall_48

    .line 103
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    move v2, p3

    goto :goto_87

    .line 101
    :goto_7f
    :try_start_7f
    const-string p1, "SecureVault"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_84
    .catchall {:try_start_7f .. :try_end_84} :catchall_48

    .line 103
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    :goto_87
    return v2

    :goto_88
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 104
    throw p0
.end method

.method public changeSecureVaultIconAndLabel(Landroid/content/ComponentName;ILjava/lang/String;)Z
    .registers 5

    .line 149
    const-string p1, "changeSecureVaultIconAndLabel"

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 150
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 153
    new-instance p1, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0, p3, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda8;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Ljava/lang/String;I)V

    invoke-static {p1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public getIconId()I
    .registers 2

    .line 179
    const-string v0, "getIconId"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 181
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda9;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithIntReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)I

    move-result p0

    return p0
.end method

.method public getLabelId()I
    .registers 2

    .line 189
    const-string v0, "getLabelId"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 191
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithIntReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)I

    move-result p0

    return p0
.end method

.method public getLabelString()Ljava/lang/String;
    .registers 2

    .line 210
    const-string v0, "getLabelString"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 212
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invoke(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public handleLockedBootBroadcast()V
    .registers 1

    .line 335
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->applyCurrentStealthModeSetting()V

    .line 336
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->updateShareActivitiesState()V

    .line 337
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->maybeChangeIconAndLabel()V

    return-void
.end method

.method public handlePackageAddedOrRemoved(Ljava/lang/String;IZ)V
    .registers 5

    .line 341
    const-string v0, "com.motorola.securevault"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 342
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->updateShareActivitiesState()V

    if-nez p2, :cond_15

    if-eqz p3, :cond_15

    .line 344
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->maybeChangeIconAndLabel()V

    .line 345
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->applyCurrentStealthModeSetting()V

    :cond_15
    return-void
.end method

.method public hasLauncherActivityEnabledInMainUser()Z
    .registers 4

    .line 274
    const-string v0, "hasLauncherActivityEnabledInMainUser"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 275
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 276
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    .line 277
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 278
    new-instance v2, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0, v1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;II)V

    invoke-static {v2}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public isStealthModeOn()Z
    .registers 3

    .line 306
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const-string v1, "com.motorola.permission.READ_MOTO_SECURE_VAULT_PROVIDER"

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerHasPermission(Ljava/lang/String;)V

    .line 307
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1e

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    return v0
.end method

.method public isVaultAppDisabledOnMainUser()Z
    .registers 3

    .line 312
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const-string v1, "com.motorola.permission.READ_MOTO_SECURE_VAULT_PROVIDER"

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerHasPermission(Ljava/lang/String;)V

    .line 313
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getSecureVaultAppInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    const/4 v0, 0x1

    if-nez p0, :cond_15

    goto :goto_1b

    .line 314
    :cond_15
    iget-boolean p0, p0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-nez p0, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return v0
.end method

.method protected onProfileCreated(I)V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 48
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setLauncherActivitiesEnabledInternal(ZI)V

    .line 49
    invoke-direct {p0, v1, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setLauncherActivitiesEnabledInternal(ZI)V

    .line 50
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->updateShareActivitiesState()V

    const/4 p1, 0x2

    .line 51
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->updateStealthModeSetting(I)V

    return-void
.end method

.method protected onProfileRemoved()V
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 56
    invoke-direct {p0, v0, v1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setLauncherActivitiesEnabledInternal(ZI)V

    .line 59
    :try_start_5
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getSecureVaultComponentName()Landroid/content/ComponentName;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->changeSecureVaultIconAndLabelInternal(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 60
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->getVaultShareComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-direct {p0, v0, v2, v2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->changeSecureVaultIconAndLabelInternal(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_14} :catch_15

    goto :goto_1d

    :catch_15
    move-exception v0

    .line 62
    const-string v2, "SecureVault"

    const-string v3, "Couldn\'t restore icon and label"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    :goto_1d
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setShareActivityEnabled(Landroid/content/Context;Z)V

    .line 65
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->setTransferByShareActivityEnabled(Landroid/content/Context;Z)V

    .line 66
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->resetStealthModeInternal()V

    .line 67
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->deleteCustomIconAsync()V

    return-void
.end method

.method public setCustomIcon(ILjava/lang/String;Landroid/net/Uri;Z)Z
    .registers 7

    .line 109
    const-string v0, "setCustomIcon"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 110
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 112
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p4, p3}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;ZLandroid/net/Uri;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p3

    if-nez p3, :cond_1d

    return v1

    .line 141
    :cond_1d
    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->changeSecureVaultIconAndLabel(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setLauncherActivitiesEnabledSettingInMainUser(Z)V
    .registers 4

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setLauncherActivitiesEnabledSettingInMainUser: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 326
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;Z)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public updateShareActivitiesState()V
    .registers 4

    .line 256
    new-instance v0, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    .line 261
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    new-instance v2, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V

    invoke-static {v0, v1, v2}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContext(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;)V

    return-void
.end method
