.class public interface abstract Lcom/newcalllib/datachannel/V1_0/IImsDCObserver;
.super Ljava/lang/Object;
.source "IImsDCObserver.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/newcalllib/datachannel/V1_0/IImsDCObserver$Stub;,
        Lcom/newcalllib/datachannel/V1_0/IImsDCObserver$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.newcalllib.datachannel.V1_0.IImsDCObserver"


# virtual methods
.method public abstract onDataChannelStateChange(Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;I)V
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
