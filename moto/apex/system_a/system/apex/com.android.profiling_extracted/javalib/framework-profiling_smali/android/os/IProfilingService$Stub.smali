.class public abstract Landroid/os/IProfilingService$Stub;
.super Landroid/os/Binder;
.source "IProfilingService.java"

# interfaces
.implements Landroid/os/IProfilingService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/IProfilingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/IProfilingService$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_generalListenerAdded:I = 0x3

.field static final blacklist TRANSACTION_receiveFileDescriptor:I = 0x5

.field static final blacklist TRANSACTION_registerResultsCallback:I = 0x2

.field static final blacklist TRANSACTION_requestCancel:I = 0x4

.field static final blacklist TRANSACTION_requestProfiling:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 39
    const-string v0, "android.os.IProfilingService"

    invoke-virtual {p0, p0, v0}, Landroid/os/IProfilingService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 40
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/os/IProfilingService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 47
    if-nez p0, :cond_4

    .line 48
    const/4 v0, 0x0

    return-object v0

    .line 50
    :cond_4
    const-string v0, "android.os.IProfilingService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 51
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/os/IProfilingService;

    if-eqz v1, :cond_14

    .line 52
    move-object v1, v0

    check-cast v1, Landroid/os/IProfilingService;

    return-object v1

    .line 54
    :cond_14
    new-instance v1, Landroid/os/IProfilingService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/os/IProfilingService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 63
    packed-switch p0, :pswitch_data_14

    .line 87
    const/4 v0, 0x0

    return-object v0

    .line 83
    :pswitch_5
    const-string v0, "receiveFileDescriptor"

    return-object v0

    .line 79
    :pswitch_8
    const-string v0, "requestCancel"

    return-object v0

    .line 75
    :pswitch_b
    const-string v0, "generalListenerAdded"

    return-object v0

    .line 71
    :pswitch_e
    const-string v0, "registerResultsCallback"

    return-object v0

    .line 67
    :pswitch_11
    const-string v0, "requestProfiling"

    return-object v0

    :pswitch_data_14
    .packed-switch 0x1
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 58
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 265
    const/4 v0, 0x4

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 94
    invoke-static {p1}, Landroid/os/IProfilingService$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 30
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 98
    move-object/from16 v10, p0

    move/from16 v11, p1

    move-object/from16 v12, p2

    const-string v13, "android.os.IProfilingService"

    .line 99
    .local v13, "descriptor":Ljava/lang/String;
    const/4 v14, 0x1

    if-lt v11, v14, :cond_13

    const v0, 0xffffff

    if-gt v11, v0, :cond_13

    .line 100
    invoke-virtual {v12, v13}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    :cond_13
    const v0, 0x5f4e5446

    if-ne v11, v0, :cond_1e

    .line 103
    move-object/from16 v15, p3

    invoke-virtual {v15, v13}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 104
    return v14

    .line 106
    :cond_1e
    move-object/from16 v15, p3

    packed-switch v11, :pswitch_data_a6

    .line 167
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 156
    :pswitch_28
    sget-object v0, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v12, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/os/ParcelFileDescriptor;

    .line 158
    .local v6, "_arg0":Landroid/os/ParcelFileDescriptor;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v7

    .line 160
    .local v7, "_arg1":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v16

    .line 161
    .local v16, "_arg2":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 162
    move-object/from16 v0, p0

    move-object v1, v6

    move-wide v2, v7

    move-wide/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Landroid/os/IProfilingService$Stub;->receiveFileDescriptor(Landroid/os/ParcelFileDescriptor;JJ)V

    .line 163
    goto :goto_a5

    .line 146
    .end local v6    # "_arg0":Landroid/os/ParcelFileDescriptor;
    .end local v7    # "_arg1":J
    .end local v16    # "_arg2":J
    :pswitch_46
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 148
    .local v0, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 149
    .local v2, "_arg1":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 150
    invoke-virtual {v10, v0, v1, v2, v3}, Landroid/os/IProfilingService$Stub;->requestCancel(JJ)V

    .line 151
    goto :goto_a5

    .line 140
    .end local v0    # "_arg0":J
    .end local v2    # "_arg1":J
    :pswitch_55
    invoke-virtual/range {p0 .. p0}, Landroid/os/IProfilingService$Stub;->generalListenerAdded()V

    .line 141
    goto :goto_a5

    .line 131
    :pswitch_59
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 133
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/os/IProfilingResultCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IProfilingResultCallback;

    move-result-object v1

    .line 134
    .local v1, "_arg1":Landroid/os/IProfilingResultCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 135
    invoke-virtual {v10, v0, v1}, Landroid/os/IProfilingService$Stub;->registerResultsCallback(ZLandroid/os/IProfilingResultCallback;)V

    .line 136
    goto :goto_a5

    .line 111
    .end local v0    # "_arg0":Z
    .end local v1    # "_arg1":Landroid/os/IProfilingResultCallback;
    :pswitch_6c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 113
    .local v16, "_arg0":I
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v12, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Landroid/os/Bundle;

    .line 115
    .local v17, "_arg1":Landroid/os/Bundle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v18

    .line 117
    .local v18, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v19

    .line 119
    .local v19, "_arg3":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v20

    .line 121
    .local v20, "_arg4":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v22

    .line 123
    .local v22, "_arg5":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v24

    .line 124
    .local v24, "_arg6":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 125
    move-object/from16 v0, p0

    move/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-wide/from16 v5, v20

    move-wide/from16 v7, v22

    move-object/from16 v9, v24

    invoke-virtual/range {v0 .. v9}, Landroid/os/IProfilingService$Stub;->requestProfiling(ILandroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;)V

    .line 126
    nop

    .line 170
    .end local v16    # "_arg0":I
    .end local v17    # "_arg1":Landroid/os/Bundle;
    .end local v18    # "_arg2":Ljava/lang/String;
    .end local v19    # "_arg3":Ljava/lang/String;
    .end local v20    # "_arg4":J
    .end local v22    # "_arg5":J
    .end local v24    # "_arg6":Ljava/lang/String;
    :goto_a5
    return v14

    :pswitch_data_a6
    .packed-switch 0x1
        :pswitch_6c
        :pswitch_59
        :pswitch_55
        :pswitch_46
        :pswitch_28
    .end packed-switch
.end method
