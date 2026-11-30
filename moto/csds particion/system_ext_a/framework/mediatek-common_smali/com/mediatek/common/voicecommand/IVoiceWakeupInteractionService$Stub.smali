.class public abstract Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService$Stub;
.super Landroid/os/Binder;
.source "IVoiceWakeupInteractionService.java"

# interfaces
.implements Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_registerCallback:I = 0x1

.field static final blacklist TRANSACTION_setCurrentUserOnSwitch:I = 0x4

.field static final blacklist TRANSACTION_startRecognition:I = 0x2

.field static final blacklist TRANSACTION_stopRecognition:I = 0x3


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 40
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 41
    const-string v0, "com.mediatek.common.voicecommand.IVoiceWakeupInteractionService"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 42
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 49
    if-nez p0, :cond_4

    .line 50
    const/4 v0, 0x0

    return-object v0

    .line 52
    :cond_4
    const-string v0, "com.mediatek.common.voicecommand.IVoiceWakeupInteractionService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 53
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService;

    if-eqz v1, :cond_14

    .line 54
    move-object v1, v0

    check-cast v1, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService;

    return-object v1

    .line 56
    :cond_14
    new-instance v1, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 60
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

    .line 64
    const-string v0, "com.mediatek.common.voicecommand.IVoiceWakeupInteractionService"

    .line 65
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 66
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 68
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 69
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 70
    return v1

    .line 72
    :cond_16
    packed-switch p1, :pswitch_data_56

    .line 108
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 100
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 101
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 102
    invoke-virtual {p0, v2}, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService$Stub;->setCurrentUserOnSwitch(I)V

    .line 103
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 104
    goto :goto_54

    .line 92
    .end local v2    # "_arg0":I
    :pswitch_2c
    invoke-virtual {p0}, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService$Stub;->stopRecognition()Z

    move-result v2

    .line 93
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 94
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 95
    goto :goto_54

    .line 85
    .end local v2    # "_result":Z
    :pswitch_37
    invoke-virtual {p0}, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService$Stub;->startRecognition()Z

    move-result v2

    .line 86
    .restart local v2    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 87
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 88
    goto :goto_54

    .line 77
    .end local v2    # "_result":Z
    :pswitch_42
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionCallback;

    move-result-object v2

    .line 78
    .local v2, "_arg0":Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 79
    invoke-virtual {p0, v2}, Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionService$Stub;->registerCallback(Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionCallback;)V

    .line 80
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 81
    nop

    .line 111
    .end local v2    # "_arg0":Lcom/mediatek/common/voicecommand/IVoiceWakeupInteractionCallback;
    :goto_54
    return v1

    nop

    :pswitch_data_56
    .packed-switch 0x1
        :pswitch_42
        :pswitch_37
        :pswitch_2c
        :pswitch_1e
    .end packed-switch
.end method
