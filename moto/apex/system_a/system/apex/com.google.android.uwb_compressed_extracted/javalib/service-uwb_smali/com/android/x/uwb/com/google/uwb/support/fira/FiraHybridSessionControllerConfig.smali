.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraHybridSessionControllerConfig.java"


# instance fields
.field private final mNumberOfPhases:I

.field private final mPhaseList:Ljava/util/List;


# direct methods
.method private constructor <init>(ILjava/util/List;)V
    .registers 3

    .line 63
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 64
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->mNumberOfPhases:I

    .line 65
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->mPhaseList:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(ILjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$1;)V
    .registers 4

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;-><init>(ILjava/util/List;)V

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 75
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 77
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;
    .registers 3

    .line 114
    const-string v0, "bundle_version"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    .line 116
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;

    move-result-object p0

    return-object p0

    .line 118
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

    .line 87
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 88
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 89
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;
    .registers 13

    .line 123
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;-><init>()V

    .line 126
    const-string v1, "number_of_phases"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 127
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;->setNumberOfPhases(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;

    .line 129
    const-string v2, "phase_list"

    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->intArrayToByteArray([I)[B

    move-result-object p0

    .line 130
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 131
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    :goto_22
    if-ge v2, v1, :cond_53

    .line 134
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    .line 135
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    .line 136
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    .line 137
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    int-to-byte v7, v3

    and-int/lit8 v3, v7, 0x1

    if-nez v3, :cond_3b

    const/4 v3, 0x2

    goto :goto_3d

    :cond_3b
    const/16 v3, 0x8

    .line 142
    :goto_3d
    new-instance v8, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;

    .line 147
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v9

    invoke-static {v9, v10, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->longToUwbAddress(JI)Landroid/uwb/UwbAddress;

    move-result-object v3

    move-object v11, v8

    move-object v8, v3

    move-object v3, v11

    invoke-direct/range {v3 .. v8}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;-><init>(ISSBLandroid/uwb/UwbAddress;)V

    .line 150
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;->addPhaseList(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 152
    :cond_53
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;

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

    .line 55
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->mNumberOfPhases:I

    return p0
.end method

.method public getPhaseList()Ljava/util/List;
    .registers 1

    .line 59
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->mPhaseList:Ljava/util/List;

    return-object p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 95
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 96
    const-string v1, "bundle_version"

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 97
    const-string v1, "number_of_phases"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->mNumberOfPhases:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 99
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->mNumberOfPhases:I

    mul-int/lit8 v1, v1, 0x14

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 100
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 101
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->mPhaseList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_27
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;

    .line 102
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getSessionId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 103
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getStartSlotIndex()S

    move-result v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 104
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getEndSlotIndex()S

    move-result v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 105
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getMessageControl()B

    move-result v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 106
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->getMacAddress()Landroid/uwb/UwbAddress;

    move-result-object v2

    invoke-static {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    goto :goto_27

    .line 109
    :cond_5b
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "phase_list"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
