.class public abstract Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite$Builder;
.super Ljava/lang/Object;
.source "AbstractMessageLite.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLite$Builder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static addAll(Ljava/lang/Iterable;Ljava/util/List;)V
    .registers 3

    .line 409
    invoke-static {p0}, Landroid/net/connectivity/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    instance-of v0, p0, Landroid/net/connectivity/com/google/protobuf/PrimitiveNonBoxingCollection;

    if-eqz v0, :cond_d

    .line 438
    check-cast p0, Ljava/util/Collection;

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void

    .line 440
    :cond_d
    invoke-static {p0, p1}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite$Builder;->addAllCheckingNulls(Ljava/lang/Iterable;Ljava/util/List;)V

    return-void
.end method

.method private static addAllCheckingNulls(Ljava/lang/Iterable;Ljava/util/List;)V
    .registers 6

    .line 350
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_2a

    .line 351
    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    .line 352
    instance-of v1, p1, Ljava/util/ArrayList;

    if-eqz v1, :cond_1b

    .line 353
    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->ensureCapacity(I)V

    goto :goto_2a

    .line 354
    :cond_1b
    instance-of v1, p1, Landroid/net/connectivity/com/google/protobuf/ProtobufArrayList;

    if-eqz v1, :cond_2a

    .line 355
    move-object v1, p1

    check-cast v1, Landroid/net/connectivity/com/google/protobuf/ProtobufArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/google/protobuf/ProtobufArrayList;->ensureCapacity(I)V

    .line 358
    :cond_2a
    :goto_2a
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 359
    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_4e

    instance-of v1, p0, Ljava/util/RandomAccess;

    if-eqz v1, :cond_4e

    .line 360
    check-cast p0, Ljava/util/List;

    .line 361
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_3d
    if-ge v2, v1, :cond_65

    .line 364
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_48

    .line 366
    invoke-static {p1, v0}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite$Builder;->resetListAndThrow(Ljava/util/List;I)V

    .line 368
    :cond_48
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    .line 371
    :cond_4e
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_52
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_65

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_61

    .line 373
    invoke-static {p1, v0}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite$Builder;->resetListAndThrow(Ljava/util/List;I)V

    .line 375
    :cond_61
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_52

    :cond_65
    return-void
.end method

.method protected static newUninitializedMessageException(Landroid/net/connectivity/com/google/protobuf/MessageLite;)Landroid/net/connectivity/com/google/protobuf/UninitializedMessageException;
    .registers 2

    .line 392
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/UninitializedMessageException;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/google/protobuf/UninitializedMessageException;-><init>(Landroid/net/connectivity/com/google/protobuf/MessageLite;)V

    return-object v0
.end method

.method private static resetListAndThrow(Ljava/util/List;I)V
    .registers 4

    .line 382
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Element at index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " is null."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 383
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_1e
    if-lt v1, p1, :cond_26

    .line 384
    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, -0x1

    goto :goto_1e

    .line 386
    :cond_26
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
