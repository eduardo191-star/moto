.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;
.source "MdnsAnnouncer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AnnouncementInfo"
.end annotation


# direct methods
.method constructor <init>(ILjava/util/List;Ljava/util/List;)V
    .registers 4

    .line 77
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;-><init>(ILjava/util/List;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public getDelayMs(I)J
    .registers 4

    .line 0
    add-int/lit8 p1, p1, -0x1

    const-wide/16 v0, 0x3e8

    shl-long p0, v0, p1

    return-wide p0
.end method

.method public getNumSends()I
    .registers 1

    .line 0
    const/16 p0, 0x8

    return p0
.end method
