.class public Lcom/fingerprints/extension/navigation/FingerprintNavigation;
.super Ljava/lang/Object;
.source "FingerprintNavigation.java"

# interfaces
.implements Lcom/fingerprints/extension/IFpcExtServiceCallback;


# static fields
.field public static key:Ljava/lang/String;


# instance fields
.field private mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    const-string v0, "Navigation"

    sput-object v0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->key:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 23
    const-string v1, "FingerprintNavigation"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 24
    invoke-static {}, Lcom/fingerprints/extension/FpcExtService;->getInstance()Lcom/fingerprints/extension/FpcExtService;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 25
    sget-object v2, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->key:Ljava/lang/String;

    invoke-virtual {v0, v2, p0}, Lcom/fingerprints/extension/FpcExtService;->setCallback(Ljava/lang/String;Lcom/fingerprints/extension/IFpcExtServiceCallback;)V

    .line 26
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 27
    return-void
.end method


# virtual methods
.method public getNavigationConfig()Lcom/fingerprints/extension/navigation/NavigationConfig;
    .registers 6

    .line 40
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "getNavigationConfig"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 41
    new-instance v0, Lcom/fingerprints/extension/navigation/NavigationConfig;

    invoke-direct {v0}, Lcom/fingerprints/extension/navigation/NavigationConfig;-><init>()V

    .line 43
    .local v0, "navigationConfig":Lcom/fingerprints/extension/navigation/NavigationConfig;
    iget-object v2, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v2, :cond_29

    .line 44
    const/16 v3, 0xca

    invoke-virtual {v0}, Lcom/fingerprints/extension/navigation/NavigationConfig;->getStream()[B

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 45
    invoke-virtual {v0}, Lcom/fingerprints/extension/navigation/NavigationConfig;->getStream()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/navigation/NavigationConfig;->streamTo([B)I

    .line 46
    iget-object v2, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0}, Lcom/fingerprints/extension/navigation/NavigationConfig;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 48
    :cond_29
    iget-object v2, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v2, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 49
    return-object v0
.end method

.method public isEnabled()Z
    .registers 7

    .line 62
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "isEnabled"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 63
    const/4 v0, 0x0

    .line 64
    .local v0, "enabled":Z
    const/4 v2, 0x1

    new-array v3, v2, [B

    .line 66
    .local v3, "enableInfo":[B
    iget-object v4, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v4, :cond_14

    .line 67
    const/16 v5, 0xcc

    invoke-virtual {v4, v5, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 69
    :cond_14
    const/4 v4, 0x0

    aget-byte v5, v3, v4

    if-eqz v5, :cond_1a

    goto :goto_1b

    :cond_1a
    move v2, v4

    :goto_1b
    move v0, v2

    .line 71
    iget-object v2, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v2, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 72
    return v0
.end method

.method public onServiceCallback(I[B[B)V
    .registers 4
    .param p1, "requestId"    # I
    .param p2, "result1"    # [B
    .param p3, "result2"    # [B

    .line 78
    return-void
.end method

.method public onServiceDied()V
    .registers 3

    .line 82
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "onServiceDied"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 83
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 84
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 85
    return-void
.end method

.method public setNavigation(Z)V
    .registers 6
    .param p1, "enabled"    # Z

    .line 30
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "setNavigation"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 31
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "enabled = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 32
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_2c

    .line 33
    const/16 v2, 0xc9

    invoke-static {p1}, Lcom/fingerprints/extension/util/BytesUtil;->boolToBytes(Z)[B

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 36
    :cond_2c
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 37
    return-void
.end method

.method public setNavigationConfig(Lcom/fingerprints/extension/navigation/NavigationConfig;)V
    .registers 6
    .param p1, "navigationConfig"    # Lcom/fingerprints/extension/navigation/NavigationConfig;

    .line 53
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "setNavigationConfig"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 54
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p1}, Lcom/fingerprints/extension/navigation/NavigationConfig;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 55
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_1d

    .line 56
    const/16 v2, 0xcb

    invoke-virtual {p1}, Lcom/fingerprints/extension/navigation/NavigationConfig;->toStream()[B

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 58
    :cond_1d
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/FingerprintNavigation;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 59
    return-void
.end method
