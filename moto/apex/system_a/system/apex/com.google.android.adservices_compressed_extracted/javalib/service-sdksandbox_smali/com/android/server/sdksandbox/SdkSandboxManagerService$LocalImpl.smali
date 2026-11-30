.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;
.super Ljava/lang/Object;
.source "SdkSandboxManagerService.java"

# interfaces
.implements Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LocalImpl"
.end annotation


# instance fields
.field private mTestCpAllowlist:Landroid/util/ArraySet;

.field private mTestSendBroadcastAllowlist:Landroid/util/ArraySet;

.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V
    .registers 2

    .line 2458
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2462
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestCpAllowlist:Landroid/util/ArraySet;

    .line 2463
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestSendBroadcastAllowlist:Landroid/util/ArraySet;

    return-void
.end method

.method private logEnforceAllowedToHostSandboxedActivityLatency(IJ)V
    .registers 6

    .line 2670
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    .line 2674
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p2

    long-to-int p2, v0

    const/4 p3, 0x6

    .line 2670
    invoke-virtual {p0, p3, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->logSandboxActivityApiLatency(III)V

    return-void
.end method


# virtual methods
.method appendTestContentProviderAllowlist([Ljava/lang/String;)V
    .registers 2

    .line 2728
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestCpAllowlist:Landroid/util/ArraySet;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method appendTestSendBroadcastAllowlist([Ljava/lang/String;)V
    .registers 2

    .line 2732
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestSendBroadcastAllowlist:Landroid/util/ArraySet;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public canAccessContentProviderFromSdkSandbox(Landroid/content/pm/ProviderInfo;)Z
    .registers 7

    .line 2574
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_c

    return v1

    .line 2578
    :cond_c
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 2584
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 2587
    :try_start_14
    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v4}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->areRestrictionsEnforced()Z

    move-result v4

    if-eqz v4, :cond_3d

    iget-object v4, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 2589
    invoke-static {v4, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mgetContentProviderAllowlist(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)Landroid/util/ArraySet;

    move-result-object v0

    iget-object v4, p1, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    .line 2588
    invoke-static {v0, v4}, Lcom/android/server/sdksandbox/helpers/StringHelper;->doesInputMatchAnyWildcardPattern(Landroid/util/ArraySet;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3d

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestCpAllowlist:Landroid/util/ArraySet;

    iget-object p1, p1, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    .line 2590
    invoke-static {p0, p1}, Lcom/android/server/sdksandbox/helpers/StringHelper;->doesInputMatchAnyWildcardPattern(Landroid/util/ArraySet;Ljava/lang/String;)Z

    move-result p0
    :try_end_36
    .catchall {:try_start_14 .. :try_end_36} :catchall_3b

    if-eqz p0, :cond_39

    goto :goto_3d

    :cond_39
    const/4 v1, 0x0

    goto :goto_3d

    :catchall_3b
    move-exception p0

    goto :goto_41

    .line 2593
    :cond_3d
    :goto_3d
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v1

    :goto_41
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2594
    throw p0
.end method

.method public canRegisterBroadcastReceiver(Landroid/content/IntentFilter;IZ)Z
    .registers 10

    .line 2680
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p2

    invoke-static {p2}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result p2

    const/4 v0, 0x1

    if-nez p2, :cond_c

    return v0

    .line 2684
    :cond_c
    invoke-virtual {p1}, Landroid/content/IntentFilter;->countActions()I

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_14

    return v1

    .line 2689
    :cond_14
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 2695
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 2698
    :try_start_1c
    iget-object v5, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v5}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->areRestrictionsEnforced()Z

    move-result v5
    :try_end_26
    .catchall {:try_start_1c .. :try_end_26} :catchall_49

    if-nez v5, :cond_2c

    .line 2717
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v0

    .line 2702
    :cond_2c
    :try_start_2c
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 2703
    invoke-static {p0, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mgetBroadcastReceiverAllowlist(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)Landroid/util/ArraySet;

    move-result-object p0
    :try_end_32
    .catchall {:try_start_2c .. :try_end_32} :catchall_49

    if-nez p0, :cond_38

    .line 2717
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p3

    .line 2710
    :cond_38
    :try_start_38
    new-instance p3, Landroid/util/ArraySet;

    invoke-direct {p3}, Landroid/util/ArraySet;-><init>()V

    :goto_3d
    if-ge v1, p2, :cond_4b

    .line 2712
    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->getAction(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :catchall_49
    move-exception p0

    goto :goto_53

    .line 2715
    :cond_4b
    invoke-virtual {p0, p3}, Landroid/util/ArraySet;->containsAll(Ljava/util/Collection;)Z

    move-result p0
    :try_end_4f
    .catchall {:try_start_38 .. :try_end_4f} :catchall_49

    .line 2717
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :goto_53
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2718
    throw p0
.end method

.method public canSendBroadcast(Landroid/content/Intent;)Z
    .registers 2

    .line 2529
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestSendBroadcastAllowlist:Landroid/util/ArraySet;

    .line 2530
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 2529
    invoke-static {p0, p1}, Lcom/android/server/sdksandbox/helpers/StringHelper;->doesInputMatchAnyWildcardPattern(Landroid/util/ArraySet;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method clearTestAllowlists()V
    .registers 2

    .line 2736
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestCpAllowlist:Landroid/util/ArraySet;

    .line 2737
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestSendBroadcastAllowlist:Landroid/util/ArraySet;

    return-void
.end method

.method public enforceAllowedToHostSandboxedActivity(Landroid/content/Intent;ILjava/lang/String;)V
    .registers 8

    .line 2600
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v0

    .line 2602
    :try_start_a
    invoke-static {p2}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v2

    if-nez v2, :cond_e8

    if-eqz p1, :cond_e0

    .line 2609
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_d8

    .line 2610
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.app.sdksandbox.action.START_SANDBOXED_ACTIVITY"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d8

    .line 2616
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmContext(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/PackageManager;->getSdkSandboxPackageName()Ljava/lang/String;

    move-result-object v2

    .line 2617
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_d0

    .line 2618
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d0

    .line 2622
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_62

    .line 2623
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 2624
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_57

    goto :goto_62

    .line 2625
    :cond_57
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Sandbox activity intent\'s component must refer to the sandbox package"

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5f
    .catch Ljava/lang/SecurityException; {:try_start_a .. :try_end_5f} :catch_5f

    :catch_5f
    move-exception p1

    goto/16 :goto_f0

    .line 2637
    :cond_62
    :goto_62
    new-instance v2, Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {v2, p2, p3}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    .line 2638
    iget-object p3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmServiceProvider(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    move-result-object p3

    invoke-interface {p3, v2}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->getSdkSandboxServiceForApp(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/sdksandbox/ISdkSandboxService;

    move-result-object p3

    if-eqz p3, :cond_b0

    .line 2650
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_8a

    .line 2651
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getSandboxedActivityHandlerKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_8a

    const/4 p1, 0x1

    .line 2663
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->logEnforceAllowedToHostSandboxedActivityLatency(IJ)V

    return-void

    :cond_8a
    const/4 p1, 0x5

    .line 2652
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->logEnforceAllowedToHostSandboxedActivityLatency(IJ)V

    .line 2656
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Intent should contain an extra params with key = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 2658
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->getSandboxedActivityHandlerKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " and value is an IBinder that identifies a registered SandboxedActivityHandler."

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b0
    const/4 p1, 0x4

    .line 2639
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->logEnforceAllowedToHostSandboxedActivityLatency(IJ)V

    .line 2643
    new-instance p0, Ljava/lang/SecurityException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "There is no sandbox process running for the caller uid: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2619
    :cond_d0
    :try_start_d0
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Sandbox activity intent\'s package must be set to the sandbox package"

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2611
    :cond_d8
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Sandbox activity intent must have an action (android.app.sdksandbox.action.START_SANDBOXED_ACTIVITY)."

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2607
    :cond_e0
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Intent to start sandbox activity is null."

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2603
    :cond_e8
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Sandbox process is not allowed to start sandbox activities."

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_f0
    .catch Ljava/lang/SecurityException; {:try_start_d0 .. :try_end_f0} :catch_5f

    :goto_f0
    const/4 p2, 0x3

    .line 2631
    invoke-direct {p0, p2, v0, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->logEnforceAllowedToHostSandboxedActivityLatency(IJ)V

    .line 2634
    throw p1
.end method

.method public enforceAllowedToSendBroadcast(Landroid/content/Intent;)V
    .registers 4

    .line 2519
    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->canSendBroadcast(Landroid/content/Intent;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 2520
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Intent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2522
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " may not be broadcast from an SDK sandbox uid"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public enforceAllowedToStartActivity(Landroid/content/Intent;)V
    .registers 7

    .line 2535
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object v0

    .line 2536
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->areRestrictionsEnforced()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_76

    .line 2540
    :cond_17
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1e

    goto :goto_76

    .line 2544
    :cond_1e
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 2546
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 2547
    invoke-static {v1, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mgetActivityAllowlist(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)Landroid/util/ArraySet;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 2546
    invoke-static {v1, v2}, Lcom/android/server/sdksandbox/helpers/StringHelper;->doesInputMatchAnyWildcardPattern(Landroid/util/ArraySet;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_33

    goto :goto_76

    .line 2552
    :cond_33
    invoke-virtual {p1}, Landroid/content/Intent;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    .line 2553
    invoke-static {v0}, Landroid/os/Process;->getAppUidForSdkSandboxUid(I)I

    move-result v2

    if-eqz v1, :cond_56

    .line 2555
    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v3

    if-eqz v3, :cond_56

    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    .line 2556
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v4

    invoke-static {v3, v4, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$misSdkSandboxAllowedToStartActivities(Lcom/android/server/sdksandbox/SdkSandboxManagerService;II)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 2557
    invoke-virtual {p0, v1, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->isInstrumentationRunning(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_56

    goto :goto_76

    .line 2561
    :cond_56
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Intent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2563
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " may not be started from an SDK sandbox uid."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_76
    :goto_76
    return-void
.end method

.method public enforceAllowedToStartOrBindService(Landroid/content/Intent;)V
    .registers 2

    .line 2569
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$menforceAllowedToStartOrBindService(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Intent;)V

    return-void
.end method

.method public getEffectiveTargetSdkVersion(I)I
    .registers 2

    .line 2724
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mgetEffectiveTargetSdkVersion(Lcom/android/server/sdksandbox/SdkSandboxManagerService;I)I

    move-result p0

    return p0
.end method

.method public getSdkSandboxApplicationInfoForInstrumentation(Landroid/content/pm/ApplicationInfo;Z)Landroid/content/pm/ApplicationInfo;
    .registers 3

    .line 2492
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mgetSdkSandboxApplicationInfoForInstrumentation(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/pm/ApplicationInfo;Z)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    return-object p0
.end method

.method public getSdkSandboxProcessNameForInstrumentation(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;
    .registers 4

    .line 2474
    new-instance v0, Lcom/android/server/sdksandbox/CallingInfo;

    iget v1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    .line 2476
    :try_start_9
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmServiceProvider(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->toSandboxProcessNameForInstrumentation(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;

    move-result-object p0
    :try_end_13
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9 .. :try_end_13} :catch_14

    return-object p0

    :catch_14
    move-exception p0

    .line 2478
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSdkSandboxProcessNameForInstrumentation failed for: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2481
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/CallingInfo;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2478
    const-string v0, "SdkSandboxManager"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2483
    new-instance p1, Ljava/lang/SecurityException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method getTestContentProviderAllowlist()Landroid/util/ArraySet;
    .registers 1

    .line 2741
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestCpAllowlist:Landroid/util/ArraySet;

    return-object p0
.end method

.method getTestSendBroadcastAllowlist()Landroid/util/ArraySet;
    .registers 1

    .line 2745
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->mTestSendBroadcastAllowlist:Landroid/util/ArraySet;

    return-object p0
.end method

.method public isInstrumentationRunning(Ljava/lang/String;I)Z
    .registers 4

    .line 2513
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    new-instance v0, Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {v0, p2, p1}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    invoke-static {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$misInstrumentationRunning(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)Z

    move-result p0

    return p0
.end method

.method public notifyInstrumentationFinished(Ljava/lang/String;I)V
    .registers 4

    .line 2506
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    new-instance v0, Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {v0, p2, p1}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    invoke-static {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mnotifyInstrumentationFinished(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method public notifyInstrumentationStarted(Ljava/lang/String;I)V
    .registers 4

    .line 2499
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    new-instance v0, Lcom/android/server/sdksandbox/CallingInfo;

    invoke-direct {v0, p2, p1}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    invoke-static {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mnotifyInstrumentationStarted(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method public registerAdServicesManagerService(Landroid/os/IBinder;Z)V
    .registers 3

    .line 2467
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$LocalImpl;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->registerAdServicesManagerService(Landroid/os/IBinder;Z)V

    return-void
.end method
