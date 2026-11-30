.class public Lcom/android/server/uwb/UwbDiagnostics;
.super Ljava/lang/Object;
.source "UwbDiagnostics.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mLastBugReportTimeMs:J

.field private final mSystemBuildProperties:Lcom/android/server/uwb/SystemBuildProperties;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/SystemBuildProperties;)V
    .registers 4

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/android/server/uwb/UwbDiagnostics;->mContext:Landroid/content/Context;

    .line 38
    iput-object p3, p0, Lcom/android/server/uwb/UwbDiagnostics;->mSystemBuildProperties:Lcom/android/server/uwb/SystemBuildProperties;

    .line 39
    iput-object p2, p0, Lcom/android/server/uwb/UwbDiagnostics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private takeBugreportThroughBetterBug(Ljava/lang/String;)Z
    .registers 10

    .line 65
    const-string v0, "Error taking bugreport: "

    const-string v1, "Taking the bugreport through betterBug: "

    new-instance v2, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;

    invoke-direct {v2, p0}, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;-><init>(Lcom/android/server/uwb/UwbDiagnostics;)V

    .line 67
    invoke-virtual {v2, p1}, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->setIssueTitle(Ljava/lang/String;)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;

    move-result-object v2

    .line 68
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->setHappenedTimestamp(J)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;

    move-result-object v2

    .line 69
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->build()Landroid/content/Intent;

    move-result-object v2

    .line 70
    iget-object v3, p0, Lcom/android/server/uwb/UwbDiagnostics;->mContext:Landroid/content/Context;

    .line 71
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 72
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    .line 73
    const-string v5, "UwbDiagnostics"

    if-eqz v3, :cond_3e

    .line 74
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "intent is unsafe and skip bugreport from betterBug: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 78
    :cond_3e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6

    const/high16 v3, 0x10000000

    .line 80
    :try_start_44
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 81
    iget-object v3, p0, Lcom/android/server/uwb/UwbDiagnostics;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 82
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    iget-object p1, p0, Lcom/android/server/uwb/UwbDiagnostics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/uwb/UwbDiagnostics;->mLastBugReportTimeMs:J
    :try_end_63
    .catch Ljava/lang/RuntimeException; {:try_start_44 .. :try_end_63} :catch_6a
    .catchall {:try_start_44 .. :try_end_63} :catchall_68

    .line 89
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_68
    move-exception p0

    goto :goto_7e

    :catch_6a
    move-exception p0

    .line 86
    :try_start_6b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7a
    .catchall {:try_start_6b .. :try_end_7a} :catchall_68

    .line 89
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v4

    :goto_7e
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 90
    throw p0
.end method

.method private takeBugreportThroughBugreportManager(Ljava/lang/String;)Z
    .registers 7

    .line 94
    const-string v0, "UwbDiagnostics"

    const-string v1, "Taking the bugreport through bugreportManager: "

    iget-object v2, p0, Lcom/android/server/uwb/UwbDiagnostics;->mContext:Landroid/content/Context;

    const-class v3, Landroid/os/BugreportManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/BugreportManager;

    .line 95
    new-instance v3, Landroid/os/BugreportParams;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Landroid/os/BugreportParams;-><init>(I)V

    .line 97
    :try_start_14
    invoke-virtual {v2, v3, p1, p1}, Landroid/os/BugreportManager;->requestBugreport(Landroid/os/BugreportParams;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 98
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    iget-object p1, p0, Lcom/android/server/uwb/UwbDiagnostics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/uwb/UwbDiagnostics;->mLastBugReportTimeMs:J
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_2e} :catch_30

    const/4 p0, 0x1

    return p0

    :catch_30
    move-exception p0

    .line 102
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Error taking bugreport: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4
.end method


# virtual methods
.method public takeBugReport(Ljava/lang/String;)V
    .registers 8

    .line 46
    iget-object v0, p0, Lcom/android/server/uwb/UwbDiagnostics;->mSystemBuildProperties:Lcom/android/server/uwb/SystemBuildProperties;

    invoke-virtual {v0}, Lcom/android/server/uwb/SystemBuildProperties;->isUserdebugBuild()Z

    move-result v0

    const-string v1, "UwbDiagnostics"

    if-nez v0, :cond_10

    .line 47
    const-string p0, "Skip bugreport because it can be triggered only in userDebug build"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 50
    :cond_10
    iget-object v0, p0, Lcom/android/server/uwb/UwbDiagnostics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v2

    .line 51
    iget-wide v4, p0, Lcom/android/server/uwb/UwbDiagnostics;->mLastBugReportTimeMs:J

    sub-long/2addr v2, v4

    .line 52
    iget-object v0, p0, Lcom/android/server/uwb/UwbDiagnostics;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 53
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->getBugReportMinIntervalMs()I

    move-result v0

    int-to-long v4, v0

    cmp-long v0, v2, v4

    if-gez v0, :cond_42

    iget-wide v2, p0, Lcom/android/server/uwb/UwbDiagnostics;->mLastBugReportTimeMs:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_42

    .line 55
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Bugreport was filed recently, Skip "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 59
    :cond_42
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbDiagnostics;->takeBugreportThroughBetterBug(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4b

    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbDiagnostics;->takeBugreportThroughBugreportManager(Ljava/lang/String;)Z

    :cond_4b
    return-void
.end method
