.class public final synthetic Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/wifi/x/android/net/IpMemoryStoreClient;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$0:Lcom/android/wifi/x/android/net/IpMemoryStoreClient;

    iput-object p2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$4:Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$0:Lcom/android/wifi/x/android/net/IpMemoryStoreClient;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;->f$4:Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;

    move-object v5, p1

    check-cast v5, Lcom/android/wifi/x/android/net/IIpMemoryStore;

    invoke-static/range {v0 .. v5}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->$r8$lambda$jCvTpbgH9drvjv4DGTPajmxYw8g(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V

    return-void
.end method
