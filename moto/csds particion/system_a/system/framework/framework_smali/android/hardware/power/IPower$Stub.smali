.class public abstract Landroid/hardware/power/IPower$Stub;
.super Landroid/os/Binder;
.source "IPower.java"

# interfaces
.implements Landroid/hardware/power/IPower;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/power/IPower;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/power/IPower$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_closeSessionChannel:I = 0x9

.field static final blacklist TRANSACTION_createHintSession:I = 0x5

.field static final blacklist TRANSACTION_createHintSessionWithConfig:I = 0x7

.field static final blacklist TRANSACTION_getHintSessionPreferredRate:I = 0x6

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_getSessionChannel:I = 0x8

.field static final blacklist TRANSACTION_isBoostSupported:I = 0x4

.field static final blacklist TRANSACTION_isModeSupported:I = 0x2

.field static final blacklist TRANSACTION_setBoost:I = 0x3

.field static final blacklist TRANSACTION_setMode:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 71
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 72
    invoke-virtual {p0}, Landroid/hardware/power/IPower$Stub;->markVintfStability()V

    .line 73
    sget-object v0, Landroid/hardware/power/IPower$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Landroid/hardware/power/IPower$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 74
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/hardware/power/IPower;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 81
    if-nez p0, :cond_4

    .line 82
    const/4 v0, 0x0

    return-object v0

    .line 84
    :cond_4
    sget-object v0, Landroid/hardware/power/IPower$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 85
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/hardware/power/IPower;

    if-eqz v1, :cond_14

    .line 86
    move-object v1, v0

    check-cast v1, Landroid/hardware/power/IPower;

    return-object v1

    .line 88
    :cond_14
    new-instance v1, Landroid/hardware/power/IPower$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/hardware/power/IPower$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 97
    sparse-switch p0, :sswitch_data_26

    .line 145
    const/4 v0, 0x0

    return-object v0

    .line 137
    :sswitch_5
    const-string v0, "getInterfaceVersion"

    return-object v0

    .line 141
    :sswitch_8
    const-string v0, "getInterfaceHash"

    return-object v0

    .line 133
    :sswitch_b
    const-string v0, "closeSessionChannel"

    return-object v0

    .line 129
    :sswitch_e
    const-string v0, "getSessionChannel"

    return-object v0

    .line 125
    :sswitch_11
    const-string v0, "createHintSessionWithConfig"

    return-object v0

    .line 121
    :sswitch_14
    const-string v0, "getHintSessionPreferredRate"

    return-object v0

    .line 117
    :sswitch_17
    const-string v0, "createHintSession"

    return-object v0

    .line 113
    :sswitch_1a
    const-string v0, "isBoostSupported"

    return-object v0

    .line 109
    :sswitch_1d
    const-string v0, "setBoost"

    return-object v0

    .line 105
    :sswitch_20
    const-string v0, "isModeSupported"

    return-object v0

    .line 101
    :sswitch_23
    const-string v0, "setMode"

    return-object v0

    :sswitch_data_26
    .sparse-switch
        0x1 -> :sswitch_23
        0x2 -> :sswitch_20
        0x3 -> :sswitch_1d
        0x4 -> :sswitch_1a
        0x5 -> :sswitch_17
        0x6 -> :sswitch_14
        0x7 -> :sswitch_11
        0x8 -> :sswitch_e
        0x9 -> :sswitch_b
        0xfffffe -> :sswitch_8
        0xffffff -> :sswitch_5
    .end sparse-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 92
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 539
    const v0, 0xfffffe

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 152
    invoke-static {p1}, Landroid/hardware/power/IPower$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 26
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 156
    move-object/from16 v8, p0

    move/from16 v9, p1

    move-object/from16 v10, p3

    sget-object v11, Landroid/hardware/power/IPower$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 157
    .local v11, "descriptor":Ljava/lang/String;
    const v0, 0xffffff

    const/4 v12, 0x1

    if-lt v9, v12, :cond_16

    if-gt v9, v0, :cond_16

    .line 158
    move-object/from16 v13, p2

    invoke-virtual {v13, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    goto :goto_18

    .line 157
    :cond_16
    move-object/from16 v13, p2

    .line 160
    :goto_18
    const v1, 0x5f4e5446

    if-ne v9, v1, :cond_21

    .line 161
    invoke-virtual {v10, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 162
    return v12

    .line 164
    :cond_21
    if-ne v9, v0, :cond_2e

    .line 165
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 166
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/power/IPower$Stub;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 167
    return v12

    .line 169
    :cond_2e
    const v0, 0xfffffe

    if-ne v9, v0, :cond_3e

    .line 170
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 171
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/power/IPower$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 172
    return v12

    .line 174
    :cond_3e
    packed-switch v9, :pswitch_data_11a

    .line 284
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 275
    :pswitch_46
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 277
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 278
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 279
    invoke-virtual {v8, v0, v1}, Landroid/hardware/power/IPower$Stub;->closeSessionChannel(II)V

    .line 280
    goto/16 :goto_118

    .line 263
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_56
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 265
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 266
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 267
    invoke-virtual {v8, v0, v1}, Landroid/hardware/power/IPower$Stub;->getSessionChannel(II)Landroid/hardware/power/ChannelConfig;

    move-result-object v2

    .line 268
    .local v2, "_result":Landroid/hardware/power/ChannelConfig;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 269
    invoke-virtual {v10, v2, v12}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 270
    goto/16 :goto_118

    .line 242
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Landroid/hardware/power/ChannelConfig;
    :pswitch_6d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v14

    .line 244
    .local v14, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 246
    .local v15, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v16

    .line 248
    .local v16, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v17

    .line 250
    .local v17, "_arg3":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v19

    .line 252
    .local v19, "_arg4":I
    new-instance v0, Landroid/hardware/power/SessionConfig;

    invoke-direct {v0}, Landroid/hardware/power/SessionConfig;-><init>()V

    move-object v7, v0

    .line 253
    .local v7, "_arg5":Landroid/hardware/power/SessionConfig;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 254
    move-object/from16 v0, p0

    move v1, v14

    move v2, v15

    move-object/from16 v3, v16

    move-wide/from16 v4, v17

    move/from16 v6, v19

    move-object/from16 v20, v7

    .end local v7    # "_arg5":Landroid/hardware/power/SessionConfig;
    .local v20, "_arg5":Landroid/hardware/power/SessionConfig;
    invoke-virtual/range {v0 .. v7}, Landroid/hardware/power/IPower$Stub;->createHintSessionWithConfig(II[IJILandroid/hardware/power/SessionConfig;)Landroid/hardware/power/IPowerHintSession;

    move-result-object v0

    .line 255
    .local v0, "_result":Landroid/hardware/power/IPowerHintSession;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 256
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 257
    move-object/from16 v1, v20

    .end local v20    # "_arg5":Landroid/hardware/power/SessionConfig;
    .local v1, "_arg5":Landroid/hardware/power/SessionConfig;
    invoke-virtual {v10, v1, v12}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 258
    goto/16 :goto_118

    .line 234
    .end local v0    # "_result":Landroid/hardware/power/IPowerHintSession;
    .end local v1    # "_arg5":Landroid/hardware/power/SessionConfig;
    .end local v14    # "_arg0":I
    .end local v15    # "_arg1":I
    .end local v16    # "_arg2":[I
    .end local v17    # "_arg3":J
    .end local v19    # "_arg4":I
    :pswitch_a7
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/power/IPower$Stub;->getHintSessionPreferredRate()J

    move-result-wide v0

    .line 235
    .local v0, "_result":J
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 236
    invoke-virtual {v10, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 237
    goto :goto_118

    .line 219
    .end local v0    # "_result":J
    :pswitch_b2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 221
    .local v6, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 223
    .local v7, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v14

    .line 225
    .local v14, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v15

    .line 226
    .local v15, "_arg3":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 227
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move-object v3, v14

    move-wide v4, v15

    invoke-virtual/range {v0 .. v5}, Landroid/hardware/power/IPower$Stub;->createHintSession(II[IJ)Landroid/hardware/power/IPowerHintSession;

    move-result-object v0

    .line 228
    .local v0, "_result":Landroid/hardware/power/IPowerHintSession;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 229
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 230
    goto :goto_118

    .line 209
    .end local v0    # "_result":Landroid/hardware/power/IPowerHintSession;
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":I
    .end local v14    # "_arg2":[I
    .end local v15    # "_arg3":J
    :pswitch_d6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 210
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 211
    invoke-virtual {v8, v0}, Landroid/hardware/power/IPower$Stub;->isBoostSupported(I)Z

    move-result v1

    .line 212
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 213
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 214
    goto :goto_118

    .line 199
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_e8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 201
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 202
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 203
    invoke-virtual {v8, v0, v1}, Landroid/hardware/power/IPower$Stub;->setBoost(II)V

    .line 204
    goto :goto_118

    .line 189
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_f7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 190
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 191
    invoke-virtual {v8, v0}, Landroid/hardware/power/IPower$Stub;->isModeSupported(I)Z

    move-result v1

    .line 192
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 193
    invoke-virtual {v10, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 194
    goto :goto_118

    .line 179
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_109
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 181
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 182
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 183
    invoke-virtual {v8, v0, v1}, Landroid/hardware/power/IPower$Stub;->setMode(IZ)V

    .line 184
    nop

    .line 287
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    :goto_118
    return v12

    nop

    :pswitch_data_11a
    .packed-switch 0x1
        :pswitch_109
        :pswitch_f7
        :pswitch_e8
        :pswitch_d6
        :pswitch_b2
        :pswitch_a7
        :pswitch_6d
        :pswitch_56
        :pswitch_46
    .end packed-switch
.end method
