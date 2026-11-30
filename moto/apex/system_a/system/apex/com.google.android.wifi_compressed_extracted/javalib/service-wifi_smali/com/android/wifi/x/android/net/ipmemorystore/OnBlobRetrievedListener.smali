.class public interface abstract Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;
.super Ljava/lang/Object;
.source "OnBlobRetrievedListener.java"


# direct methods
.method public static toAIDL(Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)Lcom/android/wifi/x/android/net/ipmemorystore/IOnBlobRetrievedListener;
    .registers 2

    .line 34
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener$1;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener$1;-><init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V

    return-object v0
.end method


# virtual methods
.method public abstract onBlobRetrieved(Lcom/android/wifi/x/android/net/ipmemorystore/Status;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;)V
.end method
