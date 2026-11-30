.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraDataTransferPhaseConfig.java"


# instance fields
.field private final mDataTransferControl:B

.field private final mDataTransferPhaseManagementList:Ljava/util/List;

.field private final mDtpcmRepetition:B


# direct methods
.method private constructor <init>(BBLjava/util/List;)V
    .registers 4

    .line 69
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 70
    iput-byte p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDtpcmRepetition:B

    .line 71
    iput-byte p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDataTransferControl:B

    .line 72
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDataTransferPhaseManagementList:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(BBLjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$1;)V
    .registers 5

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;-><init>(BBLjava/util/List;)V

    return-void
.end method

.method static synthetic access$000(B)Z
    .registers 1

    .line 34
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->isSlotBitmapDisabled(B)Z

    move-result p0

    return p0
.end method

.method protected static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 122
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 124
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;
    .registers 3

    .line 146
    const-string v0, "bundle_version"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    .line 148
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;

    move-result-object p0

    return-object p0

    .line 150
    :cond_e
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method protected static intArrayToByteArray([I)[B
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 134
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 135
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 136
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method private static isSlotBitmapDisabled(B)Z
    .registers 2

    .line 0
    const/4 v0, 0x7

    if-ne p0, v0, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;
    .registers 13

    .line 155
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;-><init>()V

    .line 157
    const-string v1, "dtpcm_repetition"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->setDtpcmRepetition(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;

    .line 158
    const-string v1, "data_transfer_control"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    int-to-byte v1, v1

    and-int/lit8 v2, v1, 0x1

    int-to-byte v2, v2

    .line 161
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->setMacAddressMode(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;

    and-int/lit8 v1, v1, 0xf

    const/4 v3, 0x1

    shr-int/2addr v1, v3

    int-to-byte v1, v1

    .line 164
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->setSlotBitmapSize(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;

    shl-int/2addr v3, v1

    .line 167
    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->isSlotBitmapDisabled(B)Z

    move-result v1

    .line 169
    const-string v4, "mac_address"

    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_34

    .line 170
    new-array v4, v5, [J

    .line 172
    :cond_34
    const-string v6, "stop_data_transfer"

    invoke-virtual {p0, v6}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v6

    invoke-static {v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->intArrayToByteArray([I)[B

    move-result-object v6

    .line 173
    array-length v7, v6

    array-length v8, v4

    if-lt v7, v8, :cond_a3

    .line 178
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 180
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    if-nez v1, :cond_73

    .line 183
    const-string v9, "slot_bitmap"

    invoke-virtual {p0, v9}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->intArrayToByteArray([I)[B

    move-result-object p0

    .line 184
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 186
    :goto_5c
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v9

    if-eqz v9, :cond_73

    .line 187
    new-array v9, v3, [B

    .line 188
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v10

    invoke-static {v3, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 189
    invoke-virtual {p0, v9, v5, v10}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 190
    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5c

    :cond_73
    if-nez v2, :cond_77

    const/4 p0, 0x2

    goto :goto_79

    :cond_77
    const/16 p0, 0x8

    :goto_79
    move v2, v5

    .line 198
    :goto_7a
    array-length v3, v4

    if-ge v2, v3, :cond_9b

    .line 199
    new-instance v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;

    aget-wide v9, v4, v2

    .line 200
    invoke-static {v9, v10, p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->longToUwbAddress(JI)Landroid/uwb/UwbAddress;

    move-result-object v9

    if-eqz v1, :cond_8a

    .line 201
    new-array v10, v5, [B

    goto :goto_90

    :cond_8a
    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    :goto_90
    aget-byte v11, v6, v2

    invoke-direct {v3, v9, v10, v11}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;-><init>(Landroid/uwb/UwbAddress;[BB)V

    .line 199
    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7a

    .line 205
    :cond_9b
    invoke-virtual {v0, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->setDataTransferPhaseManagementList(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;

    .line 207
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;

    move-result-object p0

    return-object p0

    .line 174
    :cond_a3
    const-string p0, "stop data transfer and macAddress array lengthmismatch"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getDataTransferControl()B
    .registers 1

    .line 61
    iget-byte p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDataTransferControl:B

    return p0
.end method

.method public getDataTransferPhaseManagementList()Ljava/util/List;
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDataTransferPhaseManagementList:Ljava/util/List;

    return-object p0
.end method

.method public getDtpcmRepetition()B
    .registers 1

    .line 57
    iget-byte p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDtpcmRepetition:B

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 12

    .line 77
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 78
    const-string v1, "bundle_version"

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 79
    const-string v1, "dtpcm_repetition"

    iget-byte v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDtpcmRepetition:B

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 80
    const-string v1, "data_transfer_control"

    iget-byte v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDataTransferControl:B

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 82
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDataTransferPhaseManagementList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 83
    new-array v2, v1, [J

    .line 85
    iget-byte v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDataTransferControl:B

    and-int/lit8 v3, v3, 0xf

    const/4 v4, 0x1

    shr-int/2addr v3, v4

    int-to-byte v3, v3

    .line 86
    invoke-static {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->isSlotBitmapDisabled(B)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_33

    move v4, v6

    goto :goto_34

    :cond_33
    shl-int/2addr v4, v3

    :goto_34
    mul-int/2addr v4, v1

    .line 89
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 90
    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 92
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 96
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->mDataTransferPhaseManagementList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_49
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_73

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;

    add-int/lit8 v8, v6, 0x1

    .line 98
    invoke-virtual {v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->getUwbAddress()Landroid/uwb/UwbAddress;

    move-result-object v9

    .line 97
    invoke-static {v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v9

    aput-wide v9, v2, v6

    if-nez v5, :cond_6a

    .line 100
    invoke-virtual {v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->getSlotBitMap()[B

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 102
    :cond_6a
    invoke-virtual {v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig$FiraDataTransferPhaseManagementList;->getStopDataTransfer()B

    move-result v6

    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move v6, v8

    goto :goto_49

    .line 105
    :cond_73
    const-string p0, "mac_address"

    invoke-virtual {v0, p0, v2}, Landroid/os/PersistableBundle;->putLongArray(Ljava/lang/String;[J)V

    .line 107
    invoke-static {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->isSlotBitmapDisabled(B)Z

    move-result p0

    if-nez p0, :cond_8b

    .line 108
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v2, "slot_bitmap"

    invoke-virtual {v0, v2, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 111
    :cond_8b
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfig;->byteArrayToIntArray([B)[I

    move-result-object p0

    .line 110
    const-string v1, "stop_data_transfer"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
