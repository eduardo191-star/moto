.class public final Lcom/mediatek/bt/mesh/ConfigMessageParams;
.super Ljava/lang/Object;
.source "ConfigMessageParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/bt/mesh/ConfigMessageParams;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist TTL:I

.field private blacklist addressType:I

.field private blacklist addressValue:I

.field private blacklist appkey:[I

.field private blacklist appkeyIndex:I

.field private blacklist beacon:I

.field private blacklist count:I

.field private blacklist countLog:I

.field private blacklist destination:I

.field private blacklist elementAddress:I

.field private blacklist features:I

.field private blacklist friendshipCredentialFlag:Z

.field private blacklist gattProxy:I

.field private blacklist identity:I

.field private blacklist intervalSteps:I

.field private blacklist meshFriend:I

.field private blacklist modelId:J

.field private blacklist netkey:[I

.field private blacklist netkeyIndex:I

.field private blacklist page:I

.field private blacklist periodLog:I

.field private blacklist publishPeriod:I

.field private blacklist publishTTL:I

.field private blacklist relay:I

.field private blacklist retransmitCount:I

.field private blacklist retransmitIntervalSteps:I

.field private blacklist source:I

.field private blacklist transition:I

.field private blacklist virtualUUID:[I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 116
    new-instance v0, Lcom/mediatek/bt/mesh/ConfigMessageParams$1;

    invoke-direct {v0}, Lcom/mediatek/bt/mesh/ConfigMessageParams$1;-><init>()V

    sput-object v0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->beacon:I

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->page:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->TTL:I

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->gattProxy:I

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->meshFriend:I

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->relay:I

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitCount:I

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitIntervalSteps:I

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_47

    const/4 v0, 0x1

    goto :goto_48

    :cond_47
    const/4 v0, 0x0

    :goto_48
    iput-boolean v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->friendshipCredentialFlag:Z

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->publishTTL:I

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->publishPeriod:I

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressType:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressValue:I

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->virtualUUID:[I

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkeyIndex:I

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkey:[I

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkey:[I

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->identity:I

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->transition:I

    .line 102
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->destination:I

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->countLog:I

    .line 104
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->periodLog:I

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->features:I

    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->source:I

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->count:I

    .line 109
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->intervalSteps:I

    .line 110
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Lcom/mediatek/bt/mesh/ConfigMessageParams-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/bt/mesh/ConfigMessageParams;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 113
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getAddressType()I
    .registers 2

    .line 444
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressType:I

    return v0
.end method

.method public blacklist getAddressValue()I
    .registers 2

    .line 448
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressValue:I

    return v0
.end method

.method public blacklist getAppkey()[I
    .registers 2

    .line 466
    iget-object v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkey:[I

    return-object v0
.end method

.method public blacklist getAppkeyIndex()I
    .registers 2

    .line 457
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkeyIndex:I

    return v0
.end method

.method public blacklist getBeacon()I
    .registers 2

    .line 392
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->beacon:I

    return v0
.end method

.method public blacklist getCount()I
    .registers 2

    .line 503
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->count:I

    return v0
.end method

.method public blacklist getCountLog()I
    .registers 2

    .line 487
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->countLog:I

    return v0
.end method

.method public blacklist getDestination()I
    .registers 2

    .line 483
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->destination:I

    return v0
.end method

.method public blacklist getElementAddress()I
    .registers 2

    .line 424
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    return v0
.end method

.method public blacklist getFeatures()I
    .registers 2

    .line 495
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->features:I

    return v0
.end method

.method public blacklist getFriendshipCredentialFlag()Z
    .registers 2

    .line 432
    iget-boolean v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->friendshipCredentialFlag:Z

    return v0
.end method

.method public blacklist getGattProxy()I
    .registers 2

    .line 404
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->gattProxy:I

    return v0
.end method

.method public blacklist getIdentity()I
    .registers 2

    .line 475
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->identity:I

    return v0
.end method

.method public blacklist getIntervalSteps()I
    .registers 2

    .line 507
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->intervalSteps:I

    return v0
.end method

.method public blacklist getMeshFriend()I
    .registers 2

    .line 408
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->meshFriend:I

    return v0
.end method

.method public blacklist getModelId()J
    .registers 3

    .line 428
    iget-wide v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    return-wide v0
.end method

.method public blacklist getNetkey()[I
    .registers 2

    .line 471
    iget-object v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkey:[I

    return-object v0
.end method

.method public blacklist getNetkeyIndex()I
    .registers 2

    .line 461
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    return v0
.end method

.method public blacklist getPage()I
    .registers 2

    .line 396
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->page:I

    return v0
.end method

.method public blacklist getPeriodLog()I
    .registers 2

    .line 491
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->periodLog:I

    return v0
.end method

.method public blacklist getPublishPeriod()I
    .registers 2

    .line 440
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->publishPeriod:I

    return v0
.end method

.method public blacklist getPublishTtl()I
    .registers 2

    .line 436
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->publishTTL:I

    return v0
.end method

.method public blacklist getRelay()I
    .registers 2

    .line 412
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->relay:I

    return v0
.end method

.method public blacklist getRetransmitCount()I
    .registers 2

    .line 416
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitCount:I

    return v0
.end method

.method public blacklist getRetransmitIntervalSteps()I
    .registers 2

    .line 420
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitIntervalSteps:I

    return v0
.end method

.method public blacklist getSource()I
    .registers 2

    .line 499
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->source:I

    return v0
.end method

.method public blacklist getTransition()I
    .registers 2

    .line 479
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->transition:I

    return v0
.end method

.method public blacklist getTtl()I
    .registers 2

    .line 400
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->TTL:I

    return v0
.end method

.method public blacklist getVirtualUuid()[I
    .registers 2

    .line 453
    iget-object v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->virtualUUID:[I

    return-object v0
.end method

.method public blacklist setConfigAppkeyAddParam(II[I)V
    .registers 4
    .param p1, "netkeyIndex"    # I
    .param p2, "appkeyIndex"    # I
    .param p3, "appkey"    # [I

    .line 298
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 299
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkeyIndex:I

    .line 300
    iput-object p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkey:[I

    .line 301
    return-void
.end method

.method public blacklist setConfigAppkeyDelParam(II)V
    .registers 3
    .param p1, "netkeyIndex"    # I
    .param p2, "appkeyIndex"    # I

    .line 310
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 311
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkeyIndex:I

    .line 312
    return-void
.end method

.method public blacklist setConfigAppkeyGetParam(I)V
    .registers 2
    .param p1, "netkeyIndex"    # I

    .line 315
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 316
    return-void
.end method

.method public blacklist setConfigAppkeyUpdateParam(II[I)V
    .registers 4
    .param p1, "netkeyIndex"    # I
    .param p2, "appkeyIndex"    # I
    .param p3, "appkey"    # [I

    .line 304
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 305
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkeyIndex:I

    .line 306
    iput-object p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkey:[I

    .line 307
    return-void
.end method

.method public blacklist setConfigBeaconGetParam()V
    .registers 1

    .line 177
    return-void
.end method

.method public blacklist setConfigBeaconSetParam(I)V
    .registers 2
    .param p1, "beacon"    # I

    .line 180
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->beacon:I

    .line 181
    return-void
.end method

.method public blacklist setConfigCompositionDataGetParam(I)V
    .registers 2
    .param p1, "page"    # I

    .line 184
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->page:I

    .line 185
    return-void
.end method

.method public blacklist setConfigDefaultTtlGetParam()V
    .registers 1

    .line 188
    return-void
.end method

.method public blacklist setConfigDefaultTtlSetParam(I)V
    .registers 2
    .param p1, "TTL"    # I

    .line 191
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->TTL:I

    .line 192
    return-void
.end method

.method public blacklist setConfigFriendGetParam()V
    .registers 1

    .line 202
    return-void
.end method

.method public blacklist setConfigFriendSetParam(I)V
    .registers 2
    .param p1, "meshFriend"    # I

    .line 205
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->meshFriend:I

    .line 206
    return-void
.end method

.method public blacklist setConfigGattProxyGetParam()V
    .registers 1

    .line 195
    return-void
.end method

.method public blacklist setConfigGattProxySetParam(I)V
    .registers 2
    .param p1, "gattProxy"    # I

    .line 198
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->gattProxy:I

    .line 199
    return-void
.end method

.method public blacklist setConfigHbPubGetParam()V
    .registers 1

    .line 362
    return-void
.end method

.method public blacklist setConfigHbPubSetParam(IIIIII)V
    .registers 7
    .param p1, "destination"    # I
    .param p2, "countLog"    # I
    .param p3, "periodLog"    # I
    .param p4, "TTL"    # I
    .param p5, "features"    # I
    .param p6, "netkeyIndex"    # I

    .line 366
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->destination:I

    .line 367
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->countLog:I

    .line 368
    iput p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->periodLog:I

    .line 369
    iput p4, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->TTL:I

    .line 370
    iput p5, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->features:I

    .line 371
    iput p6, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 372
    return-void
.end method

.method public blacklist setConfigHbSubGetParam()V
    .registers 1

    .line 375
    return-void
.end method

.method public blacklist setConfigHbSubSetParam(III)V
    .registers 4
    .param p1, "source"    # I
    .param p2, "destination"    # I
    .param p3, "periodLog"    # I

    .line 378
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->source:I

    .line 379
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->destination:I

    .line 380
    iput p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->periodLog:I

    .line 381
    return-void
.end method

.method public blacklist setConfigKeyRefreshPhaseGetParam(I)V
    .registers 2
    .param p1, "netkeyIndex"    # I

    .line 353
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 354
    return-void
.end method

.method public blacklist setConfigKeyRefreshPhaseSetParam(II)V
    .registers 3
    .param p1, "netkeyIndex"    # I
    .param p2, "transition"    # I

    .line 357
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 358
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->transition:I

    .line 359
    return-void
.end method

.method public blacklist setConfigModelAppBindParam(IIJ)V
    .registers 5
    .param p1, "elementAddress"    # I
    .param p2, "appkeyIndex"    # I
    .param p3, "modelId"    # J

    .line 319
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 320
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkeyIndex:I

    .line 321
    iput-wide p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 322
    return-void
.end method

.method public blacklist setConfigModelAppUnbindParam(IIJ)V
    .registers 5
    .param p1, "elementAddress"    # I
    .param p2, "appkeyIndex"    # I
    .param p3, "modelId"    # J

    .line 325
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 326
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkeyIndex:I

    .line 327
    iput-wide p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 328
    return-void
.end method

.method public blacklist setConfigModelPubGetParam(IJ)V
    .registers 4
    .param p1, "elementAddress"    # I
    .param p2, "modelId"    # J

    .line 218
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 219
    iput-wide p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 220
    return-void
.end method

.method public blacklist setConfigModelPubSetParam(III[IIZIIIIJ)V
    .registers 13
    .param p1, "elementAddress"    # I
    .param p2, "addressType"    # I
    .param p3, "addressValue"    # I
    .param p4, "virtualUUID"    # [I
    .param p5, "appkeyIndex"    # I
    .param p6, "friendshipCredentialFlag"    # Z
    .param p7, "publishTTL"    # I
    .param p8, "publishPeriod"    # I
    .param p9, "retransmitCount"    # I
    .param p10, "retransmitIntervalSteps"    # I
    .param p11, "modelId"    # J

    .line 225
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 226
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressType:I

    .line 227
    iput p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressValue:I

    .line 228
    iput-object p4, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->virtualUUID:[I

    .line 229
    iput p5, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkeyIndex:I

    .line 230
    iput-boolean p6, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->friendshipCredentialFlag:Z

    .line 231
    iput p7, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->publishTTL:I

    .line 232
    iput p8, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->publishPeriod:I

    .line 233
    iput p9, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitCount:I

    .line 234
    iput p10, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitIntervalSteps:I

    .line 235
    iput-wide p11, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 236
    return-void
.end method

.method public blacklist setConfigModelSubAddParam(III[IJ)V
    .registers 7
    .param p1, "elementAddress"    # I
    .param p2, "addressType"    # I
    .param p3, "addressValue"    # I
    .param p4, "virtualUUID"    # [I
    .param p5, "modelId"    # J

    .line 240
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 241
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressType:I

    .line 242
    iput p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressValue:I

    .line 243
    iput-object p4, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->virtualUUID:[I

    .line 244
    iput-wide p5, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 245
    return-void
.end method

.method public blacklist setConfigModelSubDelAllParam(IJ)V
    .registers 4
    .param p1, "elementAddress"    # I
    .param p2, "modelId"    # J

    .line 266
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 267
    iput-wide p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 268
    return-void
.end method

.method public blacklist setConfigModelSubDelParam(III[IJ)V
    .registers 7
    .param p1, "elementAddress"    # I
    .param p2, "addressType"    # I
    .param p3, "addressValue"    # I
    .param p4, "virtualUUID"    # [I
    .param p5, "modelId"    # J

    .line 249
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 250
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressType:I

    .line 251
    iput p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressValue:I

    .line 252
    iput-object p4, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->virtualUUID:[I

    .line 253
    iput-wide p5, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 254
    return-void
.end method

.method public blacklist setConfigModelSubOwParam(III[IJ)V
    .registers 7
    .param p1, "elementAddress"    # I
    .param p2, "addressType"    # I
    .param p3, "addressValue"    # I
    .param p4, "virtualUUID"    # [I
    .param p5, "modelId"    # J

    .line 258
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 259
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressType:I

    .line 260
    iput p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressValue:I

    .line 261
    iput-object p4, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->virtualUUID:[I

    .line 262
    iput-wide p5, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 263
    return-void
.end method

.method public blacklist setConfigNetkeyAddParam(I[I)V
    .registers 3
    .param p1, "netkeyIndex"    # I
    .param p2, "netkey"    # [I

    .line 281
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 282
    iput-object p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkey:[I

    .line 283
    return-void
.end method

.method public blacklist setConfigNetkeyDelParam(I)V
    .registers 2
    .param p1, "netkeyIndex"    # I

    .line 291
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 292
    return-void
.end method

.method public blacklist setConfigNetkeyGetParam()V
    .registers 1

    .line 295
    return-void
.end method

.method public blacklist setConfigNetkeyUpdateParam(I[I)V
    .registers 3
    .param p1, "netkeyIndex"    # I
    .param p2, "netkey"    # [I

    .line 286
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 287
    iput-object p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkey:[I

    .line 288
    return-void
.end method

.method public blacklist setConfigNetworkTransmitGetParam()V
    .registers 1

    .line 384
    return-void
.end method

.method public blacklist setConfigNetworkTransmitSetParam(II)V
    .registers 3
    .param p1, "count"    # I
    .param p2, "intervalSteps"    # I

    .line 387
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->count:I

    .line 388
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->intervalSteps:I

    .line 389
    return-void
.end method

.method public blacklist setConfigNodeIdentityGetParam(I)V
    .registers 2
    .param p1, "netkeyIndex"    # I

    .line 341
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 342
    return-void
.end method

.method public blacklist setConfigNodeIdentitySetParam(II)V
    .registers 3
    .param p1, "netkeyIndex"    # I
    .param p2, "identity"    # I

    .line 345
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    .line 346
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->identity:I

    .line 347
    return-void
.end method

.method public blacklist setConfigNodeResetParam()V
    .registers 1

    .line 350
    return-void
.end method

.method public blacklist setConfigRelayGetParam()V
    .registers 1

    .line 209
    return-void
.end method

.method public blacklist setConfigRelaySetParam(III)V
    .registers 4
    .param p1, "relay"    # I
    .param p2, "retransmitCount"    # I
    .param p3, "retransmitIntervalSteps"    # I

    .line 212
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->relay:I

    .line 213
    iput p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitCount:I

    .line 214
    iput p3, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitIntervalSteps:I

    .line 215
    return-void
.end method

.method public blacklist setConfigSigModelAppGetParam(IJ)V
    .registers 4
    .param p1, "elementAddress"    # I
    .param p2, "modelId"    # J

    .line 331
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 332
    iput-wide p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 333
    return-void
.end method

.method public blacklist setConfigSigModelSubGetParam(IJ)V
    .registers 4
    .param p1, "elementAddress"    # I
    .param p2, "modelId"    # J

    .line 271
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 272
    iput-wide p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 273
    return-void
.end method

.method public blacklist setConfigVendorModelAppGetParam(IJ)V
    .registers 4
    .param p1, "elementAddress"    # I
    .param p2, "modelId"    # J

    .line 336
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 337
    iput-wide p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 338
    return-void
.end method

.method public blacklist setConfigVendorModelSubGetParam(IJ)V
    .registers 4
    .param p1, "elementAddress"    # I
    .param p2, "modelId"    # J

    .line 276
    iput p1, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    .line 277
    iput-wide p2, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    .line 278
    return-void
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 136
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->beacon:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 137
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->page:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 138
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->TTL:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 139
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->gattProxy:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 140
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->meshFriend:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 142
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->relay:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 143
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 144
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->retransmitIntervalSteps:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 146
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->elementAddress:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 147
    iget-wide v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->modelId:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 149
    iget-boolean v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->friendshipCredentialFlag:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->publishTTL:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 151
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->publishPeriod:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 153
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 154
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->addressValue:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 155
    iget-object v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->virtualUUID:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 157
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkeyIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 158
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkeyIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 159
    iget-object v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->appkey:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 160
    iget-object v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->netkey:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 162
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->identity:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 163
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->transition:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 165
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->destination:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 166
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->countLog:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 167
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->periodLog:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 168
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->features:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 169
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->source:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 171
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->count:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 172
    iget v0, p0, Lcom/mediatek/bt/mesh/ConfigMessageParams;->intervalSteps:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 173
    return-void
.end method
