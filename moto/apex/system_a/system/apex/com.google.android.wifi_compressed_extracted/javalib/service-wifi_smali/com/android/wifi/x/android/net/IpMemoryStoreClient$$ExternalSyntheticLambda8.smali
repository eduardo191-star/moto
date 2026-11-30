.class public final synthetic Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/wifi/x/android/net/IpMemoryStoreClient;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;->f$0:Lcom/android/wifi/x/android/net/IpMemoryStoreClient;

    iput-object p2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;->f$2:Z

    iput-object p4, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;->f$3:Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;->f$0:Lcom/android/wifi/x/android/net/IpMemoryStoreClient;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;->f$2:Z

    iget-object p0, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;->f$3:Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;

    check-cast p1, Lcom/android/wifi/x/android/net/IIpMemoryStore;

    invoke-static {v0, v1, v2, p0, p1}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->$r8$lambda$6KUybdaXVWL7yOzql2Hj2eSYBc4(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V

    return-void
.end method
