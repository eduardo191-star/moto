.class public interface abstract Landroid/federatedcompute/aidl/IIsFeatureEnabledCallback;
.super Ljava/lang/Object;
.source "IIsFeatureEnabledCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/federatedcompute/aidl/IIsFeatureEnabledCallback$Stub;,
        Landroid/federatedcompute/aidl/IIsFeatureEnabledCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.federatedcompute.aidl.IIsFeatureEnabledCallback"


# virtual methods
.method public abstract blacklist onResult(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
