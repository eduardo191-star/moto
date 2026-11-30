.class public Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;
.super Ljava/lang/Object;
.source "ApiAllowlistProvider.java"


# instance fields
.field private mAllowlistResource:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const-string v0, "platform_api_allowlist_per_target_sdk_version_current.binarypb"

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;->mAllowlistResource:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;->mAllowlistResource:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public loadPlatformApiAllowlist()Ljava/util/Map;
    .registers 3

    .line 54
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;->mAllowlistResource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 59
    invoke-virtual {v0}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object p0

    .line 62
    invoke-static {p0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->parseFrom([B)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;

    move-result-object p0

    .line 64
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;->getAllowlistPerTargetSdk()Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 56
    :cond_21
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;->mAllowlistResource:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
