.class public abstract Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;
.super Lcom/android/x/uwb/com/google/protobuf/AbstractMessageLite$Builder;
.source "GeneratedMessageLite.java"


# instance fields
.field private final defaultInstance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

.field protected instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;


# direct methods
.method protected constructor <init>(Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 420
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/protobuf/AbstractMessageLite$Builder;-><init>()V

    .line 421
    iput-object p1, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    .line 422
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result p1

    if-nez p1, :cond_12

    .line 427
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    return-void

    .line 423
    :cond_12
    const-string p0, "Default instance must be immutable."

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private static mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 558
    invoke-static {}, Lcom/android/x/uwb/com/google/protobuf/Protobuf;->getInstance()Lcom/android/x/uwb/com/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Object;)Lcom/android/x/uwb/com/google/protobuf/Schema;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/android/x/uwb/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private newMutableInstance()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;
    .registers 1

    .line 431
    iget-object p0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final build()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;
    .registers 2

    .line 484
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    .line 485
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_b

    return-object p0

    .line 486
    :cond_b
    invoke-static {p0}, Lcom/android/x/uwb/com/google/protobuf/AbstractMessageLite$Builder;->newUninitializedMessageException(Lcom/android/x/uwb/com/google/protobuf/MessageLite;)Lcom/android/x/uwb/com/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0
.end method

.method public buildPartial()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;
    .registers 3

    .line 474
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    .line 478
    iget-object v1, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    if-nez v0, :cond_b

    return-object v1

    :cond_b
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 479
    iget-object p0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/android/x/uwb/com/google/protobuf/MessageLite;
    .registers 1

    .line 411
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;
    .registers 2

    .line 467
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->newBuilderForType()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    .line 468
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    iput-object p0, v0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 1

    .line 411
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->clone()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method protected final copyOnWrite()V
    .registers 2

    .line 439
    iget-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_b

    .line 440
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWriteInternal()V

    :cond_b
    return-void
.end method

.method protected copyOnWriteInternal()V
    .registers 3

    .line 445
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    .line 446
    iget-object v1, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    invoke-static {v0, v1}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->mergeFromInstance(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 447
    iput-object v0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    return-void
.end method

.method public getDefaultInstanceForType()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;
    .registers 1

    .line 563
    iget-object p0, p0, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method
