.class public interface abstract Landroid/uwb/timesync/IVersionListener;
.super Ljava/lang/Object;
.source "IVersionListener.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/timesync/IVersionListener$Stub;,
        Landroid/uwb/timesync/IVersionListener$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.uwb.timesync.IVersionListener"


# virtual methods
.method public abstract blacklist onVersion(Landroid/uwb/timesync/Version;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
