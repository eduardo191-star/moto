.class public final synthetic Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda4;->f$0:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda4;->f$0:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;

    invoke-static {p0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->$r8$lambda$_u7OVN640Tq3f745aXu5N1E6oiY(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    return-void
.end method
