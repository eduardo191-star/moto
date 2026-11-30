.class public Lcom/android/server/net/ct/CertificateTransparencyJob;
.super Landroid/content/BroadcastReceiver;
.source "CertificateTransparencyJob.java"


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mCertificateTransparencyDownloader:Lcom/android/server/net/ct/CertificateTransparencyDownloader;

.field private final mCompatVersions:Ljava/util/Collection;

.field private final mContext:Landroid/content/Context;

.field private mDependenciesReady:Z

.field private final mPendingIntent:Landroid/app/PendingIntent;

.field private mScheduled:Z

.field private final mSignatureVerifier:Lcom/android/server/net/ct/SignatureVerifier;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/net/ct/CertificateTransparencyDownloader;Lcom/android/server/net/ct/SignatureVerifier;Ljava/util/Collection;)V
    .registers 6

    .line 54
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mScheduled:Z

    .line 47
    iput-boolean v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mDependenciesReady:Z

    .line 55
    iput-object p1, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mContext:Landroid/content/Context;

    .line 56
    iput-object p2, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mCertificateTransparencyDownloader:Lcom/android/server/net/ct/CertificateTransparencyDownloader;

    .line 57
    iput-object p3, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mSignatureVerifier:Lcom/android/server/net/ct/SignatureVerifier;

    .line 58
    iput-object p4, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mCompatVersions:Ljava/util/Collection;

    .line 60
    const-class p2, Landroid/app/AlarmManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/AlarmManager;

    iput-object p2, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mAlarmManager:Landroid/app/AlarmManager;

    .line 61
    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.UPDATE_CT_LOGS"

    invoke-direct {p2, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 p3, 0x4000000

    .line 62
    invoke-static {p1, v0, p2, p3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mPendingIntent:Landroid/app/PendingIntent;

    return-void
.end method

.method private startDependencies()V
    .registers 4

    .line 132
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mSignatureVerifier:Lcom/android/server/net/ct/SignatureVerifier;

    invoke-virtual {v0}, Lcom/android/server/net/ct/SignatureVerifier;->loadAllowedKeys()V

    .line 133
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mCertificateTransparencyDownloader:Lcom/android/server/net/ct/CertificateTransparencyDownloader;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x2

    invoke-virtual {v0, p0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private stopDependencies()V
    .registers 3

    .line 144
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mCertificateTransparencyDownloader:Lcom/android/server/net/ct/CertificateTransparencyDownloader;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 145
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mSignatureVerifier:Lcom/android/server/net/ct/SignatureVerifier;

    invoke-virtual {p0}, Lcom/android/server/net/ct/SignatureVerifier;->clearAllowedKeys()V

    return-void
.end method


# virtual methods
.method cancel()V
    .registers 3

    .line 90
    iget-boolean v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mScheduled:Z

    if-eqz v0, :cond_10

    .line 91
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 92
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mPendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    :cond_10
    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mScheduled:Z

    .line 96
    iget-boolean v1, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mDependenciesReady:Z

    if-eqz v1, :cond_1a

    .line 97
    invoke-direct {p0}, Lcom/android/server/net/ct/CertificateTransparencyJob;->stopDependencies()V

    .line 99
    :cond_1a
    iput-boolean v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mDependenciesReady:Z

    .line 101
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mCompatVersions:Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_22
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/net/ct/CompatibilityVersion;

    .line 102
    invoke-virtual {v0}, Lcom/android/server/net/ct/CompatibilityVersion;->delete()V

    goto :goto_22

    :cond_32
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    .line 112
    const-string p1, "android.intent.action.UPDATE_CT_LOGS"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "CertificateTransparencyJob"

    if-nez p1, :cond_20

    .line 113
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Received unexpected broadcast with action "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 119
    :cond_20
    iget-boolean p1, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mDependenciesReady:Z

    if-nez p1, :cond_2a

    .line 120
    invoke-direct {p0}, Lcom/android/server/net/ct/CertificateTransparencyJob;->startDependencies()V

    const/4 p1, 0x1

    .line 121
    iput-boolean p1, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mDependenciesReady:Z

    .line 124
    :cond_2a
    iget-object p0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mCertificateTransparencyDownloader:Lcom/android/server/net/ct/CertificateTransparencyDownloader;

    invoke-virtual {p0}, Lcom/android/server/net/ct/CertificateTransparencyDownloader;->startPublicKeyDownload()J

    move-result-wide p0

    const-wide/16 v1, -0x1

    cmp-long p0, p0, v1

    if-nez p0, :cond_3b

    .line 125
    const-string p0, "Public key download not started."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3b
    return-void
.end method

.method schedule()V
    .registers 11

    .line 70
    iget-boolean v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mScheduled:Z

    if-nez v0, :cond_20

    .line 71
    iget-object v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.UPDATE_CT_LOGS"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x2

    invoke-virtual {v0, p0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 75
    iget-object v3, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mAlarmManager:Landroid/app/AlarmManager;

    .line 78
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    const-wide/32 v7, 0x5265c00

    iget-object v9, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mPendingIntent:Landroid/app/PendingIntent;

    const/4 v4, 0x3

    .line 75
    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->setInexactRepeating(IJJLandroid/app/PendingIntent;)V

    :cond_20
    const/4 v0, 0x1

    .line 82
    iput-boolean v0, p0, Lcom/android/server/net/ct/CertificateTransparencyJob;->mScheduled:Z

    return-void
.end method
