.class public interface abstract Landroid/uwb/timesync/IBleLmpEventListener;
.super Ljava/lang/Object;
.source "IBleLmpEventListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/timesync/IBleLmpEventListener$Stub;,
        Landroid/uwb/timesync/IBleLmpEventListener$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.uwb.timesync.IBleLmpEventListener"


# virtual methods
.method public abstract blacklist onTimestamp([BLandroid/uwb/timesync/BleTimestamp;III)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
