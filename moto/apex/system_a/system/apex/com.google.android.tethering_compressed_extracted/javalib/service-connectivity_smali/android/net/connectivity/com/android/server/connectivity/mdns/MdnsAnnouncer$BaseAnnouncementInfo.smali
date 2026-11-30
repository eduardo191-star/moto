.class public abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;
.super Ljava/lang/Object;
.source "MdnsAnnouncer.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "BaseAnnouncementInfo"
.end annotation


# instance fields
.field private final mPacket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

.field private final mServiceId:I


# direct methods
.method protected constructor <init>(ILjava/util/List;Ljava/util/List;)V
    .registers 10

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;->mServiceId:I

    .line 56
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    const v1, 0x8400

    .line 57
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    move-object v4, v2

    move-object v3, p2

    move-object v5, p3

    .line 59
    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;-><init>(ILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;->mPacket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    return-void
.end method


# virtual methods
.method public getPacket(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;
    .registers 2

    .line 69
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;->mPacket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    return-object p0
.end method

.method public getServiceId()I
    .registers 1

    .line 64
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;->mServiceId:I

    return p0
.end method
