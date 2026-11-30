.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda2;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda2;->f$1:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-static {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->$r8$lambda$hG8qHJI54v-oyOYnZYg0FMpELiE(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    return-void
.end method
