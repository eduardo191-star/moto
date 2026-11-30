.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$ExitAnnouncementInfo;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;
.source "MdnsAnnouncer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExitAnnouncementInfo"
.end annotation


# direct methods
.method constructor <init>(ILjava/util/List;)V
    .registers 4

    .line 95
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;-><init>(ILjava/util/List;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public getDelayMs(I)J
    .registers 2

    .line 0
    const-wide/16 p0, 0x7d0

    return-wide p0
.end method

.method public getNumSends()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method
