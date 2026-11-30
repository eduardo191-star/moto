.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;
.super Ljava/lang/Object;
.source "StructNlMsgErr.java"


# instance fields
.field public error:I

.field public msg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hasAvailableSpace(Ljava/nio/ByteBuffer;)Z
    .registers 2

    if-eqz p0, :cond_c

    .line 32
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    const/16 v0, 0x14

    if-lt p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;
    .registers 3

    .line 43
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;->hasAvailableSpace(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 48
    :cond_8
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;-><init>()V

    .line 49
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;->error:I

    .line 50
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object p0

    iput-object p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;->msg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StructNlMsgErr{ error{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;->error:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}, msg{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;->msg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    if-nez p0, :cond_18

    const-string p0, ""

    goto :goto_1c

    :cond_18
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1c
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
