.class public interface abstract Lcom/android/rkpdapp/IRegistration;
.super Ljava/lang/Object;
.source "IRegistration.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/rkpdapp/IRegistration$Stub;,
        Lcom/android/rkpdapp/IRegistration$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.android.rkpdapp.IRegistration"


# virtual methods
.method public abstract cancelGetKey(Lcom/android/rkpdapp/IGetKeyCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract getKey(ILcom/android/rkpdapp/IGetKeyCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract storeUpgradedKeyAsync([B[BLcom/android/rkpdapp/IStoreUpgradedKeyCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
