.class public interface abstract Lcom/payjoy/service/IMotoPayJoyDynamicManager;
.super Ljava/lang/Object;
.source "IMotoPayJoyDynamicManager.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub;,
        Lcom/payjoy/service/IMotoPayJoyDynamicManager$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "com.payjoy.service.IMotoPayJoyDynamicManager"


# virtual methods
.method public abstract blacklist enableAccess()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist isAccessSupported()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
