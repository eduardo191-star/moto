.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$4;
.super Ljava/lang/Object;
.source "MdnsSocketProvider.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 911
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 1

    .line 914
    const-string p0, "NetworkKey:LOCAL_NET"

    return-object p0
.end method
