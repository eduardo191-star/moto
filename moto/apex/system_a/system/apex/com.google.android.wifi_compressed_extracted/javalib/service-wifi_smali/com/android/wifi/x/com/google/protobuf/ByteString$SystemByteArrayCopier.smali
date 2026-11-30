.class final Lcom/android/wifi/x/com/google/protobuf/ByteString$SystemByteArrayCopier;
.super Ljava/lang/Object;
.source "ByteString.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/ByteString$ByteArrayCopier;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/wifi/x/com/google/protobuf/ByteString$1;)V
    .registers 2

    .line 95
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/ByteString$SystemByteArrayCopier;-><init>()V

    return-void
.end method


# virtual methods
.method public copyFrom([BII)[B
    .registers 5

    .line 98
    new-array p0, p3, [B

    const/4 v0, 0x0

    .line 99
    invoke-static {p1, p2, p0, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0
.end method
