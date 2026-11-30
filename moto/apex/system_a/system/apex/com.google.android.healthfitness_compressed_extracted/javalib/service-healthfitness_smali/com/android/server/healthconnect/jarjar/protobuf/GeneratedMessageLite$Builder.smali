.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public final defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

.field public instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->isMutable()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-nez v0, :cond_12

    .line 11
    .line 12
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMutableInstance$1()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 17
    .line 18
    return-void

    .line 19
    :cond_12
    const-string p0, "Default instance must be immutable."

    .line 20
    .line 21
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    throw p0
.end method

.method public static resetListAndThrow(ILjava/util/List;)V
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Element at index "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    sub-int/2addr v1, p0

    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    const-string v1, " is null."

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    add-int/lit8 v1, v1, -0x1

    .line 30
    .line 31
    :goto_1e
    if-lt v1, p0, :cond_26

    .line 32
    .line 33
    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    add-int/lit8 v1, v1, -0x1

    .line 37
    .line 38
    goto :goto_1e

    .line 39
    :cond_26
    new-instance p0, Ljava/lang/NullPointerException;

    .line 40
    .line 41
    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    throw p0
.end method


# virtual methods
.method public final build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    invoke-static {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->isInitialized(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Z)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_f

    .line 14
    .line 15
    return-object p0

    .line 16
    :cond_f
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/UninitializedMessageException;

    .line 17
    .line 18
    invoke-direct {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UninitializedMessageException;-><init>()V

    .line 19
    .line 20
    .line 21
    throw p0
.end method

.method public final buildPartial()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->isMutable()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 8
    .line 9
    if-nez v0, :cond_b

    .line 10
    .line 11
    return-object v1

    .line 12
    :cond_b
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 16
    .line 17
    return-object p0
.end method

.method public final clone()Ljava/lang/Object;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iput-object p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 16
    .line 17
    return-object v0
.end method

.method public final copyOnWrite()V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->isMutable()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_22

    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMutableInstance$1()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 16
    .line 17
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 18
    .line 19
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-interface {v2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 34
    .line 35
    :cond_22
    return-void
.end method
