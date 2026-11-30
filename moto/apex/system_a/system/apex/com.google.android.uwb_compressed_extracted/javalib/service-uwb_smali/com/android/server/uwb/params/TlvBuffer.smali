.class public Lcom/android/server/uwb/params/TlvBuffer;
.super Ljava/lang/Object;
.source "TlvBuffer.java"


# instance fields
.field private final mBuffer:Ljava/nio/ByteBuffer;

.field private final mNoOfParams:I


# direct methods
.method public constructor <init>([BI)V
    .registers 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/params/TlvBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    .line 37
    iput p2, p0, Lcom/android/server/uwb/params/TlvBuffer;->mNoOfParams:I

    return-void
.end method


# virtual methods
.method public getByteArray()[B
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public getNoOfParams()I
    .registers 1

    .line 45
    iget p0, p0, Lcom/android/server/uwb/params/TlvBuffer;->mNoOfParams:I

    return p0
.end method
