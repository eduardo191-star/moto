.class public final Lcom/android/server/appsearch/icing/proto/PropertyProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final BLOB_HANDLE_VALUES_FIELD_NUMBER:I = 0x9

.field public static final BOOLEAN_VALUES_FIELD_NUMBER:I = 0x5

.field public static final BYTES_VALUES_FIELD_NUMBER:I = 0x6

.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto;

.field public static final DOCUMENT_VALUES_FIELD_NUMBER:I = 0x7

.field public static final DOUBLE_VALUES_FIELD_NUMBER:I = 0x4

.field public static final INT64_VALUES_FIELD_NUMBER:I = 0x3

.field public static final NAME_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final STRING_VALUES_FIELD_NUMBER:I = 0x2

.field public static final VECTOR_VALUES_FIELD_NUMBER:I = 0x8


# instance fields
.field private bitField0_:I

.field private blobHandleValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private booleanValues_:Lcom/android/server/appsearch/protobuf/Internal$BooleanList;

.field private bytesValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private doubleValues_:Lcom/android/server/appsearch/protobuf/Internal$DoubleList;

.field private int64Values_:Lcom/android/server/appsearch/protobuf/Internal$LongList;

.field private name_:Ljava/lang/String;

.field private stringValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private vectorValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method public static -$$Nest$maddBlobHandleValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->blobHandleValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->blobHandleValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->blobHandleValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$maddBooleanValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Z)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->booleanValues_:Lcom/android/server/appsearch/protobuf/Internal$BooleanList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_15

    .line 9
    .line 10
    check-cast v0, Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 11
    .line 12
    iget v1, v0, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->size:I

    .line 13
    .line 14
    mul-int/lit8 v1, v1, 0x2

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->booleanValues_:Lcom/android/server/appsearch/protobuf/Internal$BooleanList;

    .line 21
    .line 22
    :cond_15
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->booleanValues_:Lcom/android/server/appsearch/protobuf/Internal$BooleanList;

    .line 23
    .line 24
    check-cast p0, Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 25
    .line 26
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public static -$$Nest$maddBytesValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Lcom/android/server/appsearch/protobuf/ByteString;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bytesValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bytesValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bytesValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$maddDocumentValues(Lcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-object v0, p1, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 8
    .line 9
    move-object v1, v0

    .line 10
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 11
    .line 12
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 13
    .line 14
    if-nez v1, :cond_16

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p1, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 22
    .line 23
    :cond_16
    iget-object p1, p1, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 24
    .line 25
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public static -$$Nest$maddDoubleValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;D)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->doubleValues_:Lcom/android/server/appsearch/protobuf/Internal$DoubleList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_15

    .line 9
    .line 10
    check-cast v0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 11
    .line 12
    iget v1, v0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size:I

    .line 13
    .line 14
    mul-int/lit8 v1, v1, 0x2

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->doubleValues_:Lcom/android/server/appsearch/protobuf/Internal$DoubleList;

    .line 21
    .line 22
    :cond_15
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->doubleValues_:Lcom/android/server/appsearch/protobuf/Internal$DoubleList;

    .line 23
    .line 24
    check-cast p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 25
    .line 26
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->addDouble(D)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public static -$$Nest$maddInt64Values(Lcom/android/server/appsearch/icing/proto/PropertyProto;J)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->int64Values_:Lcom/android/server/appsearch/protobuf/Internal$LongList;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 5
    .line 6
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 7
    .line 8
    if-nez v1, :cond_15

    .line 9
    .line 10
    check-cast v0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 11
    .line 12
    iget v1, v0, Lcom/android/server/appsearch/protobuf/LongArrayList;->size:I

    .line 13
    .line 14
    mul-int/lit8 v1, v1, 0x2

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/protobuf/LongArrayList;->mutableCopyWithCapacity(I)Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->int64Values_:Lcom/android/server/appsearch/protobuf/Internal$LongList;

    .line 21
    .line 22
    :cond_15
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->int64Values_:Lcom/android/server/appsearch/protobuf/Internal$LongList;

    .line 23
    .line 24
    check-cast p0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 25
    .line 26
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/LongArrayList;->addLong(J)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public static -$$Nest$maddStringValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->stringValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 8
    .line 9
    move-object v1, v0

    .line 10
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 11
    .line 12
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 13
    .line 14
    if-nez v1, :cond_16

    .line 15
    .line 16
    const/4 v1, 0x2

    .line 17
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->stringValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 22
    .line 23
    :cond_16
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->stringValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 24
    .line 25
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public static -$$Nest$maddVectorValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->vectorValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->vectorValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->vectorValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$msetDocumentValues(ILcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V
    .registers 5

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p2, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p2, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p2, p2, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p2, p0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static bridge synthetic -$$Nest$msetName(Lcom/android/server/appsearch/icing/proto/PropertyProto;Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->setName(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/icing/proto/PropertyProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->name_:Ljava/lang/String;

    .line 7
    .line 8
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->stringValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 11
    .line 12
    sget-object v1, Lcom/android/server/appsearch/protobuf/LongArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 13
    .line 14
    iput-object v1, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->int64Values_:Lcom/android/server/appsearch/protobuf/Internal$LongList;

    .line 15
    .line 16
    sget-object v1, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 17
    .line 18
    iput-object v1, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->doubleValues_:Lcom/android/server/appsearch/protobuf/Internal$DoubleList;

    .line 19
    .line 20
    sget-object v1, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 21
    .line 22
    iput-object v1, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->booleanValues_:Lcom/android/server/appsearch/protobuf/Internal$BooleanList;

    .line 23
    .line 24
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bytesValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 25
    .line 26
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 27
    .line 28
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->vectorValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 29
    .line 30
    iput-object v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->blobHandleValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 31
    .line 32
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/icing/proto/PropertyProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/icing/proto/PropertyProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/icing/proto/PropertyProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method

.method private setName(Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bitField0_:I

    .line 5
    .line 6
    or-int/lit8 v0, v0, 0x1

    .line 7
    .line 8
    iput v0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bitField0_:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->name_:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 15

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_6c

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_45

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3f

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_37

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_34

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_32

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2d

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    move-object p0, v0

    .line 45
    goto :goto_2f

    .line 46
    :cond_2d
    :goto_2d
    monitor-exit p1

    .line 47
    return-object p0

    .line 48
    :goto_2f
    monitor-exit p1
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_2a

    .line 49
    throw p0

    .line 50
    :cond_31
    return-object p0

    .line 51
    :cond_32
    const/4 p0, 0x0

    .line 52
    throw p0

    .line 53
    :cond_34
    sget-object p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/icing/proto/PropertyProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/icing/proto/PropertyProto;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "name_"

    .line 73
    .line 74
    const-string v2, "stringValues_"

    .line 75
    .line 76
    const-string v3, "int64Values_"

    .line 77
    .line 78
    const-string v4, "doubleValues_"

    .line 79
    .line 80
    const-string v5, "booleanValues_"

    .line 81
    .line 82
    const-string v6, "bytesValues_"

    .line 83
    .line 84
    const-string v7, "documentValues_"

    .line 85
    .line 86
    const-class v8, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 87
    .line 88
    const-string v9, "vectorValues_"

    .line 89
    .line 90
    const-class v10, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 91
    .line 92
    const-string v11, "blobHandleValues_"

    .line 93
    .line 94
    const-class v12, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 95
    .line 96
    filled-new-array/range {v0 .. v12}, [Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    const-string p1, "\u0001\t\u0000\u0001\u0001\t\t\u0000\u0008\u0000\u0001\u1008\u0000\u0002\u001a\u0003\u0014\u0004\u0012\u0005\u0019\u0006\u001c\u0007\u001b\u0008\u001b\t\u001b"

    .line 101
    .line 102
    sget-object v0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 103
    .line 104
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0

    .line 109
    :cond_6c
    const/4 p0, 0x1

    .line 110
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    return-object p0
.end method

.method public final getBlobHandleValues(I)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->blobHandleValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 8
    .line 9
    return-object p0
.end method

.method public getBlobHandleValuesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->blobHandleValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getBlobHandleValuesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->blobHandleValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getBlobHandleValuesOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->blobHandleValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getBooleanValues(I)Z
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->booleanValues_:Lcom/android/server/appsearch/protobuf/Internal$BooleanList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->ensureIndexInRange(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->array:[Z

    .line 9
    .line 10
    aget-boolean p0, p0, p1

    .line 11
    .line 12
    return p0
.end method

.method public getBooleanValuesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->booleanValues_:Lcom/android/server/appsearch/protobuf/Internal$BooleanList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/BooleanArrayList;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/BooleanArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public getBooleanValuesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->booleanValues_:Lcom/android/server/appsearch/protobuf/Internal$BooleanList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getBytesValues(I)Lcom/android/server/appsearch/protobuf/ByteString;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bytesValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/protobuf/ByteString;

    .line 8
    .line 9
    return-object p0
.end method

.method public getBytesValuesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bytesValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getBytesValuesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/protobuf/ByteString;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bytesValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getDocumentValues(I)Lcom/android/server/appsearch/icing/proto/DocumentProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 8
    .line 9
    return-object p0
.end method

.method public getDocumentValuesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getDocumentValuesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/DocumentProto;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getDocumentValuesOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->documentValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getDoubleValues(I)D
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->doubleValues_:Lcom/android/server/appsearch/protobuf/Internal$DoubleList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->getDouble(I)D

    .line 6
    .line 7
    .line 8
    move-result-wide p0

    .line 9
    return-wide p0
.end method

.method public getDoubleValuesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->doubleValues_:Lcom/android/server/appsearch/protobuf/Internal$DoubleList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/DoubleArrayList;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/DoubleArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public getDoubleValuesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->doubleValues_:Lcom/android/server/appsearch/protobuf/Internal$DoubleList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getInt64Values(I)J
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->int64Values_:Lcom/android/server/appsearch/protobuf/Internal$LongList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/LongArrayList;->getLong(I)J

    .line 6
    .line 7
    .line 8
    move-result-wide p0

    .line 9
    return-wide p0
.end method

.method public getInt64ValuesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->int64Values_:Lcom/android/server/appsearch/protobuf/Internal$LongList;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/appsearch/protobuf/LongArrayList;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/LongArrayList;->size()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public getInt64ValuesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->int64Values_:Lcom/android/server/appsearch/protobuf/Internal$LongList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->name_:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getStringValues(I)Ljava/lang/String;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->stringValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    return-object p0
.end method

.method public getStringValuesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->stringValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getStringValuesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->stringValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getVectorValues(I)Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->vectorValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 8
    .line 9
    return-object p0
.end method

.method public getVectorValuesCount()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->vectorValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public getVectorValuesList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->vectorValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public getVectorValuesOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->vectorValues_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public hasName()Z
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/PropertyProto;->bitField0_:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    and-int/2addr p0, v0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return v0

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    return p0
.end method
