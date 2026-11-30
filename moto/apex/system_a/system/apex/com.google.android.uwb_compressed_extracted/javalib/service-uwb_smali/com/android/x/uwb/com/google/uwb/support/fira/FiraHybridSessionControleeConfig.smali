.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraHybridSessionControleeConfig.java"


# instance fields
.field private final mNumberOfPhases:I

.field private final mPhaseList:Ljava/util/List;


# direct methods
.method private constructor <init>(ILjava/util/List;)V
    .registers 3

    .line 56
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 57
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->mNumberOfPhases:I

    .line 58
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->mPhaseList:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(ILjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$1;)V
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;-><init>(ILjava/util/List;)V

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 67
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 69
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;
    .registers 3

    .line 102
    const-string v0, "bundle_version"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    .line 104
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;

    move-result-object p0

    return-object p0

    .line 106
    :cond_e
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static intArrayToByteArray([I)[B
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 79
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 80
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 81
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;
    .registers 6

    .line 111
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;-><init>()V

    .line 114
    const-string v1, "number_of_phases"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 115
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;->setNumberOfPhases(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;

    .line 117
    const-string v2, "phase_list"

    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->intArrayToByteArray([I)[B

    move-result-object p0

    .line 118
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 119
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    :goto_22
    if-ge v2, v1, :cond_33

    .line 122
    new-instance v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;

    .line 123
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    invoke-direct {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;-><init>(I)V

    .line 124
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;->addPhaseList(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 126
    :cond_33
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getNumberOfPhases()I
    .registers 1

    .line 48
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->mNumberOfPhases:I

    return p0
.end method

.method public getPhaseList()Ljava/util/List;
    .registers 1

    .line 52
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->mPhaseList:Ljava/util/List;

    return-object p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 87
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 88
    const-string v1, "bundle_version"

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 89
    const-string v1, "number_of_phases"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->mNumberOfPhases:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 91
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->mNumberOfPhases:I

    mul-int/lit8 v1, v1, 0x8

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 92
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 93
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->mPhaseList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_27
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;

    .line 94
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;->getSessionHandle()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_27

    .line 97
    :cond_3b
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "phase_list"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
