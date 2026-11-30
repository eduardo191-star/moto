.class Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;
.super Ljava/lang/Object;
.source "SdkDexVerifier.java"

# interfaces
.implements Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->startDexVerification(Ljava/lang/String;Ljava/lang/String;JLandroid/content/Context;Landroid/os/OutcomeReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mLastDexResult:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;

.field final synthetic this$0:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

.field final synthetic val$callback:Landroid/os/OutcomeReceiver;

.field final synthetic val$packagename:Ljava/lang/String;

.field final synthetic val$sdkPath:Ljava/lang/String;

.field final synthetic val$targetSdkVersion:J


# direct methods
.method constructor <init>(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;JLandroid/os/OutcomeReceiver;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 160
    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->this$0:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    iput-wide p2, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$targetSdkVersion:J

    iput-object p4, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$callback:Landroid/os/OutcomeReceiver;

    iput-object p5, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$packagename:Ljava/lang/String;

    iput-object p6, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$sdkPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVerificationCompleteForPackage(Z)V
    .registers 4

    .line 191
    const-string v0, "SdkSandboxVerifier"

    if-eqz p1, :cond_1b

    .line 192
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$packagename:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " verified."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_31

    .line 194
    :cond_1b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$packagename:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " rejected"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    :goto_31
    iget-object p1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->this$0:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$packagename:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$sdkPath:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->-$$Nest$mlogVerificationTime(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    iget-object p1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$callback:Landroid/os/OutcomeReceiver;

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->mLastDexResult:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;

    invoke-interface {p1, p0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method public onVerificationErrorForPackage(Ljava/lang/Exception;)V
    .registers 5

    .line 204
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->this$0:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$packagename:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$sdkPath:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->-$$Nest$mlogVerificationTime(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$callback:Landroid/os/OutcomeReceiver;

    invoke-interface {p0, p1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public verify(Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;)Z
    .registers 6

    .line 168
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->this$0:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    invoke-static {v0}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->-$$Nest$fgetmPlatformApiAllowlistsLock(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 169
    :try_start_7
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->this$0:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    invoke-static {v1}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->-$$Nest$fgetmPlatformApiAllowTries(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;)Ljava/util/Map;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$targetSdkVersion:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/verifier/StringTrie;

    .line 170
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_55

    .line 173
    :try_start_1a
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->this$0:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    .line 174
    invoke-virtual {v0, p1, v1}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->verifyDexSymbols(Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;Lcom/android/server/sdksandbox/verifier/StringTrie;)Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;

    move-result-object v0

    .line 175
    const-string v1, "SdkSandboxVerifier"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Verification result for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;->hasPassed()Z

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 175
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->mLastDexResult:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;

    .line 182
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;->hasPassed()Z

    move-result p0
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_4c} :catch_4d

    return p0

    :catch_4d
    move-exception p1

    .line 184
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;->val$callback:Landroid/os/OutcomeReceiver;

    invoke-interface {p0, p1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0

    :catchall_55
    move-exception p0

    .line 170
    :try_start_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_55

    throw p0
.end method
