.class public Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;
.super Ljava/lang/Object;
.source "StructNdaCacheInfo.java"


# instance fields
.field public ndm_confirmed:I

.field public ndm_refcnt:I

.field public ndm_updated:I

.field public ndm_used:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static hasAvailableSpace(Ljava/nio/ByteBuffer;)Z
    .registers 2

    if-eqz p0, :cond_c

    .line 35
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    const/16 v0, 0x10

    if-lt p0, v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;
    .registers 3

    .line 46
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->hasAvailableSpace(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 51
    :cond_8
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;-><init>()V

    .line 52
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->ndm_used:I

    .line 53
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->ndm_confirmed:I

    .line 54
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->ndm_updated:I

    .line 55
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    iput p0, v0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->ndm_refcnt:I

    return-object v0
.end method


# virtual methods
.method public lastConfirmed()J
    .registers 3

    .line 104
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->ndm_confirmed:I

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->ticksToMilliSeconds(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public lastUpdated()J
    .registers 3

    .line 111
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->ndm_updated:I

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->ticksToMilliSeconds(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public lastUsed()J
    .registers 3

    .line 96
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->ndm_used:I

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->ticksToMilliSeconds(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NdaCacheInfo{ ndm_used{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 117
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->lastUsed()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}, ndm_confirmed{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->lastConfirmed()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}, ndm_updated{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->lastUpdated()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "}, ndm_refcnt{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNdaCacheInfo;->ndm_refcnt:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "} }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
