.class public abstract Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.super Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite$Builder;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# instance fields
.field private final defaultInstance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

.field protected instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;


# direct methods
.method protected constructor <init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 420
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite$Builder;-><init>()V

    .line 421
    iput-object p1, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    .line 422
    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result p1

    if-nez p1, :cond_12

    .line 427
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    return-void

    .line 423
    :cond_12
    const-string p0, "Default instance must be immutable."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private static mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 558
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->getInstance()Landroid/net/connectivity/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Landroid/net/connectivity/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/net/connectivity/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private newMutableInstance()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 1

    .line 431
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 2

    .line 484
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    .line 485
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_b

    return-object p0

    .line 486
    :cond_b
    invoke-static {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite$Builder;->newUninitializedMessageException(Landroid/net/connectivity/com/google/protobuf/MessageLite;)Landroid/net/connectivity/com/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0
.end method

.method public buildPartial()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 3

    .line 474
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    .line 478
    iget-object v1, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    if-nez v0, :cond_b

    return-object v1

    :cond_b
    invoke-virtual {v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 479
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public bridge synthetic buildPartial()Landroid/net/connectivity/com/google/protobuf/MessageLite;
    .registers 1

    .line 411
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method public final clear()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 2

    .line 458
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_f

    .line 461
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    return-object p0

    .line 459
    :cond_f
    const-string p0, "Default instance must be immutable."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public clone()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 2

    .line 467
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->newBuilderForType()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    .line 468
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    iput-object p0, v0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 1

    .line 411
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->clone()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method protected final copyOnWrite()V
    .registers 2

    .line 439
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_b

    .line 440
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWriteInternal()V

    :cond_b
    return-void
.end method

.method protected copyOnWriteInternal()V
    .registers 3

    .line 445
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 446
    iget-object v1, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 447
    iput-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    return-void
.end method

.method public getDefaultInstanceForType()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
    .registers 1

    .line 563
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method
