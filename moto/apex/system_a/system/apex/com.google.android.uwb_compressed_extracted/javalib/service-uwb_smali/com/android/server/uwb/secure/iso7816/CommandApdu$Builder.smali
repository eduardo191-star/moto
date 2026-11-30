.class public Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;
.super Ljava/lang/Object;
.source "CommandApdu.java"


# instance fields
.field private mCdata:[B

.field private final mCla:B

.field private mExpected:[Lcom/android/server/uwb/secure/iso7816/StatusWord;

.field private mForceExtended:Z

.field private final mIns:B

.field private mLe:I

.field private final mP1:B

.field private final mP2:B


# direct methods
.method private constructor <init>(IIII)V
    .registers 7

    .line 376
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 368
    iput v0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mLe:I

    const/4 v0, 0x0

    .line 370
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mCdata:[B

    const/4 v1, 0x0

    .line 372
    iput-object v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mExpected:[Lcom/android/server/uwb/secure/iso7816/StatusWord;

    .line 374
    iput-boolean v0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mForceExtended:Z

    int-to-byte p1, p1

    .line 377
    iput-byte p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mCla:B

    int-to-byte p1, p2

    .line 378
    iput-byte p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mIns:B

    int-to-byte p1, p3

    .line 379
    iput-byte p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mP1:B

    int-to-byte p1, p4

    .line 380
    iput-byte p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mP2:B

    return-void
.end method

.method synthetic constructor <init>(IIIILcom/android/server/uwb/secure/iso7816/CommandApdu-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;-><init>(IIII)V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/uwb/secure/iso7816/CommandApdu;
    .registers 11

    .line 429
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;

    iget-byte v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mCla:B

    iget-byte v2, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mIns:B

    iget-byte v3, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mP1:B

    iget-byte v4, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mP2:B

    iget-object v5, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mCdata:[B

    iget v6, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mLe:I

    iget-boolean v7, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mForceExtended:Z

    .line 437
    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mExpected:[Lcom/android/server/uwb/secure/iso7816/StatusWord;

    if-eqz p0, :cond_16

    :goto_14
    move-object v8, p0

    goto :goto_1f

    :cond_16
    const/4 p0, 0x1

    new-array p0, p0, [Lcom/android/server/uwb/secure/iso7816/StatusWord;

    const/4 v8, 0x0

    sget-object v9, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    aput-object v9, p0, v8

    goto :goto_14

    :goto_1f
    invoke-direct/range {v0 .. v8}, Lcom/android/server/uwb/secure/iso7816/CommandApdu;-><init>(IIII[BIZ[Lcom/android/server/uwb/secure/iso7816/StatusWord;)V

    return-object v0
.end method

.method public setCdata([B)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;
    .registers 2

    .line 395
    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mCdata:[B

    return-object p0
.end method

.method public varargs setExpected([Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;
    .registers 3

    .line 412
    array-length v0, p1

    if-lez v0, :cond_5

    const/4 v0, 0x1

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 413
    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mExpected:[Lcom/android/server/uwb/secure/iso7816/StatusWord;

    return-object p0
.end method

.method public setLe(I)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;
    .registers 2

    .line 387
    iput p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->mLe:I

    return-object p0
.end method
