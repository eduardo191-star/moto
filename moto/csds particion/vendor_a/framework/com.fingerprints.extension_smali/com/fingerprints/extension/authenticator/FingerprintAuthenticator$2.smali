.class Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$2;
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

.field final synthetic val$helpCode:I


# direct methods
.method constructor <init>(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;I)V
    .registers 3
    .param p1, "this$0"    # Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 54
    iput-object p1, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$2;->this$0:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;

    iput p2, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$2;->val$helpCode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$2;->this$0:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;

    # getter for: Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mVerifyUserCallback:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;
    invoke-static {v0}, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->access$000(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;)Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 58
    iget-object v0, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$2;->this$0:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;

    # getter for: Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->mVerifyUserCallback:Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;
    invoke-static {v0}, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;->access$000(Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator;)Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$2;->val$helpCode:I

    invoke-interface {v0, v1}, Lcom/fingerprints/extension/authenticator/FingerprintAuthenticator$VerifyUserCallback;->onHelp(I)V

    .line 60
    :cond_13
    return-void
.end method
