.class public interface abstract Lcom/tms/nfc/IHciCallback;
.super Ljava/lang/Object;
.source "IHciCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tms/nfc/IHciCallback$Stub;,
        Lcom/tms/nfc/IHciCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.tms.nfc.IHciCallback"


# virtual methods
.method public abstract onHciDataReceive([B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
