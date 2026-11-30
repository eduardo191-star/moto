.class public final synthetic Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Lcom/android/wifi/x/android/net/IIpMemoryStore;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$0:Lcom/android/wifi/x/android/net/IIpMemoryStore;

    iput-object p2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$4:Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$0:Lcom/android/wifi/x/android/net/IIpMemoryStore;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;->f$4:Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->$r8$lambda$yphwM6ELf852Kj6It1Vy62d36W4(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V

    return-void
.end method
