.class public abstract Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;
.super Lcom/android/server/deviceconfig/internal/protobuf/AbstractMessageLite$Builder;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# instance fields
.field private final defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

.field protected instance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;


# direct methods
.method protected constructor <init>(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 426
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractMessageLite$Builder;-><init>()V

    .line 427
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    .line 428
    invoke-virtual {p1}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result p1

    if-nez p1, :cond_12

    .line 433
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->newMutableInstance()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    return-void

    .line 429
    :cond_12
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Default instance must be immutable."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private newMutableInstance()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
    .registers 1

    .line 437
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public buildPartial()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
    .registers 2

    .line 480
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_b

    .line 481
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    return-object p0

    .line 484
    :cond_b
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 485
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/android/server/deviceconfig/internal/protobuf/MessageLite;
    .registers 1

    .line 417
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;
    .registers 2

    .line 473
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->getDefaultInstanceForType()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->newBuilderForType()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    .line 474
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 1

    .line 417
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->clone()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
    .registers 1

    .line 518
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    return-object p0
.end method
