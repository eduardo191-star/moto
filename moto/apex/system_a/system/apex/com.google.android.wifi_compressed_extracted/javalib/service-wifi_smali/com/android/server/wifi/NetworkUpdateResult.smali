.class public Lcom/android/server/wifi/NetworkUpdateResult;
.super Ljava/lang/Object;
.source "NetworkUpdateResult.java"


# instance fields
.field private final mCredentialChanged:Z

.field private final mIpChanged:Z

.field private final mIsNewNetwork:Z

.field private final mNetId:I

.field private final mProxyChanged:Z

.field private final mStatusCode:I


# direct methods
.method public constructor <init>(I)V
    .registers 10

    const/4 v0, -0x1

    if-eq p1, v0, :cond_6

    const/4 v0, 0x0

    :goto_4
    move v3, v0

    goto :goto_8

    :cond_6
    const/4 v0, 0x4

    goto :goto_4

    :goto_8
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    .line 39
    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(IIZZZZ)V

    return-void
.end method

.method public constructor <init>(II)V
    .registers 10

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    .line 44
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(IIZZZZ)V

    return-void
.end method

.method public constructor <init>(IIZZZZ)V
    .registers 7

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput p1, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mNetId:I

    .line 55
    iput p2, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mStatusCode:I

    .line 56
    iput-boolean p3, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIpChanged:Z

    .line 57
    iput-boolean p4, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mProxyChanged:Z

    .line 58
    iput-boolean p5, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mCredentialChanged:Z

    .line 59
    iput-boolean p6, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIsNewNetwork:Z

    return-void
.end method

.method public static makeFailed()Lcom/android/server/wifi/NetworkUpdateResult;
    .registers 2

    .line 64
    new-instance v0, Lcom/android/server/wifi/NetworkUpdateResult;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_33

    .line 100
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_33

    .line 101
    :cond_12
    check-cast p1, Lcom/android/server/wifi/NetworkUpdateResult;

    .line 102
    iget v2, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mNetId:I

    iget v3, p1, Lcom/android/server/wifi/NetworkUpdateResult;->mNetId:I

    if-ne v2, v3, :cond_33

    iget-boolean v2, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIpChanged:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/NetworkUpdateResult;->mIpChanged:Z

    if-ne v2, v3, :cond_33

    iget-boolean v2, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mProxyChanged:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/NetworkUpdateResult;->mProxyChanged:Z

    if-ne v2, v3, :cond_33

    iget-boolean v2, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mCredentialChanged:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/NetworkUpdateResult;->mCredentialChanged:Z

    if-ne v2, v3, :cond_33

    iget-boolean p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIsNewNetwork:Z

    iget-boolean p1, p1, Lcom/android/server/wifi/NetworkUpdateResult;->mIsNewNetwork:Z

    if-ne p0, p1, :cond_33

    return v0

    :cond_33
    :goto_33
    return v1
.end method

.method public getNetworkId()I
    .registers 1

    .line 69
    iget p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mNetId:I

    return p0
.end method

.method public getStatusCode()I
    .registers 1

    .line 94
    iget p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mStatusCode:I

    return p0
.end method

.method public hasCredentialChanged()Z
    .registers 1

    .line 81
    iget-boolean p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mCredentialChanged:Z

    return p0
.end method

.method public hasIpChanged()Z
    .registers 1

    .line 73
    iget-boolean p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIpChanged:Z

    return p0
.end method

.method public hasProxyChanged()Z
    .registers 1

    .line 77
    iget-boolean p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mProxyChanged:Z

    return p0
.end method

.method public hashCode()I
    .registers 5

    .line 111
    iget v0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mNetId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIpChanged:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mProxyChanged:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mCredentialChanged:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-boolean p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIsNewNetwork:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isNewNetwork()Z
    .registers 1

    .line 85
    iget-boolean p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIsNewNetwork:Z

    return p0
.end method

.method public isSuccess()Z
    .registers 1

    .line 90
    iget p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mStatusCode:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkUpdateResult{mNetId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mNetId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mIpChanged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIpChanged:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mProxyChanged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mProxyChanged:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mCredentialChanged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mCredentialChanged:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsNewNetwork="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/NetworkUpdateResult;->mIsNewNetwork:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
