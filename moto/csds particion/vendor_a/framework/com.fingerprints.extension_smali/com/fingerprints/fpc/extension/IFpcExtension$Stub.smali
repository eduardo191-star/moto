.class public abstract Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;
.super Landroid/os/Binder;
.source "IFpcExtension.java"

# interfaces
.implements Lcom/fingerprints/fpc/extension/IFpcExtension;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/fpc/extension/IFpcExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/fpc/extension/IFpcExtension$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final TRANSACTION_request:I = 0x1

.field static final TRANSACTION_setCallback:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 44
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 45
    invoke-virtual {p0}, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->markVintfStability()V

    .line 46
    sget-object v0, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 47
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/fingerprints/fpc/extension/IFpcExtension;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 54
    if-nez p0, :cond_4

    .line 55
    const/4 v0, 0x0

    return-object v0

    .line 57
    :cond_4
    sget-object v0, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 58
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/fingerprints/fpc/extension/IFpcExtension;

    if-eqz v1, :cond_14

    .line 59
    move-object v1, v0

    check-cast v1, Lcom/fingerprints/fpc/extension/IFpcExtension;

    return-object v1

    .line 61
    :cond_14
    new-instance v1, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 70
    sparse-switch p0, :sswitch_data_12

    .line 90
    const/4 v0, 0x0

    return-object v0

    .line 82
    :sswitch_5
    const-string v0, "getInterfaceVersion"

    return-object v0

    .line 86
    :sswitch_8
    const-string v0, "getInterfaceHash"

    return-object v0

    .line 78
    :sswitch_b
    const-string v0, "setCallback"

    return-object v0

    .line 74
    :sswitch_e
    const-string v0, "request"

    return-object v0

    nop

    :sswitch_data_12
    .sparse-switch
        0x1 -> :sswitch_e
        0x2 -> :sswitch_b
        0xfffffe -> :sswitch_8
        0xffffff -> :sswitch_5
    .end sparse-switch
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 65
    return-object p0
.end method

.method public getMaxTransactionId()I
    .registers 2

    .line 260
    const v0, 0xfffffe

    return v0
.end method

.method public getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 97
    invoke-static {p1}, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 10
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 101
    sget-object v0, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 102
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 103
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 105
    :cond_d
    sparse-switch p1, :sswitch_data_62

    .line 125
    packed-switch p1, :pswitch_data_70

    .line 152
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 109
    :sswitch_18
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 110
    return v1

    .line 114
    :sswitch_1c
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 115
    invoke-virtual {p0}, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->getInterfaceVersion()I

    move-result v2

    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 116
    return v1

    .line 120
    :sswitch_27
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 121
    invoke-virtual {p0}, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 122
    return v1

    .line 143
    :pswitch_32
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/fingerprints/fpc/extension/IFpcExtensionCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;

    move-result-object v2

    .line 144
    .local v2, "_arg0":Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 145
    invoke-virtual {p0, v2}, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->setCallback(Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;)I

    move-result v3

    .line 146
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 147
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 148
    goto :goto_61

    .line 130
    .end local v2    # "_arg0":Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;
    .end local v3    # "_result":I
    :pswitch_48
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 132
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 133
    .local v3, "_arg1":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 134
    invoke-virtual {p0, v2, v3}, Lcom/fingerprints/fpc/extension/IFpcExtension$Stub;->request(I[B)I

    move-result v4

    .line 135
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 136
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 137
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 138
    nop

    .line 155
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":[B
    .end local v4    # "_result":I
    :goto_61
    return v1

    :sswitch_data_62
    .sparse-switch
        0xfffffe -> :sswitch_27
        0xffffff -> :sswitch_1c
        0x5f4e5446 -> :sswitch_18
    .end sparse-switch

    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_48
        :pswitch_32
    .end packed-switch
.end method
