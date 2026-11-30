.class public abstract Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
.super Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<MessageType:",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "TMessageType;TBuilderType;>;BuilderType:",
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
        "TMessageType;TBuilderType;>;>",
        "Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder<",
        "TMessageType;TBuilderType;>;"
    }
.end annotation


# instance fields
.field private final blacklist defaultInstance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TMessageType;"
        }
    .end annotation
.end field

.field protected blacklist instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TMessageType;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMessageType;)V"
        }
    .end annotation

    .line 420
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    .local p1, "defaultInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TMessageType;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder;-><init>()V

    .line 421
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 422
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_12

    .line 427
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 428
    return-void

    .line 423
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Default instance must be immutable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<MessageType:",
            "Ljava/lang/Object;",
            ">(TMessageType;TMessageType;)V"
        }
    .end annotation

    .line 558
    .local p0, "dest":Ljava/lang/Object;, "TMessageType;"
    .local p1, "src":Ljava/lang/Object;, "TMessageType;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 559
    return-void
.end method

.method private blacklist newMutableInstance()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TMessageType;"
        }
    .end annotation

    .line 431
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final blacklist build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TMessageType;"
        }
    .end annotation

    .line 484
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 485
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TMessageType;"
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isInitialized()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 488
    return-object v0

    .line 486
    :cond_b
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->newUninitializedMessageException(Landroid/net/http/internal/com/google/protobuf/MessageLite;)Landroid/net/http/internal/com/google/protobuf/UninitializedMessageException;

    move-result-object v1

    throw v1
.end method

.method public bridge synthetic blacklist build()Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 2

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TMessageType;"
        }
    .end annotation

    .line 474
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    .line 478
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 474
    if-nez v0, :cond_b

    .line 475
    return-object v1

    .line 478
    :cond_b
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 479
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    return-object v0
.end method

.method public bridge synthetic blacklist buildPartial()Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 2

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method public final blacklist clear()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TBuilderType;"
        }
    .end annotation

    .line 458
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_f

    .line 461
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 462
    return-object p0

    .line 459
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Default instance must be immutable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic blacklist clear()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .registers 2

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->clear()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist clone()Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder;
    .registers 2

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->clone()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    return-object v0
.end method

.method public blacklist clone()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TBuilderType;"
        }
    .end annotation

    .line 467
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->newBuilderForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    .line 468
    .local v0, "builder":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "TBuilderType;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 469
    return-object v0
.end method

.method public bridge synthetic blacklist clone()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .registers 2

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->clone()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->clone()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    return-object v0
.end method

.method protected final blacklist copyOnWrite()V
    .registers 2

    .line 439
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_b

    .line 440
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWriteInternal()V

    .line 442
    :cond_b
    return-void
.end method

.method protected blacklist copyOnWriteInternal()V
    .registers 3

    .line 445
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 446
    .local v0, "newInstance":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TMessageType;"
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 447
    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 448
    return-void
.end method

.method public blacklist getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TMessageType;"
        }
    .end annotation

    .line 563
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    return-object v0
.end method

.method public bridge synthetic blacklist getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 2

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic blacklist internalMergeFrom(Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite;)Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    check-cast p1, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->internalMergeFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p1

    return-object p1
.end method

.method protected blacklist internalMergeFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMessageType;)TBuilderType;"
        }
    .end annotation

    .line 493
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    .local p1, "message":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TMessageType;"
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    return-object v0
.end method

.method public final blacklist isInitialized()Z
    .registers 3

    .line 452
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->-$$Nest$smisInitialized(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Z)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist mergeFrom([BII)Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom([BII)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist mergeFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/AbstractMessageLite$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 6
    .param p1, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TBuilderType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 541
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 545
    :try_start_3
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 546
    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 547
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStreamReader;->forCodedInput(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/CodedInputStreamReader;

    move-result-object v2

    invoke-interface {v0, v1, v2, p2}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/Reader;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_16} :catch_18

    .line 553
    nop

    .line 554
    return-object p0

    .line 548
    :catch_18
    move-exception v0

    .line 549
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    instance-of v1, v1, Ljava/io/IOException;

    if-eqz v1, :cond_28

    .line 550
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    check-cast v1, Ljava/io/IOException;

    throw v1

    .line 552
    :cond_28
    throw v0
.end method

.method public blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMessageType;)TBuilderType;"
        }
    .end annotation

    .line 498
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    .local p1, "message":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;, "TMessageType;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 499
    return-object p0

    .line 501
    :cond_b
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 502
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    invoke-static {v0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 503
    return-object p0
.end method

.method public blacklist mergeFrom([BII)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 5
    .param p1, "input"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII)TBuilderType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 533
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    return-object v0
.end method

.method public blacklist mergeFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 13
    .param p1, "input"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .param p4, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TBuilderType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 510
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 512
    :try_start_3
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->getInstance()Landroid/net/http/internal/com/google/protobuf/Protobuf;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    .line 513
    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/Schema;

    move-result-object v2

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    add-int v6, p2, p3

    new-instance v7, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;

    invoke-direct {v7, p4}, Landroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;-><init>(Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    :try_end_16
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_3 .. :try_end_16} :catch_3b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3 .. :try_end_16} :catch_32
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_16} :catch_26

    .line 514
    move-object v4, p1

    move v5, p2

    .end local p1    # "input":[B
    .end local p2    # "offset":I
    .local v4, "input":[B
    .local v5, "offset":I
    :try_start_18
    invoke-interface/range {v2 .. v7}, Landroid/net/http/internal/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;[BIILandroid/net/http/internal/com/google/protobuf/ArrayDecoders$Registers;)V
    :try_end_1b
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_18 .. :try_end_1b} :catch_23
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_18 .. :try_end_1b} :catch_20
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1b} :catch_1d

    .line 526
    nop

    .line 527
    return-object p0

    .line 524
    :catch_1d
    move-exception v0

    move-object p1, v0

    goto :goto_2a

    .line 522
    :catch_20
    move-exception v0

    move-object p1, v0

    goto :goto_36

    .line 520
    :catch_23
    move-exception v0

    move-object p1, v0

    goto :goto_3f

    .line 524
    .end local v4    # "input":[B
    .end local v5    # "offset":I
    .restart local p1    # "input":[B
    .restart local p2    # "offset":I
    :catch_26
    move-exception v0

    move-object v4, p1

    move v5, p2

    move-object p1, v0

    .line 525
    .end local p2    # "offset":I
    .restart local v4    # "input":[B
    .restart local v5    # "offset":I
    .local p1, "e":Ljava/io/IOException;
    :goto_2a
    new-instance p2, Ljava/lang/RuntimeException;

    const-string v0, "Reading from byte array should not throw IOException."

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 522
    .end local v4    # "input":[B
    .end local v5    # "offset":I
    .local p1, "input":[B
    .restart local p2    # "offset":I
    :catch_32
    move-exception v0

    move-object v4, p1

    move v5, p2

    move-object p1, v0

    .line 523
    .end local p2    # "offset":I
    .restart local v4    # "input":[B
    .restart local v5    # "offset":I
    .local p1, "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_36
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p2

    throw p2

    .line 520
    .end local v4    # "input":[B
    .end local v5    # "offset":I
    .local p1, "input":[B
    .restart local p2    # "offset":I
    :catch_3b
    move-exception v0

    move-object v4, p1

    move v5, p2

    move-object p1, v0

    .line 521
    .end local p2    # "offset":I
    .restart local v4    # "input":[B
    .restart local v5    # "offset":I
    .local p1, "e":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    :goto_3f
    throw p1
.end method

.method public bridge synthetic blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist mergeFrom([BII)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom([BII)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist mergeFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 411
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;, "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<TMessageType;TBuilderType;>;"
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom([BIILandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p1

    return-object p1
.end method
