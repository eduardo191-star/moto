.class public interface abstract Lcom/android/rkpdapp/IRemotelyProvisionedKeyPool;
.super Ljava/lang/Object;
.source "IRemotelyProvisionedKeyPool.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/rkpdapp/IRemotelyProvisionedKeyPool$Stub;,
        Lcom/android/rkpdapp/IRemotelyProvisionedKeyPool$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.android.rkpdapp.IRemotelyProvisionedKeyPool"


# virtual methods
.method public abstract getAttestationKey(ILjava/lang/String;)Lcom/android/rkpdapp/RemotelyProvisionedKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
