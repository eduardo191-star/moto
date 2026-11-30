.class public Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;
.super Ljava/lang/Object;
.source "LazyFieldLite.java"


# instance fields
.field private volatile blacklist corrupted:Z

.field private blacklist delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

.field private blacklist extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

.field private volatile blacklist memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

.field protected volatile blacklist value:Landroid/net/http/internal/com/google/protobuf/MessageLite;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .param p2, "bytes"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->checkArguments(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 97
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 98
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 99
    return-void
.end method

.method private static blacklist checkArguments(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 4
    .param p0, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .param p1, "bytes"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 413
    if-eqz p0, :cond_d

    .line 416
    if-eqz p1, :cond_5

    .line 419
    return-void

    .line 417
    :cond_5
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "found null ByteString"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 414
    :cond_d
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "found null ExtensionRegistry"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist fromValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;
    .registers 2
    .param p0, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 109
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;-><init>()V

    .line 110
    .local v0, "lf":Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;
    invoke-virtual {v0, p0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->setValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 111
    return-object v0
.end method

.method private static blacklist mergeValueAndBytes(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 4
    .param p0, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .param p1, "otherBytes"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 311
    :try_start_0
    invoke-interface {p0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->build()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0
    :try_end_c
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 312
    :catch_d
    move-exception v0

    .line 315
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    return-object p0
.end method


# virtual methods
.method public blacklist clear()V
    .registers 2

    .line 170
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 171
    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 172
    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 173
    return-void
.end method

.method public blacklist containsDefaultInstance()Z
    .registers 3

    .line 156
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eq v0, v1, :cond_17

    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-nez v0, :cond_15

    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_17

    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-ne v0, v1, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    return v0
.end method

.method protected blacklist ensureInitialized(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V
    .registers 5
    .param p1, "defaultInstance"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 384
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-eqz v0, :cond_5

    .line 385
    return-void

    .line 387
    :cond_5
    monitor-enter p0

    .line 388
    :try_start_6
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-eqz v0, :cond_c

    .line 389
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_39

    return-void

    .line 392
    :cond_c
    :try_start_c
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_26

    .line 394
    nop

    .line 395
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-interface {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/Parser;->parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 396
    .local v0, "parsedValue":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 397
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 398
    .end local v0    # "parsedValue":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    goto :goto_2c

    .line 399
    :cond_26
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 400
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;
    :try_end_2c
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_c .. :try_end_2c} :catch_2d
    .catchall {:try_start_c .. :try_end_2c} :catchall_39

    .line 408
    :goto_2c
    goto :goto_37

    .line 402
    :catch_2d
    move-exception v0

    .line 405
    .local v0, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    const/4 v1, 0x1

    :try_start_2f
    iput-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->corrupted:Z

    .line 406
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 407
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 409
    .end local v0    # "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    :goto_37
    monitor-exit p0

    .line 410
    return-void

    .line 409
    :catchall_39
    move-exception v0

    monitor-exit p0
    :try_end_3b
    .catchall {:try_start_2f .. :try_end_3b} :catchall_39

    throw v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 117
    if-ne p0, p1, :cond_4

    .line 118
    const/4 v0, 0x1

    return v0

    .line 121
    :cond_4
    instance-of v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    if-nez v0, :cond_a

    .line 122
    const/4 v0, 0x0

    return v0

    .line 125
    :cond_a
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    .line 131
    .local v0, "other":Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 132
    .local v1, "value1":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    iget-object v2, v0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 133
    .local v2, "value2":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    if-nez v1, :cond_22

    if-nez v2, :cond_22

    .line 134
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->toByteString()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v3

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->toByteString()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/http/internal/com/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result v3

    return v3

    .line 135
    :cond_22
    if-eqz v1, :cond_2b

    if-eqz v2, :cond_2b

    .line 136
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    return v3

    .line 137
    :cond_2b
    if-eqz v1, :cond_3a

    .line 138
    invoke-interface {v1}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->getValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    return v3

    .line 140
    :cond_3a
    invoke-interface {v2}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->getValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    return v3
.end method

.method public blacklist getSerializedSize()I
    .registers 2

    .line 335
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_b

    .line 336
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    return v0

    .line 337
    :cond_b
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_16

    .line 338
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    return v0

    .line 339
    :cond_16
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-eqz v0, :cond_21

    .line 340
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    return v0

    .line 342
    :cond_21
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 3
    .param p1, "defaultInstance"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 201
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->ensureInitialized(Landroid/net/http/internal/com/google/protobuf/MessageLite;)V

    .line 202
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 149
    const/4 v0, 0x1

    return v0
.end method

.method blacklist isCorrupted()Z
    .registers 2

    .line 423
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->corrupted:Z

    return v0
.end method

.method public blacklist merge(Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;)V
    .registers 5
    .param p1, "other"    # Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    .line 228
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->containsDefaultInstance()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 229
    return-void

    .line 232
    :cond_7
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->containsDefaultInstance()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 233
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->set(Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;)V

    .line 234
    return-void

    .line 239
    :cond_11
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    if-nez v0, :cond_19

    .line 240
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 248
    :cond_19
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_2c

    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_2c

    .line 249
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget-object v1, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->concat(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 250
    return-void

    .line 256
    :cond_2c
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-nez v0, :cond_42

    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-eqz v0, :cond_42

    .line 257
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->mergeValueAndBytes(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->setValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 258
    return-void

    .line 259
    :cond_42
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-eqz v0, :cond_58

    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-nez v0, :cond_58

    .line 260
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    iget-object v1, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget-object v2, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->mergeValueAndBytes(Landroid/net/http/internal/com/google/protobuf/MessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->setValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 261
    return-void

    .line 265
    :cond_58
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->build()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->setValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 266
    return-void
.end method

.method public blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->containsDefaultInstance()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 277
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->setByteString(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 278
    return-void

    .line 283
    :cond_e
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    if-nez v0, :cond_14

    .line 284
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 292
    :cond_14
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_28

    .line 293
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->concat(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->setByteString(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 294
    return-void

    .line 301
    :cond_28
    :try_start_28
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->build()Landroid/net/http/internal/com/google/protobuf/MessageLite;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->setValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    :try_end_39
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_28 .. :try_end_39} :catch_3a

    .line 305
    goto :goto_3b

    .line 302
    :catch_3a
    move-exception v0

    .line 306
    :goto_3b
    return-void
.end method

.method public blacklist set(Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;)V
    .registers 3
    .param p1, "other"    # Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;

    .line 182
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 183
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 184
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 189
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    if-eqz v0, :cond_14

    .line 190
    iget-object v0, p1, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 192
    :cond_14
    return-void
.end method

.method public blacklist setByteString(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 4
    .param p1, "bytes"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 321
    invoke-static {p2, p1}, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->checkArguments(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 322
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 323
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->extensionRegistry:Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    .line 324
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 325
    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 326
    return-void
.end method

.method public blacklist setValue(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 4
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 212
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 213
    .local v0, "originalValue":Landroid/net/http/internal/com/google/protobuf/MessageLite;
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 214
    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 215
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 216
    return-object v0
.end method

.method public blacklist toByteString()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 348
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_7

    .line 349
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v0

    .line 353
    :cond_7
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_e

    .line 354
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v0

    .line 356
    :cond_e
    monitor-enter p0

    .line 357
    :try_start_f
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_17

    .line 358
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    monitor-exit p0

    return-object v0

    .line 360
    :cond_17
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-nez v0, :cond_20

    .line 361
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    goto :goto_28

    .line 363
    :cond_20
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/MessageLite;->toByteString()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 365
    :goto_28
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    monitor-exit p0

    return-object v0

    .line 366
    :catchall_2c
    move-exception v0

    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_f .. :try_end_2e} :catchall_2c

    throw v0
.end method

.method blacklist writeTo(Landroid/net/http/internal/com/google/protobuf/Writer;I)V
    .registers 4
    .param p1, "writer"    # Landroid/net/http/internal/com/google/protobuf/Writer;
    .param p2, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_a

    .line 372
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->memoizedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    goto :goto_23

    .line 373
    :cond_a
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_14

    .line 374
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->delayedBytes:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    goto :goto_23

    .line 375
    :cond_14
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    if-eqz v0, :cond_1e

    .line 376
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyFieldLite;->value:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    invoke-interface {p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;)V

    goto :goto_23

    .line 378
    :cond_1e
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-interface {p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/Writer;->writeBytes(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 380
    :goto_23
    return-void
.end method
