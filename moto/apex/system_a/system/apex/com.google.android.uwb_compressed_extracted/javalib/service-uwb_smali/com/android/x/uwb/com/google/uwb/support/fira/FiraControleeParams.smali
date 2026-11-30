.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraControleeParams.java"


# instance fields
.field private final mAction:I

.field private final mAddressList:[Landroid/uwb/UwbAddress;

.field private final mSubSessionIdList:[I

.field private final mSubSessionKeyList:[B


# direct methods
.method private constructor <init>(I[Landroid/uwb/UwbAddress;[I[B)V
    .registers 5

    .line 53
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 54
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mAction:I

    .line 55
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mAddressList:[Landroid/uwb/UwbAddress;

    .line 56
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mSubSessionIdList:[I

    .line 57
    iput-object p4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mSubSessionKeyList:[B

    return-void
.end method

.method synthetic constructor <init>(I[Landroid/uwb/UwbAddress;[I[BLcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$1;)V
    .registers 6

    .line 35
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;-><init>(I[Landroid/uwb/UwbAddress;[I[B)V

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 94
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 96
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;
    .registers 3

    .line 136
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 140
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 142
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;

    move-result-object p0

    return-object p0

    .line 145
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 137
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static intArrayToByteArray([I)[B
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 106
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 107
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 108
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;
    .registers 9

    .line 150
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;-><init>()V

    .line 151
    const-string v1, "action"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 152
    const-string v3, "mac_address_mode"

    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_17

    const/16 v4, 0x8

    .line 157
    :cond_17
    const-string v3, "address_list"

    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v3

    .line 158
    array-length v5, v3

    new-array v5, v5, [Landroid/uwb/UwbAddress;

    .line 159
    :goto_20
    array-length v6, v3

    if-ge v2, v6, :cond_2e

    .line 160
    aget-wide v6, v3, v2

    invoke-static {v6, v7, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->longToUwbAddress(JI)Landroid/uwb/UwbAddress;

    move-result-object v6

    aput-object v6, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 162
    :cond_2e
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;->setAction(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;

    .line 163
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;->setAddressList([Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;

    .line 164
    const-string v1, "sub_session_id_list"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;->setSubSessionIdList([I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;

    .line 165
    const-string v1, "sub_session_key_list"

    .line 166
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->intArrayToByteArray([I)[B

    move-result-object p0

    .line 165
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;->setSubSessionKeyList([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;

    .line 167
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAction()I
    .registers 1

    .line 67
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mAction:I

    return p0
.end method

.method public getAddressList()[Landroid/uwb/UwbAddress;
    .registers 1

    .line 72
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mAddressList:[Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getSubSessionIdList()[I
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mSubSessionIdList:[I

    return-object p0
.end method

.method public getSubSessionKeyList()[B
    .registers 1

    .line 85
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mSubSessionKeyList:[B

    return-object p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 12

    .line 115
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 116
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mAddressList:[Landroid/uwb/UwbAddress;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    const-string v1, "action"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mAction:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 119
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mAddressList:[Landroid/uwb/UwbAddress;

    array-length v2, v1

    new-array v2, v2, [J

    .line 121
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_19
    if-ge v5, v3, :cond_29

    aget-object v7, v1, v5

    add-int/lit8 v8, v6, 0x1

    .line 122
    invoke-static {v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v9

    aput-wide v9, v2, v6

    add-int/lit8 v5, v5, 0x1

    move v6, v8

    goto :goto_19

    .line 125
    :cond_29
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mAddressList:[Landroid/uwb/UwbAddress;

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/uwb/UwbAddress;->size()I

    move-result v1

    const/16 v3, 0x8

    if-ne v1, v3, :cond_36

    const/4 v4, 0x2

    .line 128
    :cond_36
    const-string v1, "mac_address_mode"

    invoke-virtual {v0, v1, v4}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 129
    const-string v1, "address_list"

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putLongArray(Ljava/lang/String;[J)V

    .line 130
    const-string v1, "sub_session_id_list"

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mSubSessionIdList:[I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 131
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->mSubSessionKeyList:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraControleeParams;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "sub_session_key_list"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
