.class public final Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;


# virtual methods
.method public final writeMessage(ILjava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)V
    .registers 6

    .line 1
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 4
    .line 5
    const/4 v1, 0x2

    .line 6
    invoke-virtual {v0, p1, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 14
    .line 15
    .line 16
    invoke-interface {p3, p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
