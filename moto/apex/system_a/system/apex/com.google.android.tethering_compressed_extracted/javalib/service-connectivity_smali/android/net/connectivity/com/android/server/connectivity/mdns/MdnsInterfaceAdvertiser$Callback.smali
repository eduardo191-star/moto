.class interface abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;
.super Ljava/lang/Object;
.source "MdnsInterfaceAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Callback"
.end annotation


# virtual methods
.method public abstract onAllServicesRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V
.end method

.method public abstract onServiceConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;II)V
.end method

.method public abstract onServiceProbingSucceeded(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;I)V
.end method
