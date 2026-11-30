.class public Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;
.super Ljava/lang/Object;
.source "ServiceProfileData.java"


# instance fields
.field private mAdfStatus:I

.field private mSecureBlob:Ljava/util/Optional;

.field private mServiceAdfOid:Ljava/util/Optional;

.field private mServiceAppletId:I

.field public final packageName:Ljava/lang/String;

.field public final serviceID:I

.field public final serviceInstanceID:Ljava/util/UUID;

.field public final uid:I


# direct methods
.method public constructor <init>(Ljava/util/UUID;ILjava/lang/String;I)V
    .registers 6

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 70
    iput v0, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mAdfStatus:I

    .line 74
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mServiceAdfOid:Ljava/util/Optional;

    .line 79
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mSecureBlob:Ljava/util/Optional;

    .line 87
    iput-object p1, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->serviceInstanceID:Ljava/util/UUID;

    .line 88
    iput p2, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->uid:I

    .line 89
    iput-object p3, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->packageName:Ljava/lang/String;

    .line 90
    iput p4, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->serviceID:I

    return-void
.end method


# virtual methods
.method public getAdfStatus()I
    .registers 1

    .line 122
    iget p0, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mAdfStatus:I

    return p0
.end method

.method public getSecureBlob()Ljava/util/Optional;
    .registers 1

    .line 110
    iget-object p0, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mSecureBlob:Ljava/util/Optional;

    return-object p0
.end method

.method public getServiceAdfOid()Ljava/util/Optional;
    .registers 1

    .line 114
    iget-object p0, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mServiceAdfOid:Ljava/util/Optional;

    return-object p0
.end method

.method public getServiceAppletId()I
    .registers 1

    .line 102
    iget p0, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mServiceAppletId:I

    return p0
.end method

.method public setAdfStatus(I)V
    .registers 2

    .line 118
    iput p1, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mAdfStatus:I

    return-void
.end method

.method public setSecureBlob([B)V
    .registers 2

    .line 106
    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mSecureBlob:Ljava/util/Optional;

    return-void
.end method

.method public setServiceAdfOid(Lcom/android/server/uwb/util/ObjectIdentifier;)V
    .registers 2

    .line 98
    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mServiceAdfOid:Ljava/util/Optional;

    return-void
.end method

.method public setServiceAppletId(I)V
    .registers 2

    .line 94
    iput p1, p0, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->mServiceAppletId:I

    return-void
.end method
