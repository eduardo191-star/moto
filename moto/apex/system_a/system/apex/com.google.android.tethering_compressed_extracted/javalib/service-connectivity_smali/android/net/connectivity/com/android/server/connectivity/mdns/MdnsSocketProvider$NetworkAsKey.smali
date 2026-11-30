.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;
.super Ljava/lang/Object;
.source "MdnsSocketProvider.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetworkAsKey"
.end annotation


# instance fields
.field private final mNetwork:Landroid/net/Network;


# direct methods
.method static bridge synthetic -$$Nest$fgetmNetwork(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;)Landroid/net/Network;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;->mNetwork:Landroid/net/Network;

    return-object p0
.end method

.method constructor <init>(Landroid/net/Network;)V
    .registers 2

    .line 921
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 922
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;->mNetwork:Landroid/net/Network;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 932
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 935
    :cond_6
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;->mNetwork:Landroid/net/Network;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;->mNetwork:Landroid/net/Network;

    invoke-virtual {p0, p1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 927
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;->mNetwork:Landroid/net/Network;

    invoke-virtual {p0}, Landroid/net/Network;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 940
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkAsKey{ network="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;->mNetwork:Landroid/net/Network;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
