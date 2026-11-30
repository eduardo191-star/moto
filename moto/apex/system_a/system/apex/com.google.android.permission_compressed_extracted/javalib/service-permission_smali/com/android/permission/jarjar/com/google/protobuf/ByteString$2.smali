.class Lcom/android/permission/jarjar/com/google/protobuf/ByteString$2;
.super Ljava/lang/Object;
.source "ByteString.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;Lcom/android/permission/jarjar/com/google/protobuf/ByteString;)I
    .registers 6

    .line 285
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->iterator()Lcom/android/permission/jarjar/com/google/protobuf/ByteString$ByteIterator;

    move-result-object p0

    .line 286
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->iterator()Lcom/android/permission/jarjar/com/google/protobuf/ByteString$ByteIterator;

    move-result-object v0

    .line 288
    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 290
    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$ByteIterator;->nextByte()B

    move-result v1

    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->toInt(B)I
    invoke-static {v1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->access$200(B)I

    move-result v1

    invoke-interface {v0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$ByteIterator;->nextByte()B

    move-result v2

    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->toInt(B)I
    invoke-static {v2}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->access$200(B)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Integer;->compare(II)I

    move-result v1

    if-eqz v1, :cond_8

    return v1

    .line 295
    :cond_2b
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->size()I

    move-result p0

    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->size()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 282
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    check-cast p2, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$2;->compare(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;Lcom/android/permission/jarjar/com/google/protobuf/ByteString;)I

    move-result p0

    return p0
.end method
