.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;
.super Ljava/lang/Object;
.source "StructInetDiagReqV2.java"


# instance fields
.field private final mId:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

.field private final mIdiagExt:B

.field private final mPad:B

.field private final mSdiagFamily:B

.field private final mSdiagProtocol:B

.field private final mState:I


# direct methods
.method public constructor <init>(ILandroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;IIII)V
    .registers 7

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    int-to-byte p3, p3

    .line 52
    iput-byte p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mSdiagFamily:B

    int-to-byte p1, p1

    .line 53
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mSdiagProtocol:B

    .line 54
    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mId:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    int-to-byte p1, p4

    .line 55
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mPad:B

    int-to-byte p1, p5

    .line 56
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mIdiagExt:B

    .line 57
    iput p6, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mState:I

    return-void
.end method


# virtual methods
.method public pack(Ljava/nio/ByteBuffer;)V
    .registers 3

    .line 65
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mSdiagFamily:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 66
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mSdiagProtocol:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 67
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mIdiagExt:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 68
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mPad:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 69
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mState:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 70
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mId:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    if-eqz p0, :cond_20

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->pack(Ljava/nio/ByteBuffer;)V

    :cond_20
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 75
    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mSdiagFamily:B

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForAddressFamily(I)Ljava/lang/String;

    move-result-object v0

    .line 76
    iget-byte v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mSdiagProtocol:B

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkConstants;->stringForAddressFamily(I)Ljava/lang/String;

    move-result-object v1

    .line 78
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "StructInetDiagReqV2{ sdiag_family{"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}, sdiag_protocol{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}, idiag_ext{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mIdiagExt:B

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")}, pad{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mPad:B

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}, idiag_states{"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mState:I

    .line 83
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}, "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagReqV2;->mId:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    if-eqz p0, :cond_4e

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_50

    :cond_4e
    const-string p0, "inet_diag_sockid=null"

    :goto_50
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
