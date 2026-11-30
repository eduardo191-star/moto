.class public final Landroid/bluetooth/BluetoothUtils;
.super Ljava/lang/Object;
.source "BluetoothUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothUtils$TypeValueEntry;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "BluetoothUtils"

.field public static final blacklist USER_HANDLE_NULL:Landroid/os/UserHandle;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 34
    const/16 v0, -0x2710

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    sput-object v0, Landroid/bluetooth/BluetoothUtils;->USER_HANDLE_NULL:Landroid/os/UserHandle;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist extractBytes([BII)[B
    .registers 6
    .param p0, "rawBytes"    # [B
    .param p1, "start"    # I
    .param p2, "length"    # I

    .line 57
    array-length v0, p0

    sub-int/2addr v0, p1

    .line 58
    .local v0, "remainingLength":I
    if-ge v0, p2, :cond_3d

    .line 59
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "extractBytes() remaining length "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is less than copying length "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", array length is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " start is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BluetoothUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    const/4 v1, 0x0

    return-object v1

    .line 71
    :cond_3d
    new-array v1, p2, [B

    .line 72
    .local v1, "bytes":[B
    const/4 v2, 0x0

    invoke-static {p0, p1, v1, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 73
    return-object v1
.end method

.method public static blacklist parseLengthTypeValueBytes([B)Ljava/util/List;
    .registers 10
    .param p0, "rawBytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothUtils$TypeValueEntry;",
            ">;"
        }
    .end annotation

    .line 86
    if-nez p0, :cond_7

    .line 87
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 89
    :cond_7
    array-length v0, p0

    if-nez v0, :cond_f

    .line 90
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 93
    :cond_f
    const/4 v0, 0x0

    .line 94
    .local v0, "currentPos":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 95
    .local v1, "result":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothUtils$TypeValueEntry;>;"
    :goto_15
    array-length v2, p0

    if-ge v0, v2, :cond_9c

    .line 97
    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    .line 98
    .local v2, "length":I
    if-nez v2, :cond_20

    .line 99
    goto/16 :goto_9c

    .line 101
    :cond_20
    add-int/lit8 v0, v0, 0x1

    .line 102
    array-length v3, p0

    const-string v4, ", currentPost = "

    const-string v5, "BluetoothUtils"

    if-lt v0, v3, :cond_49

    .line 103
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "parseLtv() no type and value after length, rawBytes length = "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v6, p0

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    goto :goto_9c

    .line 112
    :cond_49
    add-int/lit8 v3, v2, -0x1

    .line 114
    .local v3, "dataLength":I
    aget-byte v6, p0, v0

    and-int/lit16 v6, v6, 0xff

    .line 115
    .local v6, "type":I
    add-int/lit8 v0, v0, 0x1

    .line 116
    array-length v7, p0

    if-lt v0, v7, :cond_74

    .line 117
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "parseLtv() no value after length, rawBytes length = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    array-length v8, p0

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    goto :goto_9c

    .line 125
    :cond_74
    invoke-static {p0, v0, v3}, Landroid/bluetooth/BluetoothUtils;->extractBytes([BII)[B

    move-result-object v4

    .line 126
    .local v4, "value":[B
    if-nez v4, :cond_91

    .line 127
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "failed to extract bytes, currentPost = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    goto :goto_9c

    .line 130
    :cond_91
    new-instance v5, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;

    invoke-direct {v5, v6, v4}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;-><init>(I[B)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    add-int/2addr v0, v3

    .line 132
    .end local v2    # "length":I
    .end local v3    # "dataLength":I
    .end local v4    # "value":[B
    .end local v6    # "type":I
    goto/16 :goto_15

    .line 133
    :cond_9c
    :goto_9c
    return-object v1
.end method

.method public static blacklist serializeTypeValue(Ljava/util/List;)[B
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothUtils$TypeValueEntry;",
            ">;)[B"
        }
    .end annotation

    .line 144
    .local p0, "typeValueEntries":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothUtils$TypeValueEntry;>;"
    const/4 v0, 0x0

    .line 145
    .local v0, "length":I
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_87

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;

    .line 147
    .local v2, "entry":Landroid/bluetooth/BluetoothUtils$TypeValueEntry;
    add-int/lit8 v0, v0, 0x2

    .line 148
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getType()I

    move-result v3

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getType()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    sub-int/2addr v3, v4

    const/4 v4, 0x0

    const-string v5, "BluetoothUtils"

    if-eqz v3, :cond_44

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "serializeTypeValue() type "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 152
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getType()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " is out of range of 0-0xFF"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 149
    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    return-object v4

    .line 156
    :cond_44
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v3

    if-nez v3, :cond_50

    .line 157
    const-string v1, "serializeTypeValue() value is null"

    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    return-object v4

    .line 160
    :cond_50
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v3

    array-length v3, v3

    add-int/lit8 v3, v3, 0x1

    .line 161
    .local v3, "lengthValue":I
    and-int/lit16 v6, v3, 0xff

    sub-int v6, v3, v6

    if-eqz v6, :cond_7f

    .line 162
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "serializeTypeValue() entry length "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 165
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v6

    array-length v6, v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " is not in range of 0 to 254"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 162
    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    return-object v4

    .line 169
    :cond_7f
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v4

    array-length v4, v4

    add-int/2addr v0, v4

    .line 170
    .end local v2    # "entry":Landroid/bluetooth/BluetoothUtils$TypeValueEntry;
    .end local v3    # "lengthValue":I
    goto/16 :goto_5

    .line 171
    :cond_87
    new-array v1, v0, [B

    .line 172
    .local v1, "result":[B
    const/4 v2, 0x0

    .line 173
    .local v2, "currentPos":I
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;

    .line 174
    .local v4, "entry":Landroid/bluetooth/BluetoothUtils$TypeValueEntry;
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v5

    array-length v5, v5

    add-int/lit8 v5, v5, 0x1

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v1, v2

    .line 175
    add-int/lit8 v2, v2, 0x1

    .line 176
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getType()I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v1, v2

    .line 177
    add-int/lit8 v2, v2, 0x1

    .line 178
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v5

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x0

    invoke-static {v5, v7, v1, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 179
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothUtils$TypeValueEntry;->getValue()[B

    move-result-object v5

    array-length v5, v5

    add-int/2addr v2, v5

    .line 180
    .end local v4    # "entry":Landroid/bluetooth/BluetoothUtils$TypeValueEntry;
    goto :goto_8e

    .line 181
    :cond_c7
    return-object v1
.end method

.method public static blacklist toAnonymizedAddress(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "address"    # Ljava/lang/String;

    .line 191
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x11

    if-eq v0, v1, :cond_b

    goto :goto_25

    .line 194
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XX:XX:XX:XX"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 192
    :cond_25
    :goto_25
    const/4 v0, 0x0

    return-object v0
.end method
