.class public final Landroid/health/connect/datatypes/Device;
.super Ljava/lang/Object;
.source "Device.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/datatypes/Device$DeviceType;,
        Landroid/health/connect/datatypes/Device$Builder;
    }
.end annotation


# static fields
.field public static final whitelist DEVICE_TYPE_CHEST_STRAP:I = 0x7

.field public static final whitelist DEVICE_TYPE_CONSUMER_MEDICAL_DEVICE:I = 0x9

.field public static final whitelist DEVICE_TYPE_FITNESS_BAND:I = 0x6

.field public static final whitelist DEVICE_TYPE_FITNESS_EQUIPMENT:I = 0xd

.field public static final whitelist DEVICE_TYPE_FITNESS_MACHINE:I = 0xc

.field public static final whitelist DEVICE_TYPE_GLASSES:I = 0xa

.field public static final whitelist DEVICE_TYPE_HEAD_MOUNTED:I = 0x5

.field public static final whitelist DEVICE_TYPE_HEARABLE:I = 0xb

.field public static final whitelist DEVICE_TYPE_METER:I = 0xf

.field public static final whitelist DEVICE_TYPE_PHONE:I = 0x2

.field public static final whitelist DEVICE_TYPE_PORTABLE_COMPUTER:I = 0xe

.field public static final whitelist DEVICE_TYPE_RING:I = 0x4

.field public static final whitelist DEVICE_TYPE_SCALE:I = 0x3

.field public static final whitelist DEVICE_TYPE_SMART_DISPLAY:I = 0x8

.field public static final whitelist DEVICE_TYPE_UNKNOWN:I = 0x0

.field public static final whitelist DEVICE_TYPE_WATCH:I = 0x1

.field public static final blacklist VALID_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDisplayName:Ljava/lang/String;

.field private final blacklist mManufacturer:Ljava/lang/String;

.field private final blacklist mModel:Ljava/lang/String;

.field private final blacklist mType:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 10

    .line 302
    nop

    .line 305
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 306
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 307
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 308
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 309
    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 310
    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 311
    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 312
    const/4 v0, 0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 313
    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array/range {v1 .. v9}, [Ljava/lang/Integer;

    move-result-object v0

    .line 304
    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 314
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->newDeviceTypes()Z

    move-result v1

    if-eqz v1, :cond_71

    .line 315
    nop

    .line 316
    const/16 v1, 0x9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 317
    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 318
    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 319
    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 320
    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 321
    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 322
    const/16 v1, 0xf

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [Ljava/lang/Integer;

    move-result-object v1

    .line 315
    invoke-static {v1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    goto :goto_75

    .line 323
    :cond_71
    invoke-static {}, Ljava/util/stream/Stream;->empty()Ljava/util/stream/Stream;

    move-result-object v1

    .line 303
    :goto_75
    invoke-static {v0, v1}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 324
    invoke-static {}, Ljava/util/stream/Collectors;->toUnmodifiableSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    sput-object v0, Landroid/health/connect/datatypes/Device;->VALID_TYPES:Ljava/util/Set;

    .line 302
    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 7
    .param p1, "manufacturer"    # Ljava/lang/String;
    .param p2, "model"    # Ljava/lang/String;
    .param p3, "type"    # I
    .param p4, "displayName"    # Ljava/lang/String;

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    sget-object v0, Landroid/health/connect/datatypes/Device;->VALID_TYPES:Ljava/util/Set;

    const-class v1, Landroid/health/connect/datatypes/Device$DeviceType;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v0, v1}, Landroid/health/connect/datatypes/validation/ValidationUtils;->validateIntDefValue(ILjava/util/Set;Ljava/lang/String;)V

    .line 220
    iput-object p1, p0, Landroid/health/connect/datatypes/Device;->mManufacturer:Ljava/lang/String;

    .line 221
    iput-object p2, p0, Landroid/health/connect/datatypes/Device;->mModel:Ljava/lang/String;

    .line 222
    iput p3, p0, Landroid/health/connect/datatypes/Device;->mType:I

    .line 223
    iput-object p4, p0, Landroid/health/connect/datatypes/Device;->mDisplayName:Ljava/lang/String;

    .line 224
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Landroid/health/connect/datatypes/Device-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/health/connect/datatypes/Device;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "object"    # Ljava/lang/Object;

    .line 267
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 268
    :cond_4
    instance-of v1, p1, Landroid/health/connect/datatypes/Device;

    const/4 v2, 0x0

    if-eqz v1, :cond_72

    move-object v1, p1

    check-cast v1, Landroid/health/connect/datatypes/Device;

    .line 269
    .local v1, "other":Landroid/health/connect/datatypes/Device;
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->deviceDataProvidersApi()Z

    move-result v3

    if-eqz v3, :cond_49

    .line 270
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getType()I

    move-result v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getType()I

    move-result v4

    if-ne v3, v4, :cond_47

    .line 271
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getManufacturer()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getManufacturer()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    .line 272
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getModel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getModel()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    .line 273
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    goto :goto_48

    :cond_47
    move v0, v2

    .line 270
    :goto_48
    return v0

    .line 275
    :cond_49
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getType()I

    move-result v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getType()I

    move-result v4

    if-ne v3, v4, :cond_70

    .line 276
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getManufacturer()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getManufacturer()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_70

    .line 277
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getModel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/health/connect/datatypes/Device;->getModel()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_70

    goto :goto_71

    :cond_70
    move v0, v2

    .line 275
    :goto_71
    return v0

    .line 279
    .end local v1    # "other":Landroid/health/connect/datatypes/Device;
    :cond_72
    return v2
.end method

.method public blacklist getDisplayName()Ljava/lang/String;
    .registers 2

    .line 256
    iget-object v0, p0, Landroid/health/connect/datatypes/Device;->mDisplayName:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getManufacturer()Ljava/lang/String;
    .registers 2

    .line 231
    iget-object v0, p0, Landroid/health/connect/datatypes/Device;->mManufacturer:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getModel()Ljava/lang/String;
    .registers 2

    .line 239
    iget-object v0, p0, Landroid/health/connect/datatypes/Device;->mModel:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getType()I
    .registers 2

    .line 247
    iget v0, p0, Landroid/health/connect/datatypes/Device;->mType:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 289
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->deviceDataProvidersApi()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 290
    nop

    .line 291
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getManufacturer()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getModel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 290
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0

    .line 293
    :cond_24
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getManufacturer()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getModel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/health/connect/datatypes/Device;->getType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
