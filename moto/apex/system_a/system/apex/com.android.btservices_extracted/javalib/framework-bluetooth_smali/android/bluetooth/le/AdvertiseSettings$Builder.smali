.class public final Landroid/bluetooth/le/AdvertiseSettings$Builder;
.super Ljava/lang/Object;
.source "AdvertiseSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/le/AdvertiseSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private greylist-max-o mConnectable:Z

.field private blacklist mDiscoverable:Z

.field private greylist-max-o mMode:I

.field private blacklist mOwnAddressType:I

.field private greylist-max-o mTimeoutMillis:I

.field private greylist-max-o mTxPowerLevel:I

.field private blacklist mVendorInterval:I


# direct methods
.method public constructor whitelist <init>()V
    .registers 3

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    const/4 v0, 0x0

    iput v0, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mMode:I

    .line 220
    const/4 v1, 0x2

    iput v1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mTxPowerLevel:I

    .line 221
    iput v0, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mTimeoutMillis:I

    .line 222
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mConnectable:Z

    .line 223
    iput-boolean v1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mDiscoverable:Z

    .line 224
    const/4 v1, -0x1

    iput v1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mOwnAddressType:I

    .line 226
    iput v0, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mVendorInterval:I

    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/bluetooth/le/AdvertiseSettings;
    .registers 11

    .line 344
    new-instance v9, Landroid/bluetooth/le/AdvertiseSettings;

    iget v1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mMode:I

    iget v2, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mTxPowerLevel:I

    iget-boolean v3, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mConnectable:Z

    iget-boolean v4, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mDiscoverable:Z

    iget v5, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mTimeoutMillis:I

    iget v6, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mOwnAddressType:I

    iget v7, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mVendorInterval:I

    const/4 v8, 0x0

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Landroid/bluetooth/le/AdvertiseSettings;-><init>(IIZZIIILandroid/bluetooth/le/AdvertiseSettings-IA;)V

    return-object v9
.end method

.method public whitelist setAdvertiseMode(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;
    .registers 5
    .param p1, "advertiseMode"    # I

    .line 239
    if-ltz p1, :cond_8

    const/4 v0, 0x2

    if-gt p1, v0, :cond_8

    .line 243
    iput p1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mMode:I

    .line 244
    return-object p0

    .line 241
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown mode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setConnectable(Z)Landroid/bluetooth/le/AdvertiseSettings$Builder;
    .registers 2
    .param p1, "connectable"    # Z

    .line 274
    iput-boolean p1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mConnectable:Z

    .line 275
    return-object p0
.end method

.method public whitelist setDiscoverable(Z)Landroid/bluetooth/le/AdvertiseSettings$Builder;
    .registers 2
    .param p1, "discoverable"    # Z

    .line 285
    iput-boolean p1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mDiscoverable:Z

    .line 286
    return-object p0
.end method

.method public whitelist setOwnAddressType(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;
    .registers 5
    .param p1, "ownAddressType"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 318
    const/4 v0, -0x1

    if-lt p1, v0, :cond_9

    const/4 v0, 0x2

    if-gt p1, v0, :cond_9

    .line 323
    iput p1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mOwnAddressType:I

    .line 324
    return-object p0

    .line 321
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown address type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setTimeout(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;
    .registers 4
    .param p1, "timeoutMillis"    # I

    .line 297
    if-ltz p1, :cond_a

    const v0, 0x2bf20

    if-gt p1, v0, :cond_a

    .line 303
    iput p1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mTimeoutMillis:I

    .line 304
    return-object p0

    .line 298
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "timeoutMillis invalid (must be 0-180000 milliseconds)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setTxPowerLevel(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;
    .registers 5
    .param p1, "txPowerLevel"    # I

    .line 258
    if-ltz p1, :cond_22

    const/4 v0, 0x3

    if-gt p1, v0, :cond_22

    .line 262
    invoke-static {}, Landroid/bluetooth/le/AdvertiseSettings;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setTxPowerLevel: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    iput p1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mTxPowerLevel:I

    .line 264
    return-object p0

    .line 260
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown tx power level "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setVendorInterval(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;
    .registers 6
    .param p1, "interval"    # I

    .line 330
    int-to-double v0, p1

    const-wide/high16 v2, 0x3fe4000000000000L    # 0.625

    div-double/2addr v0, v2

    double-to-int p1, v0

    .line 331
    const/16 v0, 0x20

    if-lt p1, v0, :cond_e

    const v0, 0xffffff

    if-le p1, v0, :cond_29

    .line 333
    :cond_e
    invoke-static {}, Landroid/bluetooth/le/AdvertiseSettings;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "vendorInterval invalid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    const/4 p1, 0x0

    .line 336
    :cond_29
    invoke-static {}, Landroid/bluetooth/le/AdvertiseSettings;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setVendorInterval: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    iput p1, p0, Landroid/bluetooth/le/AdvertiseSettings$Builder;->mVendorInterval:I

    .line 338
    return-object p0
.end method
