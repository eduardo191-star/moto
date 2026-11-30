.class public abstract Lcom/mediatek/datashaping/IDataShapingManager$Stub;
.super Landroid/os/Binder;
.source "IDataShapingManager.java"

# interfaces
.implements Lcom/mediatek/datashaping/IDataShapingManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/datashaping/IDataShapingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/datashaping/IDataShapingManager$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_disableDataShaping:I = 0x2

.field static final blacklist TRANSACTION_enableDataShaping:I = 0x1

.field static final blacklist TRANSACTION_isDataShapingWhitelistApp:I = 0x5

.field static final blacklist TRANSACTION_openLteDataUpLinkGate:I = 0x3

.field static final blacklist TRANSACTION_setDeviceIdleMode:I = 0x4


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 42
    const-string v0, "com.mediatek.datashaping.IDataShapingManager"

    invoke-virtual {p0, p0, v0}, Lcom/mediatek/datashaping/IDataShapingManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 43
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lcom/mediatek/datashaping/IDataShapingManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 50
    if-nez p0, :cond_4

    .line 51
    const/4 v0, 0x0

    return-object v0

    .line 53
    :cond_4
    const-string v0, "com.mediatek.datashaping.IDataShapingManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 54
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/mediatek/datashaping/IDataShapingManager;

    if-eqz v1, :cond_14

    .line 55
    move-object v1, v0

    check-cast v1, Lcom/mediatek/datashaping/IDataShapingManager;

    return-object v1

    .line 57
    :cond_14
    new-instance v1, Lcom/mediatek/datashaping/IDataShapingManager$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/mediatek/datashaping/IDataShapingManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 61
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

    .line 65
    const-string v0, "com.mediatek.datashaping.IDataShapingManager"

    .line 66
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 67
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 69
    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 70
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 71
    return v1

    .line 73
    :cond_16
    packed-switch p1, :pswitch_data_60

    .line 118
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 109
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 110
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 111
    invoke-virtual {p0, v2}, Lcom/mediatek/datashaping/IDataShapingManager$Stub;->isDataShapingWhitelistApp(Ljava/lang/String;)Z

    move-result v3

    .line 112
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 113
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 114
    goto :goto_5e

    .line 100
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_30
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 101
    .local v2, "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 102
    invoke-virtual {p0, v2}, Lcom/mediatek/datashaping/IDataShapingManager$Stub;->setDeviceIdleMode(Z)V

    .line 103
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 104
    goto :goto_5e

    .line 90
    .end local v2    # "_arg0":Z
    :pswitch_3e
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 91
    .restart local v2    # "_arg0":Z
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 92
    invoke-virtual {p0, v2}, Lcom/mediatek/datashaping/IDataShapingManager$Stub;->openLteDataUpLinkGate(Z)Z

    move-result v3

    .line 93
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 94
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 95
    goto :goto_5e

    .line 83
    .end local v2    # "_arg0":Z
    .end local v3    # "_result":Z
    :pswitch_50
    invoke-virtual {p0}, Lcom/mediatek/datashaping/IDataShapingManager$Stub;->disableDataShaping()V

    .line 84
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 85
    goto :goto_5e

    .line 77
    :pswitch_57
    invoke-virtual {p0}, Lcom/mediatek/datashaping/IDataShapingManager$Stub;->enableDataShaping()V

    .line 78
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 79
    nop

    .line 121
    :goto_5e
    return v1

    nop

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_57
        :pswitch_50
        :pswitch_3e
        :pswitch_30
        :pswitch_1e
    .end packed-switch
.end method
