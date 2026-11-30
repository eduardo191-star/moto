.class public interface abstract Lcom/motorola/datacollection/IDataCollectionListener;
.super Ljava/lang/Object;
.source "IDataCollectionListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/datacollection/IDataCollectionListener$Stub;,
        Lcom/motorola/datacollection/IDataCollectionListener$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "com.motorola.datacollection.IDataCollectionListener"


# virtual methods
.method public abstract blacklist onEventLog(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onOldLogs(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
