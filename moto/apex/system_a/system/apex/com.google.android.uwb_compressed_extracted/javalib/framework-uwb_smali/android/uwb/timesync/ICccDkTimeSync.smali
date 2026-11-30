.class public interface abstract Landroid/uwb/timesync/ICccDkTimeSync;
.super Ljava/lang/Object;
.source "ICccDkTimeSync.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/timesync/ICccDkTimeSync$Stub;,
        Landroid/uwb/timesync/ICccDkTimeSync$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.uwb.timesync.ICccDkTimeSync"


# virtual methods
.method public abstract blacklist getApiVersion(Landroid/uwb/timesync/Version;Landroid/uwb/timesync/Version;Landroid/uwb/timesync/IVersionListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist registerBleLmpEventListener([BLandroid/uwb/timesync/IBleLmpEventListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist registerEventCallback([BLandroid/uwb/timesync/IEventCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist unregisterEventCallback([B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
