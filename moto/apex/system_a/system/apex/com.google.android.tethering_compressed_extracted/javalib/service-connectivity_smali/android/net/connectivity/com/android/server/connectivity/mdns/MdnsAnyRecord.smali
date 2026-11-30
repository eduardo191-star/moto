.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnyRecord;
.super Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;
.source "MdnsAnyRecord.java"


# direct methods
.method protected constructor <init>([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
    .registers 5

    const/16 v0, 0xff

    const/4 v1, 0x1

    .line 29
    invoke-direct {p0, p1, v0, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;Z)V

    return-void
.end method

.method protected constructor <init>([Ljava/lang/String;Z)V
    .registers 12

    const-wide/16 v4, 0x0

    const-wide/16 v7, 0x0

    const/16 v2, 0xff

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move v6, p2

    .line 33
    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;-><init>([Ljava/lang/String;IIJZJ)V

    return-void
.end method


# virtual methods
.method protected readData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;)V
    .registers 2

    .line 0
    return-void
.end method

.method protected writeData(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketWriter;)V
    .registers 2

    .line 0
    return-void
.end method
