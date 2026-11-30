.class public interface abstract Landroid/uwb/IChannelUsageCallback;
.super Ljava/lang/Object;
.source "IChannelUsageCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/IChannelUsageCallback$_Parcel;,
        Landroid/uwb/IChannelUsageCallback$Stub;,
        Landroid/uwb/IChannelUsageCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.uwb.IChannelUsageCallback"


# virtual methods
.method public abstract blacklist onChannelUsageUpdated(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/uwb/ChannelUsage;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
