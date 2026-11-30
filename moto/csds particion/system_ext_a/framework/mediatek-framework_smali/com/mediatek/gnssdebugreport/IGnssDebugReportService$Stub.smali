.class public abstract Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub;
.super Landroid/os/Binder;
.source "IGnssDebugReportService.java"

# interfaces
.implements Lcom/mediatek/gnssdebugreport/IGnssDebugReportService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/gnssdebugreport/IGnssDebugReportService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addListener:I = 0x5

.field static final blacklist TRANSACTION_removeListener:I = 0x6

.field static final blacklist TRANSACTION_startDebug:I = 0x1

.field static final blacklist TRANSACTION_startRecReport:I = 0x3

.field static final blacklist TRANSACTION_stopDebug:I = 0x2

.field static final blacklist TRANSACTION_stopRecReport:I = 0x4


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 43
    const-string v0, "com.mediatek.gnssdebugreport.IGnssDebugReportService"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 44
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/gnssdebugreport/IGnssDebugReportService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 51
    if-nez p0, :cond_4

    .line 52
    const/4 v0, 0x0

    return-object v0

    .line 54
    :cond_4
    const-string v0, "com.mediatek.gnssdebugreport.IGnssDebugReportService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 55
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService;

    if-eqz v1, :cond_14

    .line 56
    move-object v1, v0

    check-cast v1, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService;

    return-object v1

    .line 58
    :cond_14
    new-instance v1, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 62
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 9
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 66
    const-string v0, "com.mediatek.gnssdebugreport.IGnssDebugReportService"

    .line 67
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 68
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 70
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 71
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 72
    return v1

    .line 74
    :cond_16
    packed-switch p1, :pswitch_data_88

    .line 130
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 123
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/gnssdebugreport/IDebugReportCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/gnssdebugreport/IDebugReportCallback;

    move-result-object v2

    .line 124
    .local v2, "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 125
    invoke-virtual {p0, v2}, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub;->removeListener(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)V

    .line 126
    goto :goto_86

    .line 115
    .end local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    :pswitch_2d
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/gnssdebugreport/IDebugReportCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/gnssdebugreport/IDebugReportCallback;

    move-result-object v2

    .line 116
    .restart local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 117
    invoke-virtual {p0, v2}, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub;->addListener(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)V

    .line 118
    goto :goto_86

    .line 107
    .end local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    :pswitch_3c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/gnssdebugreport/IDebugReportCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/gnssdebugreport/IDebugReportCallback;

    move-result-object v2

    .line 108
    .restart local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 109
    invoke-virtual {p0, v2}, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub;->stopRecReport(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)V

    .line 110
    goto :goto_86

    .line 99
    .end local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    :pswitch_4b
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/gnssdebugreport/IDebugReportCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/gnssdebugreport/IDebugReportCallback;

    move-result-object v2

    .line 100
    .restart local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 101
    invoke-virtual {p0, v2}, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub;->startRecReport(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)V

    .line 102
    goto :goto_86

    .line 89
    .end local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    :pswitch_5a
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/gnssdebugreport/IDebugReportCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/gnssdebugreport/IDebugReportCallback;

    move-result-object v2

    .line 90
    .restart local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 91
    invoke-virtual {p0, v2}, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub;->stopDebug(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)Z

    move-result v3

    .line 92
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 93
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 94
    goto :goto_86

    .line 79
    .end local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    .end local v3    # "_result":Z
    :pswitch_70
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/gnssdebugreport/IDebugReportCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/gnssdebugreport/IDebugReportCallback;

    move-result-object v2

    .line 80
    .restart local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 81
    invoke-virtual {p0, v2}, Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Stub;->startDebug(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)Z

    move-result v3

    .line 82
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 83
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 84
    nop

    .line 133
    .end local v2    # "_arg0":Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    .end local v3    # "_result":Z
    :goto_86
    return v1

    nop

    :pswitch_data_88
    .packed-switch 0x1
        :pswitch_70
        :pswitch_5a
        :pswitch_4b
        :pswitch_3c
        :pswitch_2d
        :pswitch_1e
    .end packed-switch
.end method
