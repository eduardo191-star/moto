.class public interface abstract Landroid/nfc/INfcOemExtensionCallback;
.super Ljava/lang/Object;
.source "INfcOemExtensionCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/nfc/INfcOemExtensionCallback$Stub;,
        Landroid/nfc/INfcOemExtensionCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.nfc.INfcOemExtensionCallback"


# virtual methods
.method public abstract blacklist onTagConnected(ZLandroid/nfc/Tag;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
