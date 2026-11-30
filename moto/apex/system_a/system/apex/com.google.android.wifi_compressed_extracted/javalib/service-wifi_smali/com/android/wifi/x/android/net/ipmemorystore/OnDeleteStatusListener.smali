.class public interface abstract Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;
.super Ljava/lang/Object;
.source "OnDeleteStatusListener.java"


# direct methods
.method public static toAIDL(Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusAndCountListener;
    .registers 2

    .line 38
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener$1;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener$1;-><init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)V

    return-object v0
.end method


# virtual methods
.method public abstract onComplete(Lcom/android/wifi/x/android/net/ipmemorystore/Status;I)V
.end method
