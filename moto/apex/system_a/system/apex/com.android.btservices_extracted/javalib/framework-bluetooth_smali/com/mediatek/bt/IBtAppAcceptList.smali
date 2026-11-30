.class public interface abstract Lcom/mediatek/bt/IBtAppAcceptList;
.super Ljava/lang/Object;
.source "IBtAppAcceptList.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/bt/IBtAppAcceptList$Stub;,
        Lcom/mediatek/bt/IBtAppAcceptList$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "com.mediatek.bt.IBtAppAcceptList"


# virtual methods
.method public abstract blacklist updateAppList()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
