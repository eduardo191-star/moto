.class public Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;
.super Ljava/lang/Object;
.source "ConntrackMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TupleProto"
.end annotation


# instance fields
.field public final dstPort:S

.field public final protoNum:B

.field public final srcPort:S


# direct methods
.method public constructor <init>(BSS)V
    .registers 4

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput-byte p1, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;->protoNum:B

    .line 179
    iput-short p2, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;->srcPort:S

    .line 180
    iput-short p3, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/ConntrackMessage$TupleProto;->dstPort:S

    return-void
.end method
