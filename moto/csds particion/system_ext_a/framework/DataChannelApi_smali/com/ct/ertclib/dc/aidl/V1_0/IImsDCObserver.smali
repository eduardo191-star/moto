.class public interface abstract Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver;
.super Ljava/lang/Object;
.source "IImsDCObserver.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Stub;,
        Lcom/ct/ertclib/dc/aidl/V1_0/IImsDCObserver$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.ct.ertclib.dc.aidl.V1_0.IImsDCObserver"


# virtual methods
.method public abstract onDataChannelStateChange(Lcom/ct/ertclib/dc/aidl/V1_0/ImsDCStatus;ILjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onMessage([BI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
