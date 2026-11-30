.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;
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
    name = "ProbingCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V
    .registers 2

    .line 118
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic onFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;)V
    .registers 2

    .line 118
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;->onFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    return-void
.end method

.method public onFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 2

    .line 125
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->-$$Nest$mhandleProbingFinished(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V

    return-void
.end method

.method public bridge synthetic onSent(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;I)V
    .registers 4

    .line 118
    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;->onSent(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;I)V

    return-void
.end method

.method public onSent(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;I)V
    .registers 4

    .line 121
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$ProbingCallback;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->-$$Nest$fgetmRecordRepository(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    move-result-object p0

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->getServiceId()I

    move-result p1

    invoke-virtual {p0, p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->onProbingSent(II)V

    return-void
.end method
