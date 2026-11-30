.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;
.super Ljava/lang/Object;
.source "MdnsInterfaceAdvertiser.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$PacketRepeaterCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AnnouncingCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;


# direct methods
.method public static synthetic $r8$lambda$CVMRJEj49oCAhm7tm-BAmIZCWDY(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->lambda$onFinished$0()V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V
    .registers 2

    .line 157
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V

    return-void
.end method

.method private synthetic lambda$onFinished$0()V
    .registers 2

    .line 168
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->-$$Nest$fgetmRecordRepository(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->getServicesCount()I

    move-result v0

    if-nez v0, :cond_1b

    .line 169
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->-$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->-$$Nest$fgetmSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    move-result-object p0

    invoke-interface {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;->onAllServicesRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    :cond_1b
    return-void
.end method


# virtual methods
.method public onFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;)V
    .registers 3

    .line 165
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$ExitAnnouncementInfo;

    if-eqz v0, :cond_1f

    .line 166
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->-$$Nest$fgetmRecordRepository(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;->getServiceId()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->removeService(I)V

    .line 167
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->-$$Nest$fgetmCbHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1f
    return-void
.end method

.method public bridge synthetic onFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;)V
    .registers 2

    .line 157
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->onFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;)V

    return-void
.end method

.method public onSent(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;I)V
    .registers 4

    .line 160
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->-$$Nest$fgetmRecordRepository(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    move-result-object p0

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;->getServiceId()I

    move-result p1

    invoke-virtual {p0, p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->onAdvertisementSent(II)V

    return-void
.end method

.method public bridge synthetic onSent(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;I)V
    .registers 4

    .line 157
    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$AnnouncingCallback;->onSent(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$BaseAnnouncementInfo;I)V

    return-void
.end method
