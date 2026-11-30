.class public abstract Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;
.super Lcom/android/sdksandbox/protobuf/AbstractMessageLite$Builder;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# instance fields
.field private final defaultInstance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

.field protected instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;


# direct methods
.method protected constructor <init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 426
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/AbstractMessageLite$Builder;-><init>()V

    .line 427
    iput-object p1, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    .line 428
    invoke-virtual {p1}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result p1

    if-nez p1, :cond_12

    .line 433
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object p1

    iput-object p1, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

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
    invoke-static {}, Lcom/android/sdksandbox/protobuf/Protobuf;->getInstance()Lcom/android/sdksandbox/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/sdksandbox/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/sdksandbox/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/android/sdksandbox/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private newMutableInstance()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
    .registers 1

    .line 437
    iget-object p0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final build()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
    .registers 2

    .line 490
    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object p0

    .line 491
    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_b

    return-object p0

    .line 492
    :cond_b
    invoke-static {p0}, Lcom/android/sdksandbox/protobuf/AbstractMessageLite$Builder;->newUninitializedMessageException(Lcom/android/sdksandbox/protobuf/MessageLite;)Lcom/android/sdksandbox/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0
.end method

.method public buildPartial()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
    .registers 2

    .line 480
    iget-object v0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_b

    .line 481
    iget-object p0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    return-object p0

    .line 484
    :cond_b
    iget-object v0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 485
    iget-object p0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/android/sdksandbox/protobuf/MessageLite;
    .registers 1

    .line 417
    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;
    .registers 2

    .line 473
    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->newBuilderForType()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    .line 474
    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object p0

    iput-object p0, v0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 1

    .line 417
    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->clone()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method protected final copyOnWrite()V
    .registers 2

    .line 445
    iget-object v0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_b

    .line 446
    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->copyOnWriteInternal()V

    :cond_b
    return-void
.end method

.method protected copyOnWriteInternal()V
    .registers 3

    .line 451
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 452
    iget-object v1, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    invoke-static {v0, v1}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 453
    iput-object v0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    return-void
.end method

.method public getDefaultInstanceForType()Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
    .registers 1

    .line 518
    iget-object p0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public final isInitialized()Z
    .registers 2

    .line 458
    iget-object p0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->isInitialized(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;Z)Z

    move-result p0

    return p0
.end method
