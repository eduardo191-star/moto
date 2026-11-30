.class Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$1;
.super Ljava/lang/Object;
.source "SdkSandboxVerifierReceiver.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;->verifySdkHandler(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver;)V
    .registers 2

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/Exception;)V
    .registers 3

    .line 112
    const-string p0, "SdkSandboxVerifier"

    const-string v0, "Error at SdkSandboxVerifierReceiver"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .registers 2

    .line 106
    check-cast p1, Ljava/lang/Exception;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$1;->onError(Ljava/lang/Exception;)V

    return-void
.end method

.method public onResult(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;)V
    .registers 2

    .line 0
    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .registers 2

    .line 106
    check-cast p1, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxVerifierReceiver$1;->onResult(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;)V

    return-void
.end method
