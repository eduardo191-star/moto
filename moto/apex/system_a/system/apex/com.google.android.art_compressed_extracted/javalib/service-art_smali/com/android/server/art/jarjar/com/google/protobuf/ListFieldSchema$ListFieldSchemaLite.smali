.class final Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaLite;
.super Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;
.source "ListFieldSchema.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ListFieldSchemaLite"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 124
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$1;)V
    .registers 2

    .line 124
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaLite;-><init>()V

    return-void
.end method

.method static getProtobufList(Ljava/lang/Object;J)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;
    .registers 3

    .line 165
    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method


# virtual methods
.method makeImmutableListAt(Ljava/lang/Object;J)V
    .registers 4

    .line 141
    invoke-static {p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaLite;->getProtobufList(Ljava/lang/Object;J)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object p0

    .line 142
    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->makeImmutable()V

    return-void
.end method

.method mergeListsAt(Ljava/lang/Object;Ljava/lang/Object;J)V
    .registers 8

    .line 147
    invoke-static {p1, p3, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaLite;->getProtobufList(Ljava/lang/Object;J)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object p0

    .line 148
    invoke-static {p2, p3, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaLite;->getProtobufList(Ljava/lang/Object;J)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object p2

    .line 150
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 151
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-lez v0, :cond_22

    if-lez v1, :cond_22

    .line 153
    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v2

    if-nez v2, :cond_1f

    add-int/2addr v1, v0

    .line 154
    invoke-interface {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object p0

    .line 156
    :cond_1f
    invoke-interface {p0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_22
    if-lez v0, :cond_25

    move-object p2, p0

    .line 160
    :cond_25
    invoke-static {p1, p3, p4, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method mutableListAt(Ljava/lang/Object;J)Ljava/util/List;
    .registers 5

    .line 128
    invoke-static {p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ListFieldSchema$ListFieldSchemaLite;->getProtobufList(Ljava/lang/Object;J)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object p0

    .line 129
    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 130
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_13

    const/16 v0, 0xa

    goto :goto_15

    :cond_13
    mul-int/lit8 v0, v0, 0x2

    .line 132
    :goto_15
    invoke-interface {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object p0

    .line 134
    invoke-static {p1, p2, p3, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_1c
    return-object p0
.end method
