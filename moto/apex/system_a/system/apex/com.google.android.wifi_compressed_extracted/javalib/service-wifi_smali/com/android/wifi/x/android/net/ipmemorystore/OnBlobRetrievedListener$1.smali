.class Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener$1;
.super Lcom/android/wifi/x/android/net/ipmemorystore/IOnBlobRetrievedListener$Stub;
.source "OnBlobRetrievedListener.java"


# instance fields
.field final synthetic val$listener:Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V
    .registers 2

    .line 34
    iput-object p1, p0, Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener$1;->val$listener:Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/ipmemorystore/IOnBlobRetrievedListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 51
    const-string p0, "b24ee617afb80799cb35b6241f5847d786c649f3"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/16 p0, 0xb

    return p0
.end method

.method public onBlobRetrieved(Lcom/android/wifi/x/android/net/ipmemorystore/StatusParcelable;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;)V
    .registers 6

    .line 39
    iget-object p0, p0, Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener$1;->val$listener:Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;

    if-eqz p0, :cond_c

    .line 40
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/Status;

    invoke-direct {v0, p1}, Lcom/android/wifi/x/android/net/ipmemorystore/Status;-><init>(Lcom/android/wifi/x/android/net/ipmemorystore/StatusParcelable;)V

    invoke-interface {p0, v0, p2, p3, p4}, Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;->onBlobRetrieved(Lcom/android/wifi/x/android/net/ipmemorystore/Status;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;)V

    :cond_c
    return-void
.end method
