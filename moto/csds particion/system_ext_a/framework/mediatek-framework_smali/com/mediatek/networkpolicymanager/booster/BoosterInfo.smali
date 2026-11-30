.class public Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;
.super Ljava/lang/Object;
.source "BoosterInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist BOOSTER_ACTION_ADD_BY_LINKINFO:I = 0x4

.field public static final blacklist BOOSTER_ACTION_ADD_BY_UID:I = 0x1

.field public static final blacklist BOOSTER_ACTION_BASE:I = 0x0

.field public static final blacklist BOOSTER_ACTION_DBG_EXT:I = 0x8

.field public static final blacklist BOOSTER_ACTION_DEL_ALL:I = 0x7

.field public static final blacklist BOOSTER_ACTION_DEL_BY_LINKINFO:I = 0x5

.field public static final blacklist BOOSTER_ACTION_DEL_BY_LINKINFO_ALL:I = 0x6

.field public static final blacklist BOOSTER_ACTION_DEL_BY_UID:I = 0x2

.field public static final blacklist BOOSTER_ACTION_DEL_BY_UID_ALL:I = 0x3

.field public static final blacklist BOOSTER_ACTION_FEA_OPS:I = 0x9

.field public static final blacklist BOOSTER_GROUP_A:I = 0x1

.field public static final blacklist BOOSTER_GROUP_B:I = 0x2

.field public static final blacklist BOOSTER_GROUP_BASE:I = 0x0

.field public static final blacklist BOOSTER_GROUP_C:I = 0x3

.field public static final blacklist BOOSTER_GROUP_D:I = 0x4

.field public static final blacklist BOOSTER_GROUP_MAX:I = 0x4

.field public static final blacklist BOOSTER_VERSION_1:I = 0x1

.field public static final blacklist BOOSTER_VERSION_BASE:I

.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mAction:I

.field private blacklist mDstIp:Ljava/lang/String;

.field private blacklist mDstPort:I

.field private blacklist mGroup:I

.field private blacklist mMoreInfo:[Ljava/lang/String;

.field private blacklist mMoreValue:[I

.field private blacklist mProto:I

.field private blacklist mSrcIp:Ljava/lang/String;

.field private blacklist mSrcPort:I

.field private blacklist mUid:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 429
    new-instance v0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo$1;

    invoke-direct {v0}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo$1;-><init>()V

    sput-object v0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(II)V
    .registers 14
    .param p1, "group"    # I
    .param p2, "action"    # I

    .line 296
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v10}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(IIILjava/lang/String;Ljava/lang/String;III[Ljava/lang/String;[I)V

    .line 297
    return-void
.end method

.method public constructor blacklist <init>(III)V
    .registers 15
    .param p1, "group"    # I
    .param p2, "action"    # I
    .param p3, "uid"    # I

    .line 272
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v10}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(IIILjava/lang/String;Ljava/lang/String;III[Ljava/lang/String;[I)V

    .line 273
    return-void
.end method

.method public constructor blacklist <init>(IIILjava/lang/String;Ljava/lang/String;III)V
    .registers 20
    .param p1, "group"    # I
    .param p2, "action"    # I
    .param p3, "uid"    # I
    .param p4, "srcIp"    # Ljava/lang/String;
    .param p5, "dstIp"    # Ljava/lang/String;
    .param p6, "srcPort"    # I
    .param p7, "dstPort"    # I
    .param p8, "proto"    # I

    .line 312
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v10}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(IIILjava/lang/String;Ljava/lang/String;III[Ljava/lang/String;[I)V

    .line 313
    return-void
.end method

.method public constructor blacklist <init>(IIILjava/lang/String;Ljava/lang/String;III[Ljava/lang/String;[I)V
    .registers 13
    .param p1, "group"    # I
    .param p2, "action"    # I
    .param p3, "uid"    # I
    .param p4, "srcIp"    # Ljava/lang/String;
    .param p5, "dstIp"    # Ljava/lang/String;
    .param p6, "srcPort"    # I
    .param p7, "dstPort"    # I
    .param p8, "proto"    # I
    .param p9, "sa"    # [Ljava/lang/String;
    .param p10, "ia"    # [I

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 235
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mGroup:I

    .line 236
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mAction:I

    .line 237
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mUid:I

    .line 242
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcIp:Ljava/lang/String;

    .line 243
    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstIp:Ljava/lang/String;

    .line 247
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcPort:I

    .line 248
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstPort:I

    .line 252
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mProto:I

    .line 253
    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreInfo:[Ljava/lang/String;

    .line 254
    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreValue:[I

    .line 341
    iput p1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mGroup:I

    .line 342
    iput p2, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mAction:I

    .line 343
    iput p3, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mUid:I

    .line 344
    iput-object p4, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcIp:Ljava/lang/String;

    .line 345
    iput-object p5, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstIp:Ljava/lang/String;

    .line 346
    iput p6, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcPort:I

    .line 347
    iput p7, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstPort:I

    .line 348
    iput p8, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mProto:I

    .line 349
    iput-object p9, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreInfo:[Ljava/lang/String;

    .line 350
    iput-object p10, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreValue:[I

    .line 351
    return-void
.end method

.method public constructor blacklist <init>(IILjava/lang/String;Ljava/lang/String;III)V
    .registers 19
    .param p1, "group"    # I
    .param p2, "action"    # I
    .param p3, "srcIp"    # Ljava/lang/String;
    .param p4, "dstIp"    # Ljava/lang/String;
    .param p5, "srcPort"    # I
    .param p6, "dstPort"    # I
    .param p7, "proto"    # I

    .line 287
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v3, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v4, p3

    move-object v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v10}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(IIILjava/lang/String;Ljava/lang/String;III[Ljava/lang/String;[I)V

    .line 288
    return-void
.end method

.method public constructor blacklist <init>(II[Ljava/lang/String;[I)V
    .registers 16
    .param p1, "group"    # I
    .param p2, "action"    # I
    .param p3, "sa"    # [Ljava/lang/String;
    .param p4, "ia"    # [I

    .line 323
    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v9, p3

    move-object v10, p4

    invoke-direct/range {v0 .. v10}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(IIILjava/lang/String;Ljava/lang/String;III[Ljava/lang/String;[I)V

    .line 324
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 353
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 235
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mGroup:I

    .line 236
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mAction:I

    .line 237
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mUid:I

    .line 242
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcIp:Ljava/lang/String;

    .line 243
    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstIp:Ljava/lang/String;

    .line 247
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcPort:I

    .line 248
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstPort:I

    .line 252
    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mProto:I

    .line 253
    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreInfo:[Ljava/lang/String;

    .line 254
    iput-object v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreValue:[I

    .line 354
    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->readFromParcel(Landroid/os/Parcel;)V

    .line 355
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Lcom/mediatek/networkpolicymanager/booster/BoosterInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;)V
    .registers 13
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;

    .line 261
    iget v1, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mGroup:I

    iget v2, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mAction:I

    iget v3, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mUid:I

    iget-object v4, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcIp:Ljava/lang/String;

    iget-object v5, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstIp:Ljava/lang/String;

    iget v6, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcPort:I

    iget v7, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstPort:I

    iget v8, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mProto:I

    iget-object v9, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreInfo:[Ljava/lang/String;

    iget-object v10, p1, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreValue:[I

    move-object v0, p0

    invoke-direct/range {v0 .. v10}, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;-><init>(IIILjava/lang/String;Ljava/lang/String;III[Ljava/lang/String;[I)V

    .line 263
    return-void
.end method

.method private blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 417
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mGroup:I

    .line 418
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mAction:I

    .line 419
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mUid:I

    .line 420
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcIp:Ljava/lang/String;

    .line 421
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstIp:Ljava/lang/String;

    .line 422
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcPort:I

    .line 423
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstPort:I

    .line 424
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mProto:I

    .line 425
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreInfo:[Ljava/lang/String;

    .line 426
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreValue:[I

    .line 427
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 359
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getAction()I
    .registers 2

    .line 367
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mAction:I

    return v0
.end method

.method public blacklist getDstIp()Ljava/lang/String;
    .registers 2

    .line 379
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstIp:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getDstPort()I
    .registers 2

    .line 387
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstPort:I

    return v0
.end method

.method public blacklist getGroup()I
    .registers 2

    .line 363
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mGroup:I

    return v0
.end method

.method public blacklist getMoreInfo()[Ljava/lang/String;
    .registers 2

    .line 395
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreInfo:[Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getMoreValue()[I
    .registers 2

    .line 399
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreValue:[I

    return-object v0
.end method

.method public blacklist getProto()I
    .registers 2

    .line 391
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mProto:I

    return v0
.end method

.method public blacklist getSrcIp()Ljava/lang/String;
    .registers 2

    .line 375
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcIp:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSrcPort()I
    .registers 2

    .line 383
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcPort:I

    return v0
.end method

.method public blacklist getUid()I
    .registers 2

    .line 371
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mUid:I

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 445
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "BoosterInfo("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 446
    iget v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mGroup:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 447
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    iget v2, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mAction:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 449
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 450
    iget v2, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mUid:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 451
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 452
    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcIp:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstIp:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 455
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    iget v2, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcPort:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 457
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 458
    iget v2, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstPort:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 459
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 460
    iget v2, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mProto:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 461
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 462
    iget-object v2, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreInfo:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 463
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 464
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreValue:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 465
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 404
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mGroup:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 405
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mAction:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 406
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mUid:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 407
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcIp:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 408
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstIp:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 409
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mSrcPort:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 410
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mDstPort:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 411
    iget v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mProto:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 412
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreInfo:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 413
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/booster/BoosterInfo;->mMoreValue:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 414
    return-void
.end method
