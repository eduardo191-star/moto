.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->$r8$lambda$arNlNxGYNaURCYsUyds8Kc4nwJU(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient$InterfaceSocketCallback;)V

    return-void
.end method
