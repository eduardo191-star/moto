.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;
.source "MdnsAnnouncer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$ExitAnnouncementInfo;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;
    }
.end annotation


# static fields
.field static final ANNOUNCEMENT_COUNT:I = 0x8


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)V
    .registers 11

    .line 113
    sget-boolean v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->DBG:Z

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Z)V

    return-void
.end method
