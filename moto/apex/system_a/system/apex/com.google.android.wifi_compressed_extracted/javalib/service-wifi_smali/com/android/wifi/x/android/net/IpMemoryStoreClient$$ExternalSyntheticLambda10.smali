.class public final synthetic Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Lcom/android/wifi/x/android/net/IIpMemoryStore;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;

.field public final synthetic f$3:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;->f$0:Lcom/android/wifi/x/android/net/IIpMemoryStore;

    iput-object p2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;->f$2:Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;

    iput-object p4, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;->f$3:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;->f$0:Lcom/android/wifi/x/android/net/IIpMemoryStore;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;->f$2:Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;

    iget-object p0, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;->f$3:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;

    invoke-static {v0, v1, v2, p0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->$r8$lambda$1rYPxRzODu3AH9NR_Rj__4z2zEc(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    return-void
.end method
