.class final Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;
.super Ljava/lang/Object;
.source "ByteString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CodedBuilder"
.end annotation


# instance fields
.field private final buffer:[B

.field private final output:Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;


# direct methods
.method private constructor <init>(I)V
    .registers 2

    .line 1228
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1229
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;->buffer:[B

    .line 1230
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;->newInstance([B)Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;->output:Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;

    return-void
.end method

.method synthetic constructor <init>(ILcom/android/server/deviceconfig/internal/protobuf/ByteString$1;)V
    .registers 3

    .line 1224
    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;-><init>(I)V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/deviceconfig/internal/protobuf/ByteString;
    .registers 2

    .line 1234
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;->output:Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;->checkNoSpaceLeft()V

    .line 1239
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$LiteralByteString;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;->buffer:[B

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$LiteralByteString;-><init>([B)V

    return-object v0
.end method

.method public getCodedOutput()Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;
    .registers 1

    .line 1243
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/ByteString$CodedBuilder;->output:Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;

    return-object p0
.end method
