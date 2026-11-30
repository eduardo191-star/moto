.class public Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;
.super Ljava/lang/Object;
.source "RangingSessionController.java"


# instance fields
.field public final mAttributionSource:Landroid/content/AttributionSource;

.field public final mChipId:Ljava/lang/String;

.field public final mContext:Landroid/content/Context;

.field public final mDestAddressList:Ljava/util/List;

.field private mDeviceAddress:Landroid/uwb/UwbAddress;

.field public mRangingCallbacks:Landroid/uwb/IUwbRangingCallbacks;

.field public mServiceProfileInfo:Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

.field public mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

.field public final mSessionHandle:Landroid/uwb/SessionHandle;

.field private mSessionId:I

.field public mSessionKey:Ljava/util/Optional;

.field private mSharedSessionKeyInfo:Ljava/util/Optional;

.field public mSubSessionKey:Ljava/util/Optional;

.field public final service_instance_id:Ljava/util/UUID;

.field public subSessionId:Ljava/util/Optional;


# direct methods
.method public constructor <init>(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;Landroid/content/Context;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V
    .registers 8

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 221
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSharedSessionKeyInfo:Ljava/util/Optional;

    .line 222
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSubSessionKey:Ljava/util/Optional;

    .line 223
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionKey:Ljava/util/Optional;

    .line 230
    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mAttributionSource:Landroid/content/AttributionSource;

    .line 231
    iput-object p2, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionHandle:Landroid/uwb/SessionHandle;

    .line 232
    iget-object p1, p3, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->serviceInstanceID:Ljava/util/UUID;

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->service_instance_id:Ljava/util/UUID;

    .line 233
    iput-object p3, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mServiceProfileInfo:Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    .line 234
    iput-object p4, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mContext:Landroid/content/Context;

    .line 235
    iput-object p5, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mRangingCallbacks:Landroid/uwb/IUwbRangingCallbacks;

    .line 236
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mDestAddressList:Ljava/util/List;

    .line 237
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->subSessionId:Ljava/util/Optional;

    .line 238
    iput-object p6, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mChipId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDeviceAddress()Landroid/uwb/UwbAddress;
    .registers 1

    .line 246
    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mDeviceAddress:Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public getSessionId()I
    .registers 1

    .line 242
    iget p0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionId:I

    return p0
.end method

.method public setSessionId(I)V
    .registers 2

    .line 250
    iput p1, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionId:I

    return-void
.end method

.method public setSubSessionId(I)V
    .registers 2

    .line 258
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->subSessionId:Ljava/util/Optional;

    return-void
.end method
