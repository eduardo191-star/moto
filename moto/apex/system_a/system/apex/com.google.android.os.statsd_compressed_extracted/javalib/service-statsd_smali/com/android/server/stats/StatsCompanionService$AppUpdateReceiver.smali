.class final Lcom/android/server/stats/StatsCompanionService$AppUpdateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "StatsCompanionService.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 342
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/stats/StatsCompanionService-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/stats/StatsCompanionService$AppUpdateReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 13

    .line 350
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_8

    goto/16 :goto_a9

    .line 353
    :cond_8
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_1f

    const-string p0, "android.intent.extra.REPLACING"

    .line 354
    invoke-virtual {p2, p0, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1f

    goto/16 :goto_a9

    .line 358
    :cond_1f
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$sfgetsStatsdLock()Ljava/lang/Object;

    move-result-object p0

    monitor-enter p0

    .line 359
    :try_start_24
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$sfgetsStatsd()Landroid/os/IStatsd;

    move-result-object v1

    if-nez v1, :cond_37

    .line 360
    const-string p1, "StatsCompanionService"

    const-string p2, "Could not access statsd to inform it of an app update"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_24 .. :try_end_32} :catchall_33

    return-void

    :catchall_33
    move-exception v0

    move-object p1, v0

    goto/16 :goto_aa

    .line 364
    :cond_37
    :try_start_37
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_68

    .line 365
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    .line 366
    const-string v1, "android.intent.extra.UID"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 367
    const-string v1, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_a8

    .line 371
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p2

    .line 372
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$sfgetsStatsd()Landroid/os/IStatsd;

    move-result-object v0

    invoke-interface {v0, p2, p1}, Landroid/os/IStatsd;->informOnePackageRemoved(Ljava/lang/String;I)V

    goto :goto_a8

    :catch_65
    move-exception v0

    move-object p1, v0

    goto :goto_a1

    .line 375
    :cond_68
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 376
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 377
    const-string v1, "android.intent.extra.UID"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 378
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v3

    const/high16 p2, 0x8400000

    .line 379
    invoke-virtual {p1, v3, p2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p2

    .line 382
    invoke-static {p1, v3}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$smgetInstallerPackageName(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 385
    iget-object p1, p2, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-static {p1}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$smgetPackageCertificateHash(Landroid/content/pm/SigningInfo;)[B

    move-result-object v9

    .line 387
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$sfgetsStatsd()Landroid/os/IStatsd;

    move-result-object v2

    .line 390
    invoke-virtual {p2}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v5

    .line 391
    iget-object p1, p2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez p1, :cond_9c

    const-string p1, ""

    :cond_9c
    move-object v7, p1

    .line 387
    invoke-interface/range {v2 .. v9}, Landroid/os/IStatsd;->informOnePackage(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;[B)V
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_a0} :catch_65
    .catchall {:try_start_37 .. :try_end_a0} :catchall_33

    goto :goto_a8

    .line 396
    :goto_a1
    :try_start_a1
    const-string p2, "StatsCompanionService"

    const-string v0, "Failed to inform statsd of an app update"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    :cond_a8
    :goto_a8
    monitor-exit p0

    :goto_a9
    return-void

    :goto_aa
    monitor-exit p0
    :try_end_ab
    .catchall {:try_start_a1 .. :try_end_ab} :catchall_33

    throw p1
.end method
