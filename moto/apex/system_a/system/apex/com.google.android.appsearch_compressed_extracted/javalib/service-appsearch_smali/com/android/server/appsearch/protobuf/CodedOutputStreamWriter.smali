.class public final Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;


# virtual methods
.method public final writeMessage(ILjava/lang/Object;Lcom/android/server/appsearch/protobuf/Schema;)V
    .registers 6

    .line 1
    check-cast p2, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/appsearch/protobuf/CodedOutputStream;

    .line 4
    .line 5
    const/4 v1, 0x2

    .line 6
    invoke-virtual {v0, p1, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeTag(II)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p2, p3}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/appsearch/protobuf/Schema;)I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 14
    .line 15
    .line 16
    invoke-interface {p3, p2, p0}, Lcom/android/server/appsearch/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/appsearch/protobuf/CodedOutputStreamWriter;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
