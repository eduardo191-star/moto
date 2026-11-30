.class public interface abstract Lcom/newcalllib/datachannel/V1_0/IDCSendDataCallback;
.super Ljava/lang/Object;
.source "IDCSendDataCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/newcalllib/datachannel/V1_0/IDCSendDataCallback$Stub;,
        Lcom/newcalllib/datachannel/V1_0/IDCSendDataCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.newcalllib.datachannel.V1_0.IDCSendDataCallback"


# virtual methods
.method public abstract onSendDataResult(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
