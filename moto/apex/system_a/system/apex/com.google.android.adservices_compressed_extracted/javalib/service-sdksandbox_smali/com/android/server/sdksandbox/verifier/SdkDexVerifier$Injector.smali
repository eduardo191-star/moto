.class Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;
.super Ljava/lang/Object;
.source "SdkDexVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Injector"
.end annotation


# instance fields
.field private mAllowlistProvider:Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;

.field private mDexLoader:Lcom/android/server/sdksandbox/verifier/SerialDexLoader;


# direct methods
.method constructor <init>()V
    .registers 5

    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 411
    new-instance v0, Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;->mAllowlistProvider:Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;

    .line 412
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DexParsingThread"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 414
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 415
    new-instance v1, Lcom/android/server/sdksandbox/verifier/DexParserImpl;

    invoke-direct {v1}, Lcom/android/server/sdksandbox/verifier/DexParserImpl;-><init>()V

    .line 416
    new-instance v2, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

    new-instance v3, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v2, v1, v3}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;-><init>(Lcom/android/server/sdksandbox/verifier/DexParser;Landroid/os/Handler;)V

    iput-object v2, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;->mDexLoader:Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

    return-void
.end method


# virtual methods
.method getApiAllowlistProvider()Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;
    .registers 1

    .line 425
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;->mAllowlistProvider:Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;

    return-object p0
.end method

.method getDexLoader()Lcom/android/server/sdksandbox/verifier/SerialDexLoader;
    .registers 1

    .line 429
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;->mDexLoader:Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

    return-object p0
.end method
