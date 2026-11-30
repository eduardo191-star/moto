.class Lcom/android/wifi/x/android/net/IpMemoryStore$1;
.super Lcom/android/wifi/x/android/net/IIpMemoryStoreCallbacks$Stub;
.source "IpMemoryStore.java"


# instance fields
.field final synthetic this$0:Lcom/android/wifi/x/android/net/IpMemoryStore;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/android/net/IpMemoryStore;)V
    .registers 2

    .line 46
    iput-object p1, p0, Lcom/android/wifi/x/android/net/IpMemoryStore$1;->this$0:Lcom/android/wifi/x/android/net/IpMemoryStore;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/IIpMemoryStoreCallbacks$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 59
    const-string p0, "b24ee617afb80799cb35b6241f5847d786c649f3"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/16 p0, 0xb

    return p0
.end method

.method public onIpMemoryStoreFetched(Lcom/android/wifi/x/android/net/IIpMemoryStore;)V
    .registers 2

    .line 49
    iget-object p0, p0, Lcom/android/wifi/x/android/net/IpMemoryStore$1;->this$0:Lcom/android/wifi/x/android/net/IpMemoryStore;

    invoke-static {p0}, Lcom/android/wifi/x/android/net/IpMemoryStore;->-$$Nest$fgetmService(Lcom/android/wifi/x/android/net/IpMemoryStore;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method
