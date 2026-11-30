.class public final Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;
.super Ljava/lang/Object;
.source "UnknownFieldSetLite.java"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;


# instance fields
.field private count:I

.field private isMutable:Z

.field private memoizedSerializedSize:I

.field private objects:[Ljava/lang/Object;

.field private tags:[I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 29
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    const/4 v1, 0x0

    new-array v2, v1, [I

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2, v3, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;-><init>(I[I[Ljava/lang/Object;Z)V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    return-void
.end method

.method private constructor <init>()V
    .registers 5

    const/16 v0, 0x8

    .line 76
    new-array v1, v0, [I

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {p0, v3, v1, v0, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;-><init>(I[I[Ljava/lang/Object;Z)V

    return-void
.end method

.method private constructor <init>(I[I[Ljava/lang/Object;Z)V
    .registers 6

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 69
    iput v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->memoizedSerializedSize:I

    .line 81
    iput p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    .line 82
    iput-object p2, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    .line 83
    iput-object p3, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 84
    iput-boolean p4, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->isMutable:Z

    return-void
.end method

.method private ensureCapacity(I)V
    .registers 5

    .line 379
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    array-length v1, v0

    if-le p1, v1, :cond_21

    .line 381
    iget v1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    div-int/lit8 v2, v1, 0x2

    add-int/2addr v1, v2

    if-ge v1, p1, :cond_d

    goto :goto_e

    :cond_d
    move p1, v1

    :goto_e
    const/16 v1, 0x8

    if-ge p1, v1, :cond_13

    move p1, v1

    .line 393
    :cond_13
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    .line 394
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    :cond_21
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;
    .registers 1

    .line 38
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    return-object v0
.end method

.method private static hashCode([II)I
    .registers 5

    const/16 v0, 0x11

    const/4 v1, 0x0

    :goto_3
    if-ge v1, p1, :cond_d

    mul-int/lit8 v0, v0, 0x1f

    .line 328
    aget v2, p0, v1

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_d
    return v0
.end method

.method private static hashCode([Ljava/lang/Object;I)I
    .registers 5

    const/16 v0, 0x11

    const/4 v1, 0x0

    :goto_3
    if-ge v1, p1, :cond_11

    mul-int/lit8 v0, v0, 0x1f

    .line 336
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_11
    return v0
.end method

.method static mutableCopyOf(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;
    .registers 8

    .line 51
    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    iget v1, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    add-int/2addr v0, v1

    .line 52
    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    .line 53
    iget-object v2, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    iget v3, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    iget v4, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    const/4 v5, 0x0

    invoke-static {v2, v5, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 54
    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    .line 55
    iget-object v3, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    iget p1, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    invoke-static {v3, v5, v2, p0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 56
    new-instance p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;-><init>(I[I[Ljava/lang/Object;Z)V

    return-object p0
.end method

.method static newInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;
    .registers 1

    .line 43
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;-><init>()V

    return-object v0
.end method

.method private static objectsEquals([Ljava/lang/Object;[Ljava/lang/Object;I)Z
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v1, p2, :cond_12

    .line 294
    aget-object v2, p0, v1

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    return v0

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_12
    const/4 p0, 0x1

    return p0
.end method

.method private static tagsEquals([I[II)Z
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v1, p2, :cond_e

    .line 285
    aget v2, p0, v1

    aget v3, p1, v1

    if-eq v2, v3, :cond_b

    return v0

    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_e
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method checkMutable()V
    .registers 1

    .line 100
    iget-boolean p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->isMutable:Z

    if-eqz p0, :cond_5

    return-void

    .line 101
    :cond_5
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 311
    :cond_8
    instance-of v2, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    if-nez v2, :cond_d

    return v1

    .line 315
    :cond_d
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    .line 316
    iget v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    iget v3, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    if-ne v2, v3, :cond_2d

    iget-object v3, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    iget-object v4, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    .line 317
    invoke-static {v3, v4, v2}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tagsEquals([I[II)Z

    move-result v2

    if-eqz v2, :cond_2d

    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget-object p1, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    .line 318
    invoke-static {v2, p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objectsEquals([Ljava/lang/Object;[Ljava/lang/Object;I)Z

    move-result p0

    if-nez p0, :cond_2c

    goto :goto_2d

    :cond_2c
    return v0

    :cond_2d
    :goto_2d
    return v1
.end method

.method public hashCode()I
    .registers 4

    .line 345
    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    const/16 v1, 0x20f

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 346
    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    invoke-static {v2, v0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->hashCode([II)I

    move-result v0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 347
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    invoke-static {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->hashCode([Ljava/lang/Object;I)I

    move-result p0

    add-int/2addr v1, p0

    return v1
.end method

.method public makeImmutable()V
    .registers 2

    .line 93
    iget-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->isMutable:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->isMutable:Z

    :cond_7
    return-void
.end method

.method mergeFrom(Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;)Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;
    .registers 8

    .line 482
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-object p0

    .line 486
    :cond_b
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->checkMutable()V

    .line 487
    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    iget v1, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    add-int/2addr v0, v1

    .line 488
    invoke-direct {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->ensureCapacity(I)V

    .line 489
    iget-object v1, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    iget v3, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    iget v4, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    const/4 v5, 0x0

    invoke-static {v1, v5, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 490
    iget-object v1, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    iget v3, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    iget p1, p1, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    invoke-static {v1, v5, v2, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 491
    iput v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    return-object p0
.end method

.method final printWithIndent(Ljava/lang/StringBuilder;I)V
    .registers 6

    const/4 v0, 0x0

    .line 361
    :goto_1
    iget v1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    if-ge v0, v1, :cond_1b

    .line 362
    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    aget v1, v1, v0

    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    .line 363
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-static {p1, p2, v1, v2}, Lcom/android/server/deviceconfig/internal/protobuf/MessageLiteToString;->printField(Ljava/lang/StringBuilder;ILjava/lang/String;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    return-void
.end method

.method storeField(ILjava/lang/Object;)V
    .registers 5

    .line 369
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->checkMutable()V

    .line 370
    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->ensureCapacity(I)V

    .line 372
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->tags:[I

    iget v1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    aput p1, v0, v1

    .line 373
    iget-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    aput-object p2, p1, v1

    add-int/lit8 v1, v1, 0x1

    .line 374
    iput v1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnknownFieldSetLite;->count:I

    return-void
.end method
