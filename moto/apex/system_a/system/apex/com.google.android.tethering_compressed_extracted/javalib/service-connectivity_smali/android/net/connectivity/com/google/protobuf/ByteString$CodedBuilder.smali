.class final Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;
.super Ljava/lang/Object;
.source "ByteString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/google/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CodedBuilder"
.end annotation


# instance fields
.field private final buffer:[B

.field private final output:Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;


# direct methods
.method private constructor <init>(I)V
    .registers 2

    .line 1238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1239
    new-array p1, p1, [B

    iput-object p1, p0, Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;->buffer:[B

    .line 1240
    invoke-static {p1}, Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;->newInstance([B)Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;->output:Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;

    return-void
.end method

.method synthetic constructor <init>(ILandroid/net/connectivity/com/google/protobuf/ByteString$1;)V
    .registers 3

    .line 1234
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;-><init>(I)V

    return-void
.end method


# virtual methods
.method public build()Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 2

    .line 1244
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;->output:Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;->checkNoSpaceLeft()V

    .line 1249
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;

    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;->buffer:[B

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;-><init>([B)V

    return-object v0
.end method

.method public getCodedOutput()Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;
    .registers 1

    .line 1253
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;->output:Landroid/net/connectivity/com/google/protobuf/CodedOutputStream;

    return-object p0
.end method
