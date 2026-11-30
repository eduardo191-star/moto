.class public interface abstract Lcom/tms/nfc/IM1RawDataModeCallback;
.super Ljava/lang/Object;
.source "IM1RawDataModeCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tms/nfc/IM1RawDataModeCallback$Stub;,
        Lcom/tms/nfc/IM1RawDataModeCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.tms.nfc.IM1RawDataModeCallback"


# virtual methods
.method public abstract onM1RawDataModeAuthResult(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
