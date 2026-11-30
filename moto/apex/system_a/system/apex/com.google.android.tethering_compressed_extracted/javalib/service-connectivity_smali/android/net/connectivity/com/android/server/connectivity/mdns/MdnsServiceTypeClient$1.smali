.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$1;
.super Ljava/lang/Object;
.source "MdnsServiceTypeClient.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)V
    .registers 2

    .line 102
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceRecordExpired(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V
    .registers 3

    .line 106
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    const/4 p2, 0x3

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$mnotifyRemovedServiceToListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;I)V

    return-void
.end method
