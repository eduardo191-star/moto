.class public Lcom/android/internal/telephony/cat/IconLoader;
.super Landroid/os/Handler;
.source "IconLoader.java"


# static fields
.field protected static final blacklist CLUT_ENTRY_SIZE:I = 0x3

.field protected static final blacklist CLUT_LOCATION_OFFSET:I = 0x4

.field protected static final blacklist EVENT_READ_CLUT_DONE:I = 0x3

.field protected static final blacklist EVENT_READ_EF_IMG_RECOED_DONE:I = 0x1

.field protected static final blacklist EVENT_READ_ICON_DONE:I = 0x2

.field protected static final blacklist STATE_MULTI_ICONS:I = 0x2

.field protected static final blacklist STATE_SINGLE_ICON:I = 0x1

.field private static blacklist sLoader:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Object;",
            "Lcom/android/internal/telephony/cat/IconLoader;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sThread:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Object;",
            "Landroid/os/HandlerThread;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected blacklist mCurrentIcon:Landroid/graphics/Bitmap;

.field protected blacklist mCurrentRecordIndex:I

.field protected blacklist mEndMsg:Landroid/os/Message;

.field protected blacklist mIconData:[B

.field protected blacklist mIcons:[Landroid/graphics/Bitmap;

.field protected blacklist mIconsCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mId:Lcom/android/internal/telephony/cat/ImageDescriptor;

.field protected blacklist mRecordNumber:I

.field protected blacklist mRecordNumbers:[I

.field protected blacklist mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

.field protected blacklist mState:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Looper;Lcom/android/internal/telephony/uicc/IccFileHandler;)V
    .registers 4

    .line 81
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x1

    .line 44
    iput p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mState:I

    const/4 p1, 0x0

    .line 45
    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mId:Lcom/android/internal/telephony/cat/ImageDescriptor;

    .line 46
    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    .line 49
    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mEndMsg:Landroid/os/Message;

    .line 50
    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconData:[B

    .line 52
    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mRecordNumbers:[I

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentRecordIndex:I

    .line 54
    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIcons:[Landroid/graphics/Bitmap;

    .line 55
    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconsCache:Ljava/util/HashMap;

    .line 82
    iput-object p2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    .line 84
    new-instance p1, Ljava/util/HashMap;

    const/16 p2, 0x32

    invoke-direct {p1, p2}, Ljava/util/HashMap;-><init>(I)V

    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconsCache:Ljava/util/HashMap;

    return-void
.end method

.method private static blacklist bitToBnW(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_5

    const/4 p0, -0x1

    return p0

    :cond_5
    const/high16 p0, -0x1000000

    return p0
.end method

.method static blacklist getInstance(Landroid/os/Handler;Lcom/android/internal/telephony/uicc/IccFileHandler;)Lcom/android/internal/telephony/cat/IconLoader;
    .registers 4

    .line 88
    sget-object p0, Lcom/android/internal/telephony/cat/IconLoader;->sLoader:Ljava/util/HashMap;

    if-eqz p0, :cond_13

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    .line 89
    sget-object p0, Lcom/android/internal/telephony/cat/IconLoader;->sLoader:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/cat/IconLoader;

    return-object p0

    :cond_13
    if-eqz p1, :cond_4a

    .line 95
    sget-object p0, Lcom/android/internal/telephony/cat/IconLoader;->sThread:Ljava/util/HashMap;

    const/4 v0, 0x4

    if-nez p0, :cond_21

    .line 96
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0, v0}, Ljava/util/HashMap;-><init>(I)V

    sput-object p0, Lcom/android/internal/telephony/cat/IconLoader;->sThread:Ljava/util/HashMap;

    .line 98
    :cond_21
    new-instance p0, Landroid/os/HandlerThread;

    const-string v1, "Cat Icon Loader"

    invoke-direct {p0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 99
    sget-object v1, Lcom/android/internal/telephony/cat/IconLoader;->sThread:Ljava/util/HashMap;

    invoke-virtual {v1, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    invoke-virtual {p0}, Landroid/os/HandlerThread;->start()V

    .line 102
    sget-object v1, Lcom/android/internal/telephony/cat/IconLoader;->sLoader:Ljava/util/HashMap;

    if-nez v1, :cond_3b

    .line 103
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    sput-object v1, Lcom/android/internal/telephony/cat/IconLoader;->sLoader:Ljava/util/HashMap;

    .line 105
    :cond_3b
    new-instance v0, Lcom/android/internal/telephony/cat/IconLoader;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/cat/IconLoader;-><init>(Landroid/os/Looper;Lcom/android/internal/telephony/uicc/IccFileHandler;)V

    .line 106
    sget-object p0, Lcom/android/internal/telephony/cat/IconLoader;->sLoader:Ljava/util/HashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_4a
    const/4 p0, 0x0

    return-object p0
.end method

.method private static blacklist getMask(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_1a

    const/4 p0, 0x0

    goto :goto_19

    :pswitch_5
    const/16 p0, 0xff

    goto :goto_19

    :pswitch_8
    const/16 p0, 0x7f

    goto :goto_19

    :pswitch_b
    const/16 p0, 0x3f

    goto :goto_19

    :pswitch_e
    const/16 p0, 0x1f

    goto :goto_19

    :pswitch_11
    const/16 p0, 0xf

    goto :goto_19

    :pswitch_14
    const/4 p0, 0x7

    goto :goto_19

    :pswitch_16
    const/4 p0, 0x3

    goto :goto_19

    :pswitch_18
    const/4 p0, 0x1

    :goto_19
    return p0

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static blacklist parseToBnW([BI)Landroid/graphics/Bitmap;
    .registers 14

    const/4 p1, 0x0

    .line 292
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    .line 293
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    mul-int v3, v0, v2

    .line 296
    new-array v4, v3, [I

    const/4 v5, 0x2

    const/4 v6, 0x7

    move v7, v5

    move v8, v6

    move v5, p1

    :goto_13
    if-ge p1, v3, :cond_31

    .line 303
    rem-int/lit8 v9, p1, 0x8

    if-nez v9, :cond_21

    add-int/lit8 v5, v7, 0x1

    .line 304
    aget-byte v7, p0, v7

    move v8, v6

    move v11, v7

    move v7, v5

    move v5, v11

    :cond_21
    add-int/lit8 v9, p1, 0x1

    add-int/lit8 v10, v8, -0x1

    shr-int v8, v5, v8

    and-int/2addr v8, v1

    .line 307
    invoke-static {v8}, Lcom/android/internal/telephony/cat/IconLoader;->bitToBnW(I)I

    move-result v8

    aput v8, v4, p1

    move p1, v9

    move v8, v10

    goto :goto_13

    :cond_31
    if-eq p1, v3, :cond_3a

    .line 311
    const-string p0, "IconLoader"

    const-string p1, "parseToBnW; size error"

    invoke-static {p0, p1}, Lcom/android/internal/telephony/cat/CatLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    :cond_3a
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v0, v2, p0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist parseToRGB([BIZ[B)Landroid/graphics/Bitmap;
    .registers 22

    const/4 v0, 0x0

    .line 343
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    .line 344
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    const/4 v4, 0x2

    .line 345
    aget-byte v5, p0, v4

    and-int/lit16 v5, v5, 0xff

    const/4 v6, 0x3

    .line 346
    aget-byte v7, p0, v6

    and-int/lit16 v7, v7, 0xff

    move/from16 v8, p2

    if-ne v2, v8, :cond_1b

    sub-int/2addr v7, v2

    .line 349
    aput-byte v0, p3, v7

    :cond_1b
    mul-int v7, v1, v3

    .line 353
    new-array v8, v7, [I

    rsub-int/lit8 v9, v5, 0x8

    const/4 v10, 0x6

    .line 359
    aget-byte v10, p0, v10

    .line 360
    invoke-static {v5}, Lcom/android/internal/telephony/cat/IconLoader;->getMask(I)I

    move-result v11

    const/16 v12, 0x8

    .line 361
    rem-int/2addr v12, v5

    if-nez v12, :cond_2e

    goto :goto_2f

    :cond_2e
    move v2, v0

    :goto_2f
    const/4 v12, 0x7

    move v13, v9

    :goto_31
    if-ge v0, v7, :cond_61

    if-gez v13, :cond_44

    add-int/lit8 v10, v12, 0x1

    .line 365
    aget-byte v12, p0, v12

    if-eqz v2, :cond_3d

    move v13, v9

    goto :goto_3f

    :cond_3d
    mul-int/lit8 v13, v13, -0x1

    :goto_3f
    move/from16 v17, v12

    move v12, v10

    move/from16 v10, v17

    :cond_44
    shr-int v14, v10, v13

    and-int/2addr v14, v11

    mul-int/2addr v14, v6

    add-int/lit8 v15, v0, 0x1

    .line 370
    aget-byte v6, p3, v14

    add-int/lit8 v16, v14, 0x1

    move/from16 p2, v2

    aget-byte v2, p3, v16

    add-int/2addr v14, v4

    aget-byte v14, p3, v14

    invoke-static {v6, v2, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    aput v2, v8, v0

    sub-int/2addr v13, v5

    move/from16 v2, p2

    move v0, v15

    const/4 v6, 0x3

    goto :goto_31

    .line 375
    :cond_61
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v1, v3, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public blacklist dispose()V
    .registers 4

    .line 418
    sget-object v0, Lcom/android/internal/telephony/cat/IconLoader;->sThread:Ljava/util/HashMap;

    if-eqz v0, :cond_22

    iget-object v1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 419
    sget-object v0, Lcom/android/internal/telephony/cat/IconLoader;->sThread:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/HandlerThread;

    if-eqz v0, :cond_1b

    .line 421
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 424
    :cond_1b
    sget-object v0, Lcom/android/internal/telephony/cat/IconLoader;->sThread:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_22
    const/4 v0, 0x0

    .line 433
    iput-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconsCache:Ljava/util/HashMap;

    .line 436
    sget-object v1, Lcom/android/internal/telephony/cat/IconLoader;->sLoader:Ljava/util/HashMap;

    if-eqz v1, :cond_42

    iget-object v2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 437
    sget-object v1, Lcom/android/internal/telephony/cat/IconLoader;->sLoader:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/cat/IconLoader;

    .line 439
    sget-object v1, Lcom/android/internal/telephony/cat/IconLoader;->sLoader:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 441
    :cond_42
    iput-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    return-void
.end method

.method protected blacklist handleImageDescriptor([B)Z
    .registers 3

    const/4 v0, 0x1

    .line 226
    invoke-static {p1, v0}, Lcom/android/internal/telephony/cat/ImageDescriptor;->parse([BI)Lcom/android/internal/telephony/cat/ImageDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mId:Lcom/android/internal/telephony/cat/ImageDescriptor;

    if-nez p1, :cond_b

    const/4 p0, 0x0

    return p0

    :cond_b
    return v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 166
    :try_start_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_73

    const/4 v1, 0x2

    if-eq v0, v1, :cond_33

    const/4 v1, 0x3

    if-eq v0, v1, :cond_d

    goto/16 :goto_a0

    .line 198
    :cond_d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 199
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, [B

    .line 200
    iget-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconData:[B

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, p1}, Lcom/android/internal/telephony/cat/IconLoader;->parseToRGB([BIZ[B)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    .line 202
    iget-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconsCache:Ljava/util/HashMap;

    iget v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mRecordNumber:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/IconLoader;->postIcon()V

    goto/16 :goto_a0

    :catch_31
    move-exception p1

    goto :goto_95

    .line 182
    :cond_33
    const-string v0, "load icon done"

    invoke-static {p0, v0}, Lcom/android/internal/telephony/cat/CatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 183
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 184
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, [B

    .line 185
    iget-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mId:Lcom/android/internal/telephony/cat/ImageDescriptor;

    iget v0, v0, Lcom/android/internal/telephony/cat/ImageDescriptor;->mCodingScheme:I

    const/16 v1, 0x11

    if-ne v0, v1, :cond_60

    .line 186
    array-length v0, p1

    invoke-static {p1, v0}, Lcom/android/internal/telephony/cat/IconLoader;->parseToBnW([BI)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    .line 187
    iget-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconsCache:Ljava/util/HashMap;

    iget v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mRecordNumber:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/IconLoader;->postIcon()V

    goto :goto_a0

    :cond_60
    const/16 v1, 0x21

    if-ne v0, v1, :cond_6a

    .line 190
    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconData:[B

    .line 191
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/IconLoader;->readClut()V

    goto :goto_a0

    .line 193
    :cond_6a
    const-string p1, "else  /postIcon "

    invoke-static {p0, p1}, Lcom/android/internal/telephony/cat/CatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/IconLoader;->postIcon()V

    goto :goto_a0

    .line 169
    :cond_73
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez p1, :cond_7d

    .line 170
    const-string p1, "load EFimg done: msg.obj is null."

    invoke-static {p0, p1}, Lcom/android/internal/telephony/cat/CatLog;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    .line 174
    :cond_7d
    check-cast p1, Landroid/os/AsyncResult;

    .line 175
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, [B

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/cat/IconLoader;->handleImageDescriptor([B)Z

    move-result p1

    if-eqz p1, :cond_8d

    .line 176
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/IconLoader;->readIconData()V

    goto :goto_a0

    .line 178
    :cond_8d
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Unable to parse image descriptor"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_95} :catch_31

    .line 207
    :goto_95
    const-string v0, "Icon load failed"

    invoke-static {p0, v0}, Lcom/android/internal/telephony/cat/CatLog;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 212
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/IconLoader;->postIcon()V

    :goto_a0
    return-void
.end method

.method public greylist-max-r loadIcon(ILandroid/os/Message;)V
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    if-nez p2, :cond_3

    return-void

    .line 136
    :cond_3
    iput-object p2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mEndMsg:Landroid/os/Message;

    const/4 p2, 0x1

    .line 137
    iput p2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mState:I

    .line 138
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/cat/IconLoader;->startLoadingIcon(I)V

    return-void
.end method

.method public blacklist loadIcons([ILandroid/os/Message;)V
    .registers 4

    if-eqz p1, :cond_1c

    .line 117
    array-length v0, p1

    if-eqz v0, :cond_1c

    if-nez p2, :cond_8

    goto :goto_1c

    .line 120
    :cond_8
    iput-object p2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mEndMsg:Landroid/os/Message;

    .line 122
    array-length p2, p1

    new-array p2, p2, [Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIcons:[Landroid/graphics/Bitmap;

    .line 123
    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mRecordNumbers:[I

    const/4 p2, 0x0

    .line 124
    iput p2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentRecordIndex:I

    const/4 v0, 0x2

    .line 125
    iput v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mState:I

    .line 126
    aget p1, p1, p2

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/cat/IconLoader;->startLoadingIcon(I)V

    :cond_1c
    :goto_1c
    return-void
.end method

.method protected blacklist postIcon()V
    .registers 5

    .line 269
    iget v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    .line 270
    iget-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mEndMsg:Landroid/os/Message;

    iget-object p0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 271
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_30

    :cond_f
    const/4 v1, 0x2

    if-ne v0, v1, :cond_30

    .line 273
    iget-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIcons:[Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentRecordIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentRecordIndex:I

    iget-object v3, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    aput-object v3, v0, v1

    .line 275
    iget-object v1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mRecordNumbers:[I

    array-length v3, v1

    if-ge v2, v3, :cond_29

    .line 276
    aget v0, v1, v2

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/cat/IconLoader;->startLoadingIcon(I)V

    goto :goto_30

    .line 278
    :cond_29
    iget-object p0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mEndMsg:Landroid/os/Message;

    iput-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 279
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_30
    :goto_30
    return-void
.end method

.method protected blacklist readClut()V
    .registers 9

    .line 237
    iget-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconData:[B

    const/4 v1, 0x3

    aget-byte v0, v0, v1

    mul-int/lit8 v6, v0, 0x3

    .line 238
    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 239
    iget-object v2, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mId:Lcom/android/internal/telephony/cat/ImageDescriptor;

    iget v3, v0, Lcom/android/internal/telephony/cat/ImageDescriptor;->mImageId:I

    iget-object p0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconData:[B

    const/4 v0, 0x4

    aget-byte v4, p0, v0

    const/4 v0, 0x5

    aget-byte v5, p0, v0

    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFImgTransparent(IIIILandroid/os/Message;)V

    return-void
.end method

.method protected blacklist readIconData()V
    .registers 8

    const/4 v0, 0x2

    .line 261
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    .line 262
    iget-object v1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget-object p0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mId:Lcom/android/internal/telephony/cat/ImageDescriptor;

    iget v2, p0, Lcom/android/internal/telephony/cat/ImageDescriptor;->mImageId:I

    const/4 v4, 0x0

    iget v5, p0, Lcom/android/internal/telephony/cat/ImageDescriptor;->mLength:I

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFImgTransparent(IIIILandroid/os/Message;)V

    return-void
.end method

.method protected blacklist readId()V
    .registers 3

    .line 248
    iget v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mRecordNumber:I

    if-gez v0, :cond_b

    const/4 v0, 0x0

    .line 249
    iput-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    .line 250
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/IconLoader;->postIcon()V

    return-void

    :cond_b
    const/4 v0, 0x1

    .line 253
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 254
    iget-object v1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mSimFH:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget p0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mRecordNumber:I

    invoke-virtual {v1, p0, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFImgLinearFixed(ILandroid/os/Message;)V

    return-void
.end method

.method protected blacklist startLoadingIcon(I)V
    .registers 4

    const/4 v0, 0x0

    .line 145
    iput-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mId:Lcom/android/internal/telephony/cat/ImageDescriptor;

    .line 146
    iput-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconData:[B

    .line 147
    iput-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    .line 148
    iput p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mRecordNumber:I

    .line 151
    iget-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconsCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 152
    iget-object v0, p0, Lcom/android/internal/telephony/cat/IconLoader;->mIconsCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/android/internal/telephony/cat/IconLoader;->mCurrentIcon:Landroid/graphics/Bitmap;

    .line 153
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/IconLoader;->postIcon()V

    return-void

    .line 158
    :cond_27
    invoke-virtual {p0}, Lcom/android/internal/telephony/cat/IconLoader;->readId()V

    return-void
.end method
