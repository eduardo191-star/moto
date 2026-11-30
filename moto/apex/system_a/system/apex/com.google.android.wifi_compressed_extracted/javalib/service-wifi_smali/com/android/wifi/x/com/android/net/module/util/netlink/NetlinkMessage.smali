.class public abstract Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkMessage;
.super Ljava/lang/Object;
.source "NetlinkMessage.java"


# instance fields
.field protected final mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;)V
    .registers 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-object p1, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    return-void
.end method


# virtual methods
.method public getHeader()Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;
    .registers 1

    .line 105
    iget-object p0, p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/NetlinkMessage;->mHeader:Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlMsgHdr;

    return-object p0
.end method
