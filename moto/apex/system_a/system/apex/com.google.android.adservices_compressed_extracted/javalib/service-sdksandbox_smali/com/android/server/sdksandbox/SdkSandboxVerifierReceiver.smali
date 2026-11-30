.class public Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SdkSandboxVerifierReceiver.java"


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;


# direct methods
.method public static synthetic $r8$lambda$Lgo4idSAesiRA8aXOoU4BeAZ69Y(Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;Ljava/lang/String;Landroid/content/pm/PackageInfo;ILandroid/content/Context;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->lambda$verifySdkHandler$0(Ljava/lang/String;Landroid/content/pm/PackageInfo;ILandroid/content/Context;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 47
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 48
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DexVerifierHandlerThread"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 50
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 51
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private synthetic lambda$verifySdkHandler$0(Ljava/lang/String;Landroid/content/pm/PackageInfo;ILandroid/content/Context;)V
    .registers 12

    .line 101
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    iget-object v2, p2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    int-to-long v3, p3

    new-instance v6, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$1;

    invoke-direct {v6, p0}, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$1;-><init>(Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;)V

    move-object v1, p1

    move-object v5, p4

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->startDexVerification(Ljava/lang/String;Ljava/lang/String;JLandroid/content/Context;Landroid/os/OutcomeReceiver;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    .line 56
    const-string v0, "android.intent.action.PACKAGE_NEEDS_VERIFICATION"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 60
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received sdk sandbox verification intent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SdkSandboxVerifier"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Extras "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->verifySdkHandler(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Handler;)V

    return-void
.end method

.method verifySdkHandler(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Handler;)V
    .registers 16

    .line 68
    const-string v0, "android.content.pm.extra.VERIFICATION_ID"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 70
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    if-nez v2, :cond_11

    .line 71
    invoke-static {}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->getInstance()Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    .line 74
    :cond_11
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    invoke-virtual {v2}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->dexVerificationEnabled()Z

    move-result v2

    const/4 v3, 0x1

    const-string v4, "SdkSandboxVerifier"

    if-nez v2, :cond_29

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 76
    invoke-virtual {p0, v0, v3}, Landroid/content/pm/PackageManager;->verifyPendingInstall(II)V

    .line 77
    const-string p0, "Restrictions disabled. Sent VERIFICATION_ALLOW"

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 81
    :cond_29
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    const/4 v5, 0x0

    if-eqz v2, :cond_3a

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p2

    move-object v8, p2

    goto :goto_3b

    :cond_3a
    move-object v8, v5

    :goto_3b
    if-eqz v8, :cond_46

    .line 85
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const/4 v2, 0x0

    invoke-virtual {p2, v8, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    :cond_46
    move-object v9, v5

    if-nez v9, :cond_56

    .line 89
    const-string p0, "Package data to verify was absent or invalid."

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 91
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->verifyPendingInstall(II)V

    return-void

    .line 96
    :cond_56
    iget-object p2, v9, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz p2, :cond_5e

    .line 97
    iget p2, p2, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    :goto_5c
    move v10, p2

    goto :goto_61

    .line 98
    :cond_5e
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    goto :goto_5c

    .line 99
    :goto_61
    new-instance v6, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;

    move-object v7, p0

    move-object v11, p1

    invoke-direct/range {v6 .. v11}, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;Ljava/lang/String;Landroid/content/pm/PackageInfo;ILandroid/content/Context;)V

    invoke-virtual {p3, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 118
    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 119
    invoke-virtual {p0, v0, v3}, Landroid/content/pm/PackageManager;->verifyPendingInstall(II)V

    .line 120
    const-string p0, "Sent VERIFICATION_ALLOW"

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
