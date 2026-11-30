.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Dependencies;
.super Ljava/lang/Object;
.source "MdnsInterfaceAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public makeMdnsAnnouncer(Ljava/lang/String;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;
    .registers 8

    .line 204
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;

    .line 206
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 205
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    invoke-direct {p0, p2, p3, p4, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)V

    return-object p0
.end method

.method public makeMdnsProber(Ljava/lang/String;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;
    .registers 8

    .line 214
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;

    .line 215
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 214
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    invoke-direct {p0, p2, p3, p4, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)V

    return-object p0
.end method

.method public makeRecordRepository(Landroid/os/Looper;[Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;
    .registers 4

    .line 185
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;-><init>(Landroid/os/Looper;[Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-object p0
.end method

.method public makeReplySender(Ljava/lang/String;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;
    .registers 10

    .line 193
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;

    .line 195
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 194
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->-$$Nest$sfgetDBG()Z

    move-result p5

    move-object v2, p4

    move-object p4, p1

    move-object p1, p2

    move-object p2, p3

    move-object p3, v2

    invoke-direct/range {p0 .. p6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsReplySender;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;ZLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-object p0
.end method
