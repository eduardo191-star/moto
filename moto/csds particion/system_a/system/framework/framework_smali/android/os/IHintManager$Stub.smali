.class public abstract Landroid/os/IHintManager$Stub;
.super Landroid/os/Binder;
.source "IHintManager.java"

# interfaces
.implements Landroid/os/IHintManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/IHintManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/IHintManager$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_closeSessionChannel:I = 0x6

.field static final blacklist TRANSACTION_createHintSessionWithConfig:I = 0x1

.field static final blacklist TRANSACTION_getHintSessionPreferredRate:I = 0x2

.field static final blacklist TRANSACTION_getHintSessionThreadIds:I = 0x4

.field static final blacklist TRANSACTION_getSessionChannel:I = 0x5

.field static final blacklist TRANSACTION_setHintSessionThreads:I = 0x3


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 60
    const-string v0, "android.os.IHintManager"

    invoke-virtual {p0, p0, v0}, Landroid/os/IHintManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 61
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/os/IHintManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 68
    if-nez p0, :cond_4

    .line 69
    const/4 v0, 0x0

    return-object v0

    .line 71
    :cond_4
    const-string v0, "android.os.IHintManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 72
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/os/IHintManager;

    if-eqz v1, :cond_14

    .line 73
    move-object v1, v0

    check-cast v1, Landroid/os/IHintManager;

    return-object v1

    .line 75
    :cond_14
    new-instance v1, Landroid/os/IHintManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/os/IHintManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 84
    packed-switch p0, :pswitch_data_18

    .line 112
    const/4 v0, 0x0

    return-object v0

    .line 108
    :pswitch_5
    const-string v0, "closeSessionChannel"

    return-object v0

    .line 104
    :pswitch_8
    const-string v0, "getSessionChannel"

    return-object v0

    .line 100
    :pswitch_b
    const-string v0, "getHintSessionThreadIds"

    return-object v0

    .line 96
    :pswitch_e
    const-string/jumbo v0, "setHintSessionThreads"

    return-object v0

    .line 92
    :pswitch_12
    const-string v0, "getHintSessionPreferredRate"

    return-object v0

    .line 88
    :pswitch_15
    const-string v0, "createHintSessionWithConfig"

    return-object v0

    :pswitch_data_18
    .packed-switch 0x1
        :pswitch_15
        :pswitch_12
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 79
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 345
    const/4 v0, 0x5

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 119
    invoke-static {p1}, Landroid/os/IHintManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 24
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 123
    move-object/from16 v7, p0

    move/from16 v8, p1

    move-object/from16 v9, p3

    const-string v10, "android.os.IHintManager"

    .line 124
    .local v10, "descriptor":Ljava/lang/String;
    const/4 v11, 0x1

    if-lt v8, v11, :cond_16

    const v0, 0xffffff

    if-gt v8, v0, :cond_16

    .line 125
    move-object/from16 v12, p2

    invoke-virtual {v12, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    goto :goto_18

    .line 124
    :cond_16
    move-object/from16 v12, p2

    .line 127
    :goto_18
    const v0, 0x5f4e5446

    if-ne v8, v0, :cond_21

    .line 128
    invoke-virtual {v9, v10}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 129
    return v11

    .line 131
    :cond_21
    packed-switch v8, :pswitch_data_aa

    .line 197
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 192
    :pswitch_29
    invoke-virtual/range {p0 .. p0}, Landroid/os/IHintManager$Stub;->closeSessionChannel()V

    .line 193
    goto/16 :goto_a9

    .line 183
    :pswitch_2e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 184
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 185
    invoke-virtual {v7, v0}, Landroid/os/IHintManager$Stub;->getSessionChannel(Landroid/os/IBinder;)Landroid/hardware/power/ChannelConfig;

    move-result-object v1

    .line 186
    .local v1, "_result":Landroid/hardware/power/ChannelConfig;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 187
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 188
    goto :goto_a9

    .line 173
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_result":Landroid/hardware/power/ChannelConfig;
    :pswitch_40
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/IHintSession$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IHintSession;

    move-result-object v0

    .line 174
    .local v0, "_arg0":Landroid/os/IHintSession;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 175
    invoke-virtual {v7, v0}, Landroid/os/IHintManager$Stub;->getHintSessionThreadIds(Landroid/os/IHintSession;)[I

    move-result-object v1

    .line 176
    .local v1, "_result":[I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 177
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 178
    goto :goto_a9

    .line 162
    .end local v0    # "_arg0":Landroid/os/IHintSession;
    .end local v1    # "_result":[I
    :pswitch_56
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/IHintSession$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IHintSession;

    move-result-object v0

    .line 164
    .restart local v0    # "_arg0":Landroid/os/IHintSession;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 165
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 166
    invoke-virtual {v7, v0, v1}, Landroid/os/IHintManager$Stub;->setHintSessionThreads(Landroid/os/IHintSession;[I)V

    .line 167
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 168
    goto :goto_a9

    .line 154
    .end local v0    # "_arg0":Landroid/os/IHintSession;
    .end local v1    # "_arg1":[I
    :pswitch_6c
    invoke-virtual/range {p0 .. p0}, Landroid/os/IHintManager$Stub;->getHintSessionPreferredRate()J

    move-result-wide v0

    .line 155
    .local v0, "_result":J
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 156
    invoke-virtual {v9, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 157
    goto :goto_a9

    .line 136
    .end local v0    # "_result":J
    :pswitch_77
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v13

    .line 138
    .local v13, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v14

    .line 140
    .local v14, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v15

    .line 142
    .local v15, "_arg2":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 144
    .local v17, "_arg3":I
    new-instance v0, Landroid/hardware/power/SessionConfig;

    invoke-direct {v0}, Landroid/hardware/power/SessionConfig;-><init>()V

    move-object v6, v0

    .line 145
    .local v6, "_arg4":Landroid/hardware/power/SessionConfig;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 146
    move-object/from16 v0, p0

    move-object v1, v13

    move-object v2, v14

    move-wide v3, v15

    move/from16 v5, v17

    move-object/from16 v18, v6

    .end local v6    # "_arg4":Landroid/hardware/power/SessionConfig;
    .local v18, "_arg4":Landroid/hardware/power/SessionConfig;
    invoke-virtual/range {v0 .. v6}, Landroid/os/IHintManager$Stub;->createHintSessionWithConfig(Landroid/os/IBinder;[IJILandroid/hardware/power/SessionConfig;)Landroid/os/IHintSession;

    move-result-object v0

    .line 147
    .local v0, "_result":Landroid/os/IHintSession;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 148
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 149
    move-object/from16 v1, v18

    .end local v18    # "_arg4":Landroid/hardware/power/SessionConfig;
    .local v1, "_arg4":Landroid/hardware/power/SessionConfig;
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 150
    nop

    .line 200
    .end local v0    # "_result":Landroid/os/IHintSession;
    .end local v1    # "_arg4":Landroid/hardware/power/SessionConfig;
    .end local v13    # "_arg0":Landroid/os/IBinder;
    .end local v14    # "_arg1":[I
    .end local v15    # "_arg2":J
    .end local v17    # "_arg3":I
    :goto_a9
    return v11

    :pswitch_data_aa
    .packed-switch 0x1
        :pswitch_77
        :pswitch_6c
        :pswitch_56
        :pswitch_40
        :pswitch_2e
        :pswitch_29
    .end packed-switch
.end method
