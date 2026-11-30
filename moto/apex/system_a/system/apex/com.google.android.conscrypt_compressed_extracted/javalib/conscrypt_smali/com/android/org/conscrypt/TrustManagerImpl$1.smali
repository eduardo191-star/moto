.class Lcom/android/org/conscrypt/TrustManagerImpl$1;
.super Ljava/lang/Object;
.source "TrustManagerImpl.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/org/conscrypt/TrustManagerImpl;-><init>(Ljava/security/KeyStore;Lcom/android/org/conscrypt/CertPinManager;Lcom/android/org/conscrypt/ConscryptCertStore;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lcom/android/org/conscrypt/NetworkSecurityPolicy;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/org/conscrypt/TrustManagerImpl;


# direct methods
.method constructor blacklist <init>(Lcom/android/org/conscrypt/TrustManagerImpl;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/org/conscrypt/TrustManagerImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 216
    iput-object p1, p0, Lcom/android/org/conscrypt/TrustManagerImpl$1;->this$0:Lcom/android/org/conscrypt/TrustManagerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist get()Lcom/android/org/conscrypt/NetworkSecurityPolicy;
    .registers 2

    .line 219
    iget-object v0, p0, Lcom/android/org/conscrypt/TrustManagerImpl$1;->this$0:Lcom/android/org/conscrypt/TrustManagerImpl;

    invoke-static {v0}, Lcom/android/org/conscrypt/TrustManagerImpl;->-$$Nest$fgetpolicy(Lcom/android/org/conscrypt/TrustManagerImpl;)Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api get()Ljava/lang/Object;
    .registers 2

    .line 216
    invoke-virtual {p0}, Lcom/android/org/conscrypt/TrustManagerImpl$1;->get()Lcom/android/org/conscrypt/NetworkSecurityPolicy;

    move-result-object v0

    return-object v0
.end method
