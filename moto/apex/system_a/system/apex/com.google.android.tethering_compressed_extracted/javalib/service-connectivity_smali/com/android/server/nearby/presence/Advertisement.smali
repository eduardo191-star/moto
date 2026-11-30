.class public abstract Lcom/android/server/nearby/presence/Advertisement;
.super Ljava/lang/Object;
.source "Advertisement.java"


# instance fields
.field mActions:Ljava/util/List;

.field mIdentity:[B

.field mIdentityType:I

.field mLength:I

.field mSalt:[B

.field mVersion:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 29
    iput v0, p0, Lcom/android/server/nearby/presence/Advertisement;->mVersion:I

    return-void
.end method


# virtual methods
.method public getActions()Ljava/util/List;
    .registers 2

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/nearby/presence/Advertisement;->mActions:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getIdentity()[B
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/server/nearby/presence/Advertisement;->mIdentity:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public getIdentityType()I
    .registers 1

    .line 57
    iget p0, p0, Lcom/android/server/nearby/presence/Advertisement;->mIdentityType:I

    return p0
.end method

.method public getLength()I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/server/nearby/presence/Advertisement;->mLength:I

    return p0
.end method

.method public getSalt()[B
    .registers 1

    .line 67
    iget-object p0, p0, Lcom/android/server/nearby/presence/Advertisement;->mSalt:[B

    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public getVersion()I
    .registers 1

    .line 51
    iget p0, p0, Lcom/android/server/nearby/presence/Advertisement;->mVersion:I

    return p0
.end method

.method public abstract toBytes()[B
.end method
