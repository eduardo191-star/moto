.class public Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;
.super Landroid/net/connectivity/com/android/net/module/util/Struct;
.source "StructXfrmAddressT.java"


# static fields
.field public static final STRUCT_SIZE:I = 0x10


# instance fields
.field public final address:[B
    .annotation runtime Landroid/net/connectivity/com/android/net/module/util/Struct$Field;
        arraysize = 0x10
        order = 0x0
        type = .enum Landroid/net/connectivity/com/android/net/module/util/Struct$Type;->ByteArray:Landroid/net/connectivity/com/android/net/module/util/Struct$Type;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/net/InetAddress;)V
    .registers 4

    .line 58
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    const/16 v0, 0x10

    .line 59
    new-array v0, v0, [B

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;->address:[B

    .line 60
    invoke-virtual {p1}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p0

    const/4 p1, 0x0

    .line 61
    array-length v1, p0

    invoke-static {p0, p1, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public constructor <init>([B)V
    .registers 2

    .line 53
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/Struct;-><init>()V

    .line 54
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;->address:[B

    return-void
.end method


# virtual methods
.method public getAddress(I)Ljava/net/InetAddress;
    .registers 5

    .line 67
    sget v0, Landroid/system/OsConstants;->AF_INET6:I

    if-ne p1, v0, :cond_7

    .line 68
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;->address:[B

    goto :goto_15

    .line 69
    :cond_7
    sget v0, Landroid/system/OsConstants;->AF_INET:I

    if-ne p1, v0, :cond_30

    const/4 p1, 0x4

    .line 70
    new-array v0, p1, [B

    .line 71
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/StructXfrmAddressT;->address:[B

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object p0, v0

    .line 77
    :goto_15
    :try_start_15
    invoke-static {p0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p0
    :try_end_19
    .catch Ljava/net/UnknownHostException; {:try_start_15 .. :try_end_19} :catch_1a

    return-object p0

    :catch_1a
    move-exception p1

    .line 80
    new-instance v0, Ljava/lang/IllegalArgumentException;

    array-length p0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal length of IP address "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 73
    :cond_30
    const-string p0, "Invalid IP family "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method
