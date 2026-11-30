.class public interface abstract Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;
.super Ljava/lang/Object;
.source "OnStatusListener.java"


# direct methods
.method public static toAIDL(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusListener;
    .registers 2

    .line 35
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener$1;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener$1;-><init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    return-object v0
.end method


# virtual methods
.method public abstract onComplete(Lcom/android/wifi/x/android/net/ipmemorystore/Status;)V
.end method
