.class public interface abstract Lcom/android/wifi/x/android/net/IIpMemoryStore;
.super Ljava/lang/Object;
.source "IIpMemoryStore.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 505
    const-string v2, "android$net$IIpMemoryStore"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/net/IIpMemoryStore;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract deleteCluster(Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/IOnStatusAndCountListener;)V
.end method

.method public abstract retrieveBlob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/IOnBlobRetrievedListener;)V
.end method

.method public abstract storeBlob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusListener;)V
.end method

.method public abstract storeNetworkAttributes(Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributesParcelable;Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusListener;)V
.end method
