.class public abstract Lcom/mediatek/internal/telecom/ICallRecorderService$Stub;
.super Landroid/os/Binder;
.source "ICallRecorderService.java"

# interfaces
.implements Lcom/mediatek/internal/telecom/ICallRecorderService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telecom/ICallRecorderService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telecom/ICallRecorderService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_setCallback:I = 0x3

.field static final blacklist TRANSACTION_startVoiceRecord:I = 0x1

.field static final blacklist TRANSACTION_stopVoiceRecord:I = 0x2


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 33
    const-string v0, "com.mediatek.internal.telecom.ICallRecorderService"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/internal/telecom/ICallRecorderService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 34
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telecom/ICallRecorderService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 41
    if-nez p0, :cond_4

    .line 42
    const/4 v0, 0x0

    return-object v0

    .line 44
    :cond_4
    const-string v0, "com.mediatek.internal.telecom.ICallRecorderService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 45
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/internal/telecom/ICallRecorderService;

    if-eqz v1, :cond_14

    .line 46
    move-object v1, v0

    check-cast v1, Lcom/mediatek/internal/telecom/ICallRecorderService;

    return-object v1

    .line 48
    :cond_14
    new-instance v1, Lcom/mediatek/internal/telecom/ICallRecorderService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telecom/ICallRecorderService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 52
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 56
    const-string v0, "com.mediatek.internal.telecom.ICallRecorderService"

    .line 57
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 58
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 60
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 61
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 62
    return v1

    .line 64
    :cond_16
    packed-switch p1, :pswitch_data_36

    .line 86
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 79
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telecom/ICallRecorderCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telecom/ICallRecorderCallback;

    move-result-object v2

    .line 80
    .local v2, "_arg0":Lcom/mediatek/internal/telecom/ICallRecorderCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 81
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telecom/ICallRecorderService$Stub;->setCallback(Lcom/mediatek/internal/telecom/ICallRecorderCallback;)V

    .line 82
    goto :goto_35

    .line 73
    .end local v2    # "_arg0":Lcom/mediatek/internal/telecom/ICallRecorderCallback;
    :pswitch_2d
    invoke-virtual {p0}, Lcom/mediatek/internal/telecom/ICallRecorderService$Stub;->stopVoiceRecord()V

    .line 74
    goto :goto_35

    .line 68
    :pswitch_31
    invoke-virtual {p0}, Lcom/mediatek/internal/telecom/ICallRecorderService$Stub;->startVoiceRecord()V

    .line 69
    nop

    .line 89
    :goto_35
    return v1

    :pswitch_data_36
    .packed-switch 0x1
        :pswitch_31
        :pswitch_2d
        :pswitch_1e
    .end packed-switch
.end method
