.class public Lcom/fingerprints/extension/util/FpcError;
.super Ljava/lang/Object;
.source "FpcError.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/util/FpcError$Error;
    }
.end annotation


# static fields
.field private static final ERROR_BITS:I = 0x1

.field private static final ERROR_MASK:I = -0x80000000

.field private static final EXTERNAL_BITS:I = 0x6

.field private static final EXTERNAL_MASK:I = 0x3f00000

.field private static final EXTRA_BITS:I = 0xe

.field private static final EXTRA_MASK:I = 0x3fff

.field private static final FPC_ERROR_MSB_OFFSET_ERROR_MASK:I = 0x8000000

.field private static final INTERNAL_BITS:I = 0x6

.field private static final INTERNAL_MASK:I = 0xfc000

.field private static final MAX_ERROR:I = 0x1

.field private static final MAX_EXTERNAL:I = 0x3f

.field private static final MAX_EXTRA:I = 0x3fff

.field private static final MAX_INTERNAL:I = 0x3f

.field private static final MAX_MODULE:I = 0x1f

.field private static final MODULE_BITS:I = 0x5

.field private static final MODULE_ID_RESERVED:I = 0x1f

.field private static final MODULE_ID_RESERVED_MIN:I = 0x0

.field private static final MODULE_MASK:I = 0x7c000000

.field private static final MSB_OFFSET_ERROR:I = 0x1f

.field private static final MSB_OFFSET_EXTERNAL:I = 0x14

.field private static final MSB_OFFSET_EXTRA:I = 0x0

.field private static final MSB_OFFSET_INTERNAL:I = 0xe

.field private static final MSB_OFFSET_MODULE:I = 0x1a

.field private static final SHIFT_ERROR:I = 0x0

.field private static final SHIFT_EXTERNAL:I = 0x6

.field private static final SHIFT_EXTRA:I = 0x12

.field private static final SHIFT_INTERNAL:I = 0xc

.field private static final SHIFT_MODULE:I = 0x1


# instance fields
.field private final FPC_MODULE_ID_ACCESS:I

.field private final FPC_MODULE_ID_BIO_INTERFACE:I

.field private final FPC_MODULE_ID_CLIENT:I

.field private final FPC_MODULE_ID_CONFIG:I

.field private final FPC_MODULE_ID_DB:I

.field private final FPC_MODULE_ID_NAVIGATION:I

.field private final FPC_MODULE_ID_PERIPHIALS:I

.field private final FPC_MODULE_ID_SENSOR:I

.field private final FPC_MODULE_ID_SENSOR_INTERFACE:I

.field private final FPC_MODULE_ID_SETTINGS:I

.field private final FPC_MODULE_ID_TA:I

.field private mFpcClientError:Lcom/fingerprints/extension/util/FpcClientError;

.field private mFpcError:I

.field private mFpcSensorAccessError:Lcom/fingerprints/extension/util/FpcSensorAccessError;

.field private mFpcSensorBioInterfaceError:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError;

.field private mFpcSensorConfigError:Lcom/fingerprints/extension/util/FpcSensorConfigError;

.field private mFpcSensorDriverError:Lcom/fingerprints/extension/util/FpcSensorDriverError;

.field private mFpcSensorInterfaceError:Lcom/fingerprints/extension/util/FpcSensorInterfaceError;

.field private mFpcSensorSettingsError:Lcom/fingerprints/extension/util/FpcSensorSettingsError;


# direct methods
.method public constructor <init>(I)V
    .registers 3
    .param p1, "fpcError"    # I

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    const/4 v0, 0x1

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_SENSOR:I

    .line 160
    const/4 v0, 0x2

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_SETTINGS:I

    .line 161
    const/4 v0, 0x3

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_ACCESS:I

    .line 162
    const/4 v0, 0x4

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_CONFIG:I

    .line 163
    const/4 v0, 0x5

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_PERIPHIALS:I

    .line 164
    const/16 v0, 0x19

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_DB:I

    .line 165
    const/16 v0, 0x1a

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_TA:I

    .line 166
    const/16 v0, 0x1b

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_NAVIGATION:I

    .line 167
    const/16 v0, 0x1c

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_BIO_INTERFACE:I

    .line 168
    const/16 v0, 0x1d

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_SENSOR_INTERFACE:I

    .line 169
    const/16 v0, 0x1e

    iput v0, p0, Lcom/fingerprints/extension/util/FpcError;->FPC_MODULE_ID_CLIENT:I

    .line 185
    iput p1, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcError:I

    .line 186
    return-void
.end method

.method private getExternal()I
    .registers 3

    .line 209
    iget v0, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcError:I

    const/high16 v1, 0x3f00000

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x14

    return v0
.end method

.method private getExtra()I
    .registers 2

    .line 230
    iget v0, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcError:I

    and-int/lit16 v0, v0, 0x3fff

    shr-int/lit8 v0, v0, 0x0

    return v0
.end method

.method private getInternal()I
    .registers 3

    .line 223
    iget v0, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcError:I

    const v1, 0xfc000

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0xe

    return v0
.end method

.method private getModuleId()I
    .registers 3

    .line 216
    iget v0, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcError:I

    const/high16 v1, 0x7c000000

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x1a

    return v0
.end method

.method private isLegacyFormat()Z
    .registers 3

    .line 237
    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getModuleId()I

    move-result v0

    if-eqz v0, :cond_11

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getModuleId()I

    move-result v0

    const/16 v1, 0x1f

    if-ne v0, v1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    :goto_12
    return v0
.end method


# virtual methods
.method public describe()Ljava/lang/String;
    .registers 3

    .line 254
    invoke-virtual {p0}, Lcom/fingerprints/extension/util/FpcError;->getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcError$Error;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/fingerprints/extension/util/FpcError;->getErrorCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s(%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getErrorCode()I
    .registers 2

    .line 244
    iget v0, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcError:I

    return v0
.end method

.method public getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;
    .registers 2

    .line 197
    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->isLegacyFormat()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 198
    iget v0, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcError:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/FpcError$Error;->fromInteger(I)Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v0

    .local v0, "result":Lcom/fingerprints/extension/util/FpcError$Error;
    goto :goto_21

    .line 200
    .end local v0    # "result":Lcom/fingerprints/extension/util/FpcError$Error;
    :cond_d
    invoke-virtual {p0}, Lcom/fingerprints/extension/util/FpcError;->isError()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getExternal()I

    move-result v0

    neg-int v0, v0

    goto :goto_1d

    :cond_19
    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getExternal()I

    move-result v0

    :goto_1d
    invoke-static {v0}, Lcom/fingerprints/extension/util/FpcError$Error;->fromInteger(I)Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v0

    .line 202
    .restart local v0    # "result":Lcom/fingerprints/extension/util/FpcError$Error;
    :goto_21
    return-object v0
.end method

.method public getExternalErrorCode()Ljava/lang/String;
    .registers 3

    .line 258
    const/4 v0, 0x3

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getModuleId()I

    move-result v1

    if-ne v0, v1, :cond_26

    .line 259
    new-instance v0, Lcom/fingerprints/extension/util/FpcSensorAccessError;

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/FpcSensorAccessError;-><init>(I)V

    iput-object v0, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcSensorAccessError:Lcom/fingerprints/extension/util/FpcSensorAccessError;

    .line 260
    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/FpcSensorAccessError;->isNoSensorConnectedError(I)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 261
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "No sensor connected!"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 264
    :cond_26
    invoke-virtual {p0}, Lcom/fingerprints/extension/util/FpcError;->getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getModuleInternalError()Ljava/lang/String;
    .registers 5

    .line 268
    const/4 v0, 0x0

    .line 269
    .local v0, "out":Ljava/lang/String;
    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getModuleId()I

    move-result v1

    const-string v2, "%s"

    sparse-switch v1, :sswitch_data_e4

    .line 299
    invoke-virtual {p0}, Lcom/fingerprints/extension/util/FpcError;->getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcError$Error;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_e2

    .line 295
    :sswitch_1c
    new-instance v1, Lcom/fingerprints/extension/util/FpcClientError;

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v3

    invoke-direct {v1, v3}, Lcom/fingerprints/extension/util/FpcClientError;-><init>(I)V

    iput-object v1, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcClientError:Lcom/fingerprints/extension/util/FpcClientError;

    .line 296
    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcClientError;->getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcClientError$Error;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcClientError$Error;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 297
    goto/16 :goto_e2

    .line 291
    :sswitch_39
    new-instance v1, Lcom/fingerprints/extension/util/FpcSensorInterfaceError;

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v3

    invoke-direct {v1, v3}, Lcom/fingerprints/extension/util/FpcSensorInterfaceError;-><init>(I)V

    iput-object v1, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcSensorInterfaceError:Lcom/fingerprints/extension/util/FpcSensorInterfaceError;

    .line 292
    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorInterfaceError;->getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorInterfaceError$Error;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorInterfaceError$Error;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 293
    goto/16 :goto_e2

    .line 287
    :sswitch_56
    new-instance v1, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError;

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v3

    invoke-direct {v1, v3}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError;-><init>(I)V

    iput-object v1, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcSensorBioInterfaceError:Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError;

    .line 288
    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError;->getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorBioInterfaceError$Error;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 289
    goto :goto_e2

    .line 283
    :sswitch_72
    new-instance v1, Lcom/fingerprints/extension/util/FpcSensorConfigError;

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v3

    invoke-direct {v1, v3}, Lcom/fingerprints/extension/util/FpcSensorConfigError;-><init>(I)V

    iput-object v1, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcSensorConfigError:Lcom/fingerprints/extension/util/FpcSensorConfigError;

    .line 284
    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorConfigError;->getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorConfigError$Error;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 285
    goto :goto_e2

    .line 279
    :sswitch_8e
    new-instance v1, Lcom/fingerprints/extension/util/FpcSensorAccessError;

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v3

    invoke-direct {v1, v3}, Lcom/fingerprints/extension/util/FpcSensorAccessError;-><init>(I)V

    iput-object v1, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcSensorAccessError:Lcom/fingerprints/extension/util/FpcSensorAccessError;

    .line 280
    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorAccessError;->getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorAccessError$Error;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 281
    goto :goto_e2

    .line 275
    :sswitch_aa
    new-instance v1, Lcom/fingerprints/extension/util/FpcSensorSettingsError;

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v3

    invoke-direct {v1, v3}, Lcom/fingerprints/extension/util/FpcSensorSettingsError;-><init>(I)V

    iput-object v1, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcSensorSettingsError:Lcom/fingerprints/extension/util/FpcSensorSettingsError;

    .line 276
    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorSettingsError;->getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorSettingsError$Error;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 277
    goto :goto_e2

    .line 271
    :sswitch_c6
    new-instance v1, Lcom/fingerprints/extension/util/FpcSensorDriverError;

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v3

    invoke-direct {v1, v3}, Lcom/fingerprints/extension/util/FpcSensorDriverError;-><init>(I)V

    iput-object v1, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcSensorDriverError:Lcom/fingerprints/extension/util/FpcSensorDriverError;

    .line 272
    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorDriverError;->getModuleInternalEnum()Lcom/fingerprints/extension/util/FpcSensorDriverError$Error;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fingerprints/extension/util/FpcSensorDriverError$Error;->name()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 273
    nop

    .line 302
    :goto_e2
    return-object v0

    nop

    :sswitch_data_e4
    .sparse-switch
        0x1 -> :sswitch_c6
        0x2 -> :sswitch_aa
        0x3 -> :sswitch_8e
        0x4 -> :sswitch_72
        0x1c -> :sswitch_56
        0x1d -> :sswitch_39
        0x1e -> :sswitch_1c
    .end sparse-switch
.end method

.method public isError()Z
    .registers 3

    .line 192
    iget v0, p0, Lcom/fingerprints/extension/util/FpcError;->mFpcError:I

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    .line 248
    nop

    .line 249
    invoke-virtual {p0}, Lcom/fingerprints/extension/util/FpcError;->getErrorCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/fingerprints/extension/util/FpcError;->isError()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getExternal()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 250
    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getModuleId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getInternal()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {p0}, Lcom/fingerprints/extension/util/FpcError;->getExtra()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0}, Lcom/fingerprints/extension/util/FpcError;->getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcError$Error;->name()Ljava/lang/String;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object v0

    .line 248
    const-string v1, "FpcError(0x%08X): isError:%b, external=%d, module id=%d, internal=%d, extra=%d, value=%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
