.class public abstract Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# instance fields
.field private final defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

.field protected instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;


# direct methods
.method protected constructor <init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 426
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;-><init>()V

    .line 427
    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    .line 428
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result p1

    if-nez p1, :cond_12

    .line 433
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    return-void

    .line 429
    :cond_12
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Default instance must be immutable."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 513
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->getInstance()Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private newMutableInstance()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
    .registers 1

    .line 437
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
    .registers 2

    .line 490
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    .line 491
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_b

    return-object p0

    .line 492
    :cond_b
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;->newUninitializedMessageException(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)Lcom/android/server/art/jarjar/com/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0
.end method

.method public buildPartial()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
    .registers 2

    .line 480
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_b

    .line 481
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    return-object p0

    .line 484
    :cond_b
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 485
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;
    .registers 1

    .line 417
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 2

    .line 473
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newBuilderForType()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    .line 474
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 1

    .line 417
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->clone()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method protected final copyOnWrite()V
    .registers 2

    .line 445
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_b

    .line 446
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWriteInternal()V

    :cond_b
    return-void
.end method

.method protected copyOnWriteInternal()V
    .registers 3

    .line 451
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 452
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-static {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 453
    iput-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    return-void
.end method

.method public getDefaultInstanceForType()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
    .registers 1

    .line 518
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;
    .registers 1

    .line 417
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;
    .registers 3

    .line 417
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 5

    .line 552
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 556
    :try_start_3
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->getInstance()Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/Schema;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    .line 557
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->forCodedInput(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;

    move-result-object p1

    .line 556
    invoke-interface {v0, v1, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_16} :catch_17

    return-object p0

    :catch_17
    move-exception p0

    .line 559
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Ljava/io/IOException;

    if-eqz p1, :cond_27

    .line 560
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Ljava/io/IOException;

    throw p0

    .line 562
    :cond_27
    throw p0
.end method

.method public mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 3

    .line 504
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-object p0

    .line 507
    :cond_b
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 508
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-static {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method
