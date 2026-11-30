.class public abstract Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;
.super Ljava/lang/Object;
.source "AbstractMessageLite.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite$Builder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static addAll(Ljava/lang/Iterable;Ljava/util/List;)V
    .registers 5

    .line 385
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    instance-of v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    if-eqz v0, :cond_64

    .line 392
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;->getUnderlyingElements()Ljava/util/List;

    move-result-object p0

    .line 393
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    .line 394
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 395
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_63

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_53

    .line 398
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Element at index "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, p1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " is null."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 399
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_45
    if-lt v1, p1, :cond_4d

    .line 400
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, -0x1

    goto :goto_45

    .line 402
    :cond_4d
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 404
    :cond_53
    instance-of v2, v1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    if-eqz v2, :cond_5d

    .line 405
    check-cast v1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-interface {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;->add(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    goto :goto_18

    .line 407
    :cond_5d
    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_63
    return-void

    .line 411
    :cond_64
    instance-of v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/PrimitiveNonBoxingCollection;

    if-eqz v0, :cond_6e

    .line 412
    check-cast p0, Ljava/util/Collection;

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void

    .line 414
    :cond_6e
    invoke-static {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;->addAllCheckingNulls(Ljava/lang/Iterable;Ljava/util/List;)V

    return-void
.end method

.method private static addAllCheckingNulls(Ljava/lang/Iterable;Ljava/util/List;)V
    .registers 5

    .line 348
    instance-of v0, p1, Ljava/util/ArrayList;

    if-eqz v0, :cond_1a

    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_1a

    .line 349
    move-object v0, p1

    check-cast v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    move-object v2, p0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 351
    :cond_1a
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 352
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_22
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_5d

    .line 355
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Element at index "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " is null."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 356
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_4f
    if-lt v1, v0, :cond_57

    .line 357
    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, -0x1

    goto :goto_4f

    .line 359
    :cond_57
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 361
    :cond_5d
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :cond_61
    return-void
.end method

.method protected static newUninitializedMessageException(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)Lcom/android/server/art/jarjar/com/google/protobuf/UninitializedMessageException;
    .registers 2

    .line 368
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/UninitializedMessageException;

    invoke-direct {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UninitializedMessageException;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V

    return-object v0
.end method


# virtual methods
.method public mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;
    .registers 3

    .line 150
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;->mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    return-object p0
.end method

.method public abstract mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;
.end method

.method public mergeFrom(Ljava/io/InputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;
    .registers 3

    .line 236
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    move-result-object p1

    .line 237
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;->mergeFrom(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;

    const/4 v0, 0x0

    .line 238
    invoke-virtual {p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V

    return-object p0
.end method
