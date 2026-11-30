.class public final synthetic Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Lcom/android/wifi/x/android/net/IIpMemoryStore;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lcom/android/wifi/x/android/net/ipmemorystore/Blob;

.field public final synthetic f$5:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$0:Lcom/android/wifi/x/android/net/IIpMemoryStore;

    iput-object p2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$4:Lcom/android/wifi/x/android/net/ipmemorystore/Blob;

    iput-object p6, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$5:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$0:Lcom/android/wifi/x/android/net/IIpMemoryStore;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$4:Lcom/android/wifi/x/android/net/ipmemorystore/Blob;

    iget-object v5, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;->f$5:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;

    invoke-static/range {v0 .. v5}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->$r8$lambda$2gExm74VZLknOEsG9lyCc4YW4cs(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    return-void
.end method
