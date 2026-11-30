.class public Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;
.super Ljava/lang/Object;
.source "SdkDexVerifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;,
        Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;
    }
.end annotation


# static fields
.field private static final DEFAULT_RULES:[Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

.field private static sSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;


# instance fields
.field private mApiAllowlistProvider:Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;

.field private mDexLoader:Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

.field private mPlatformApiAllowTries:Ljava/util/Map;

.field private mPlatformApiAllowlists:Ljava/util/Map;

.field private final mPlatformApiAllowlistsLock:Ljava/lang/Object;

.field private mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

.field private final mVerificationLock:Ljava/lang/Object;

.field private mVerificationTimes:Ljava/util/Map;


# direct methods
.method public static synthetic $r8$lambda$S7XH5yfEs8lPGlqDSNTwYI_s27o(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 323
    const-string v0, "*"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 p0, 0x0

    :cond_9
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPlatformApiAllowTries(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowTries:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPlatformApiAllowlistsLock(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowlistsLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlogVerificationTime(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->logVerificationTime(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 7

    .line 66
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->newBuilder()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v0

    const-string v1, "Landroid/*"

    invoke-virtual {v0, v1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setClassName(Ljava/lang/String;)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setAllow(Z)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    .line 67
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->newBuilder()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v2

    const-string v3, "Ljava/*"

    invoke-virtual {v2, v3}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setClassName(Ljava/lang/String;)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setAllow(Z)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object v2

    check-cast v2, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    .line 68
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->newBuilder()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v3

    const-string v4, "Lcom/google/android/*"

    invoke-virtual {v3, v4}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setClassName(Ljava/lang/String;)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setAllow(Z)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    .line 69
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->newBuilder()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v4

    const-string v5, "Lcom/android/*"

    invoke-virtual {v4, v5}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setClassName(Ljava/lang/String;)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setAllow(Z)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object v4

    check-cast v4, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    .line 70
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->newBuilder()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v5

    const-string v6, "Landroidx/*"

    invoke-virtual {v5, v6}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setClassName(Ljava/lang/String;)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v5

    invoke-virtual {v5, v1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;->setAllow(Z)Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    filled-new-array {v0, v2, v3, v4, v1}, [Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    move-result-object v0

    sput-object v0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->DEFAULT_RULES:[Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    return-void
.end method

.method constructor <init>(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;)V
    .registers 3

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowlistsLock:Ljava/lang/Object;

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mVerificationLock:Ljava/lang/Object;

    .line 82
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowTries:Ljava/util/Map;

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mVerificationTimes:Ljava/util/Map;

    .line 101
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;->getApiAllowlistProvider()Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mApiAllowlistProvider:Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;

    .line 102
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;->getDexLoader()Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mDexLoader:Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

    return-void
.end method

.method private buildAllowTrie(JLcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;)V
    .registers 10

    .line 349
    const-string v0, "SdkSandboxVerifier"

    if-nez p3, :cond_19

    .line 350
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "No allowlist found for targetSdk "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 354
    :cond_19
    invoke-direct {p0}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->getBaseRuleTrie()Lcom/android/server/sdksandbox/verifier/StringTrie;

    move-result-object v1

    .line 356
    invoke-virtual {p3}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->getAllowedApisList()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_25
    :goto_25
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_87

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    .line 357
    invoke-virtual {p0, v2}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->getApiTokens(Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6e

    .line 359
    invoke-virtual {v1, v2, v3}, Lcom/android/server/sdksandbox/verifier/StringTrie;->put(Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    if-eqz v3, :cond_25

    .line 360
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getAllow()Z

    move-result v4

    invoke-virtual {v2}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getAllow()Z

    move-result v5

    if-eq v4, v5, :cond_25

    .line 361
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Rule was replaced for class "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ". New rule value is: "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getAllow()Z

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 361
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    .line 369
    :cond_6e
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "API Rule was malformed for rule with class "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getClassName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 374
    :cond_87
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowTries:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private getBaseRuleTrie()Lcom/android/server/sdksandbox/verifier/StringTrie;
    .registers 5

    .line 378
    new-instance v0, Lcom/android/server/sdksandbox/verifier/StringTrie;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/verifier/StringTrie;-><init>()V

    const/4 v1, 0x0

    .line 379
    :goto_6
    sget-object v2, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->DEFAULT_RULES:[Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    array-length v3, v2

    if-ge v1, v3, :cond_17

    .line 380
    aget-object v2, v2, v1

    invoke-virtual {p0, v2}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->getApiTokens(Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;)[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/android/server/sdksandbox/verifier/StringTrie;->put(Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_17
    return-object v0
.end method

.method public static getInstance()Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;
    .registers 3

    .line 91
    const-class v0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    monitor-enter v0

    .line 92
    :try_start_3
    sget-object v1, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->sSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    if-nez v1, :cond_16

    .line 93
    new-instance v1, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    new-instance v2, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;

    invoke-direct {v2}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;-><init>()V

    invoke-direct {v1, v2}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;-><init>(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$Injector;)V

    sput-object v1, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->sSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    goto :goto_16

    :catchall_14
    move-exception v1

    goto :goto_1a

    .line 95
    :cond_16
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_14

    .line 96
    sget-object v0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->sSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    return-object v0

    .line 95
    :goto_1a
    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_14

    throw v1
.end method

.method private initAllowlist(J)V
    .registers 6

    .line 336
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowlistsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 337
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowlists:Ljava/util/Map;

    if-nez v1, :cond_12

    .line 338
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mApiAllowlistProvider:Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/verifier/ApiAllowlistProvider;->loadPlatformApiAllowlist()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowlists:Ljava/util/Map;

    goto :goto_12

    :catchall_10
    move-exception p0

    goto :goto_2f

    .line 341
    :cond_12
    :goto_12
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowTries:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    .line 342
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mPlatformApiAllowlists:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    invoke-direct {p0, p1, p2, v1}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->buildAllowTrie(JLcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;)V

    .line 344
    :cond_2d
    monitor-exit v0

    return-void

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_10

    throw p0
.end method

.method private logVerificationTime(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 211
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mVerificationLock:Ljava/lang/Object;

    monitor-enter v0

    .line 212
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mVerificationTimes:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 213
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_40

    .line 216
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mVerificationTimes:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 217
    const-string p0, "SdkSandboxVerifier"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Verification time (ms) for package "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    monitor-exit v0

    return-void

    :goto_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_3 .. :try_end_41} :catchall_d

    throw p0
.end method


# virtual methods
.method public dexVerificationEnabled()Z
    .registers 3

    .line 117
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 118
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->areRestrictionsEnforced()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    .line 119
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;->verifyDexFiles()Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    return v1
.end method

.method getApiTokens(Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;)[Ljava/lang/String;
    .registers 6

    .line 287
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 289
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "*"

    if-eqz v0, :cond_17

    .line 291
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 293
    :cond_17
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 294
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 297
    :goto_2c
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    .line 298
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getMethodName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_51

    .line 299
    :cond_3e
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    .line 301
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 304
    :cond_51
    :goto_51
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getParametersCount()I

    move-result v0

    if-eqz v0, :cond_5f

    .line 305
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getParametersList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_72

    .line 306
    :cond_5f
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_72

    .line 308
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 311
    :cond_72
    :goto_72
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getReturnType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_84

    .line 312
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getReturnType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_97

    .line 313
    :cond_84
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_97

    .line 315
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 319
    :cond_97
    :goto_97
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9f

    const/4 p0, 0x0

    return-object p0

    .line 323
    :cond_9f
    new-instance p1, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->replaceAll(Ljava/util/function/UnaryOperator;)V

    .line 325
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public setSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;)V
    .registers 2

    .line 110
    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    return-void
.end method

.method public startDexVerification(Ljava/lang/String;Ljava/lang/String;JLandroid/content/Context;Landroid/os/OutcomeReceiver;)V
    .registers 16

    .line 137
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 138
    iget-object v2, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mVerificationLock:Ljava/lang/Object;

    monitor-enter v2

    .line 139
    :try_start_7
    iget-object v3, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mVerificationTimes:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    monitor-exit v2
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_50

    .line 143
    :try_start_11
    invoke-direct {p0, p3, p4}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->initAllowlist(J)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_14} :catch_49

    .line 149
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 151
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_39

    .line 152
    new-instance p0, Ljava/io/FileNotFoundException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Apk to verify not found: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    invoke-interface {p6, p0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void

    .line 156
    :cond_39
    iget-object v1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->mDexLoader:Lcom/android/server/sdksandbox/verifier/SerialDexLoader;

    new-instance v2, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;

    move-object v3, p0

    move-object v8, p1

    move-object v7, p2

    move-wide v4, p3

    move-object v6, p6

    invoke-direct/range {v2 .. v8}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$1;-><init>(Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;JLandroid/os/OutcomeReceiver;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v7, p5, v2}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader;->queueApkToLoad(Ljava/io/File;Ljava/lang/String;Landroid/content/Context;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;)V

    return-void

    :catch_49
    move-exception v0

    move-object v6, p6

    move-object p0, v0

    .line 145
    invoke-interface {v6, p0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void

    :catchall_50
    move-exception v0

    move-object p0, v0

    .line 140
    :try_start_52
    monitor-exit v2
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_50

    throw p0
.end method

.method verifyDexSymbols(Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;Lcom/android/server/sdksandbox/verifier/StringTrie;)Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;
    .registers 7

    .line 227
    new-instance p0, Ljava/util/ArrayList;

    const/16 v0, 0x100

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 229
    :goto_d
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->getReferencedMethodCount()I

    move-result v2

    if-ge v1, v2, :cond_74

    .line 230
    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    .line 231
    invoke-virtual {p1, v1}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->getClassForMethodAtIndex(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 232
    invoke-virtual {p1, v1}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->getReferencedMethodAtIndex(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 234
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-virtual {p2, v2}, Lcom/android/server/sdksandbox/verifier/StringTrie;->retrieve([Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;

    if-eqz v2, :cond_71

    .line 235
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApi;->getAllow()Z

    move-result v2

    if-nez v2, :cond_71

    .line 236
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 237
    invoke-virtual {p1, v1}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->getClassForMethodAtIndex(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "->"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    invoke-virtual {p1, v1}, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->getReferencedMethodAtIndex(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 236
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_71
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 244
    :cond_74
    new-instance p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;

    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;-><init>(Ljava/util/List;)V

    return-object p0
.end method
