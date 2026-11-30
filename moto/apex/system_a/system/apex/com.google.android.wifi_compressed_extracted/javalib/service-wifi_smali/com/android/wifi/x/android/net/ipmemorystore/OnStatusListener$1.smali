.class Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener$1;
.super Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusListener$Stub;
.source "OnStatusListener.java"


# instance fields
.field final synthetic val$listener:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener$1;->val$listener:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 50
    const-string p0, "b24ee617afb80799cb35b6241f5847d786c649f3"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/16 p0, 0xb

    return p0
.end method

.method public onComplete(Lcom/android/wifi/x/android/net/ipmemorystore/StatusParcelable;)V
    .registers 3

    .line 38
    iget-object p0, p0, Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener$1;->val$listener:Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;

    if-eqz p0, :cond_c

    .line 39
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/Status;

    invoke-direct {v0, p1}, Lcom/android/wifi/x/android/net/ipmemorystore/Status;-><init>(Lcom/android/wifi/x/android/net/ipmemorystore/StatusParcelable;)V

    invoke-interface {p0, v0}, Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;->onComplete(Lcom/android/wifi/x/android/net/ipmemorystore/Status;)V

    :cond_c
    return-void
.end method
