.class Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;
.super Ljava/lang/Object;
.source "FingerprintAuthenticator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->onServiceCallback(I[B[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;

.field final synthetic val$vuds:Lcom/fingerprints/extension/stream/VerifyUserDataStream;


# direct methods
.method constructor <init>(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;Lcom/fingerprints/extension/stream/VerifyUserDataStream;)V
    .registers 3
    .param p1, "this$0"    # Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;->this$0:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;

    iput-object p2, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;->val$vuds:Lcom/fingerprints/extension/stream/VerifyUserDataStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 44
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;->this$0:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;

    # getter for: Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mVerifyUserCallback:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;
    invoke-static {v0}, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->access$000(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;)Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 45
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;->this$0:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;

    # getter for: Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mVerifyUserCallback:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;
    invoke-static {v0}, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->access$000(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;)Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;

    move-result-object v1

    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;->val$vuds:Lcom/fingerprints/extension/stream/VerifyUserDataStream;

    iget v2, v0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->result:I

    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;->val$vuds:Lcom/fingerprints/extension/stream/VerifyUserDataStream;

    iget-wide v3, v0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->userId:J

    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;->val$vuds:Lcom/fingerprints/extension/stream/VerifyUserDataStream;

    iget-wide v5, v0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->entityId:J

    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$1;->val$vuds:Lcom/fingerprints/extension/stream/VerifyUserDataStream;

    iget-object v0, v0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->encapsulatedResult:Ljava/util/ArrayList;

    .line 46
    invoke-static {v0}, Lcom/fingerprints/extension/util/ArrayUtils;->toByteArray(Ljava/util/ArrayList;)[B

    move-result-object v7

    .line 45
    invoke-interface/range {v1 .. v7}, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;->onResult(IJJ[B)V

    .line 48
    :cond_25
    return-void
.end method
