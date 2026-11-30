.class public abstract Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController$Stub;
.super Landroid/os/Binder;
.source "IImsDataChannelServiceController.java"

# interfaces
.implements Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_createImsDataChannel:I = 0x1

.field static final TRANSACTION_setImsDataChannelCallback:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 31
    const-string v0, "com.newcalllib.datachannel.V1_0.IImsDataChannelServiceController"

    invoke-virtual {p0, p0, v0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 32
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 39
    if-nez p0, :cond_4

    .line 40
    const/4 v0, 0x0

    return-object v0

    .line 42
    :cond_4
    const-string v0, "com.newcalllib.datachannel.V1_0.IImsDataChannelServiceController"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 43
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController;

    if-eqz v1, :cond_14

    .line 44
    move-object v1, v0

    check-cast v1, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController;

    return-object v1

    .line 46
    :cond_14
    new-instance v1, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 50
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 22
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    move/from16 v0, p1

    const-string v1, "com.newcalllib.datachannel.V1_0.IImsDataChannelServiceController"

    .line 55
    .local v1, "descriptor":Ljava/lang/String;
    const/4 v2, 0x1

    if-lt v0, v2, :cond_12

    const v3, 0xffffff

    if-gt v0, v3, :cond_12

    .line 56
    move-object/from16 v3, p2

    invoke-virtual {v3, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    goto :goto_14

    .line 55
    :cond_12
    move-object/from16 v3, p2

    .line 58
    :goto_14
    const v4, 0x5f4e5446

    if-ne v0, v4, :cond_1f

    .line 59
    move-object/from16 v4, p3

    invoke-virtual {v4, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 60
    return v2

    .line 62
    :cond_1f
    move-object/from16 v4, p3

    packed-switch v0, :pswitch_data_70

    .line 96
    move-object/from16 v14, p0

    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    return v2

    .line 84
    :pswitch_2b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;

    move-result-object v5

    .line 86
    .local v5, "_arg0":Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 88
    .local v6, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v7

    .line 89
    .local v7, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 90
    move-object/from16 v14, p0

    invoke-virtual {v14, v5, v6, v7}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController$Stub;->setImsDataChannelCallback(Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;ILjava/lang/String;)V

    .line 91
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 92
    goto :goto_6f

    .line 67
    .end local v5    # "_arg0":Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;
    .end local v6    # "_arg1":I
    .end local v7    # "_arg2":Ljava/lang/String;
    :pswitch_47
    move-object/from16 v14, p0

    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v5

    .line 69
    .local v5, "_arg0":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 71
    .local v6, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 73
    .local v7, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v15

    .line 75
    .local v15, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v16

    .line 76
    .local v16, "_arg4":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 77
    move-object/from16 v8, p0

    move-object v9, v5

    move-object v10, v6

    move v11, v7

    move-object v12, v15

    move-object/from16 v13, v16

    invoke-virtual/range {v8 .. v13}, Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController$Stub;->createImsDataChannel([Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 79
    nop

    .line 99
    .end local v5    # "_arg0":[Ljava/lang/String;
    .end local v6    # "_arg1":Ljava/lang/String;
    .end local v7    # "_arg2":I
    .end local v15    # "_arg3":Ljava/lang/String;
    .end local v16    # "_arg4":Ljava/lang/String;
    :goto_6f
    return v2

    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_47
        :pswitch_2b
    .end packed-switch
.end method
