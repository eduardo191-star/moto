.class public abstract Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;
.super Landroid/os/Binder;
.source "IFacSvc.java"

# interfaces
.implements Lvendor/cnce/hardware/facsvc2/IFacSvc;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/cnce/hardware/facsvc2/IFacSvc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_cancel_fp_notify:I = 0x1

.field static final TRANSACTION_customer_cmd_handle:I = 0x2

.field static final TRANSACTION_fac_cmd_handle:I = 0x3

.field static final TRANSACTION_fac_cmd_handle_string:I = 0x4

.field static final TRANSACTION_fac_partition_read:I = 0x5

.field static final TRANSACTION_fac_partition_read_string:I = 0x6

.field static final TRANSACTION_fac_partition_write:I = 0x7

.field static final TRANSACTION_fac_partition_write_string:I = 0x8

.field static final TRANSACTION_fp_test:I = 0x9

.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final TRANSACTION_register_callback:I = 0xa

.field static final TRANSACTION_set_fp_nofity:I = 0xb

.field static final TRANSACTION_set_mdm_log_state:I = 0xc


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 98
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 99
    invoke-virtual {p0}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->markVintfStability()V

    .line 100
    sget-object v0, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 101
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lvendor/cnce/hardware/facsvc2/IFacSvc;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 108
    if-nez p0, :cond_4

    .line 109
    const/4 v0, 0x0

    return-object v0

    .line 111
    :cond_4
    sget-object v0, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 112
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/cnce/hardware/facsvc2/IFacSvc;

    if-eqz v1, :cond_14

    .line 113
    move-object v1, v0

    check-cast v1, Lvendor/cnce/hardware/facsvc2/IFacSvc;

    return-object v1

    .line 115
    :cond_14
    new-instance v1, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 119
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 11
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
    sget-object v0, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 124
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 125
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 127
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 128
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 129
    return v2

    .line 131
    :cond_16
    if-ne p1, v1, :cond_23

    .line 132
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 133
    invoke-virtual {p0}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 134
    return v2

    .line 136
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 137
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 138
    invoke-virtual {p0}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 139
    return v2

    .line 141
    :cond_33
    packed-switch p1, :pswitch_data_12a

    .line 273
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 264
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 265
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 266
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->set_mdm_log_state(I)I

    move-result v3

    .line 267
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 268
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 269
    goto/16 :goto_129

    .line 255
    .end local v1    # "_arg0":I
    .end local v3    # "_result":I
    :pswitch_4e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/cnce/hardware/facsvc2/IFacSvcCb;

    move-result-object v1

    .line 256
    .local v1, "_arg0":Lvendor/cnce/hardware/facsvc2/IFacSvcCb;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 257
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->set_fp_nofity(Lvendor/cnce/hardware/facsvc2/IFacSvcCb;)V

    .line 258
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 259
    goto/16 :goto_129

    .line 246
    .end local v1    # "_arg0":Lvendor/cnce/hardware/facsvc2/IFacSvcCb;
    :pswitch_61
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/cnce/hardware/facsvc2/IFacSvcCb$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/cnce/hardware/facsvc2/IFacSvcCb;

    move-result-object v1

    .line 247
    .restart local v1    # "_arg0":Lvendor/cnce/hardware/facsvc2/IFacSvcCb;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 248
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->register_callback(Lvendor/cnce/hardware/facsvc2/IFacSvcCb;)V

    .line 249
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 250
    goto/16 :goto_129

    .line 236
    .end local v1    # "_arg0":Lvendor/cnce/hardware/facsvc2/IFacSvcCb;
    :pswitch_74
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 237
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 238
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->fp_test(I)I

    move-result v3

    .line 239
    .restart local v3    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 240
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 241
    goto/16 :goto_129

    .line 222
    .end local v1    # "_arg0":I
    .end local v3    # "_result":I
    :pswitch_87
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 224
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 226
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 227
    .local v4, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 228
    invoke-virtual {p0, v1, v3, v4}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->fac_partition_write_string(IILjava/lang/String;)I

    move-result v5

    .line 229
    .local v5, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 230
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 231
    goto/16 :goto_129

    .line 208
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Ljava/lang/String;
    .end local v5    # "_result":I
    :pswitch_a2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 210
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 212
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 213
    .local v4, "_arg2":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 214
    invoke-virtual {p0, v1, v3, v4}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->fac_partition_write(II[B)I

    move-result v5

    .line 215
    .restart local v5    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 216
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 217
    goto :goto_129

    .line 196
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":[B
    .end local v5    # "_result":I
    :pswitch_bc
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 198
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 199
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 200
    invoke-virtual {p0, v1, v3}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->fac_partition_read_string(II)Ljava/lang/String;

    move-result-object v4

    .line 201
    .local v4, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 202
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 203
    goto :goto_129

    .line 184
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_result":Ljava/lang/String;
    :pswitch_d2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 186
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 187
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 188
    invoke-virtual {p0, v1, v3}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->fac_partition_read(II)[B

    move-result-object v4

    .line 189
    .local v4, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 190
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 191
    goto :goto_129

    .line 172
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_result":[B
    :pswitch_e8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 174
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 175
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 176
    invoke-virtual {p0, v1, v3}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->fac_cmd_handle_string(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 177
    .local v4, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 178
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 179
    goto :goto_129

    .line 162
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/lang/String;
    .end local v4    # "_result":Ljava/lang/String;
    :pswitch_fe
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 163
    .local v1, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 164
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->fac_cmd_handle([B)[B

    move-result-object v3

    .line 165
    .local v3, "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 166
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 167
    goto :goto_129

    .line 152
    .end local v1    # "_arg0":[B
    .end local v3    # "_result":[B
    :pswitch_110
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 153
    .restart local v1    # "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 154
    invoke-virtual {p0, v1}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->customer_cmd_handle([B)[B

    move-result-object v3

    .line 155
    .restart local v3    # "_result":[B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 156
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 157
    goto :goto_129

    .line 145
    .end local v1    # "_arg0":[B
    .end local v3    # "_result":[B
    :pswitch_122
    invoke-virtual {p0}, Lvendor/cnce/hardware/facsvc2/IFacSvc$Stub;->cancel_fp_notify()V

    .line 146
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 147
    nop

    .line 276
    :goto_129
    return v2

    :pswitch_data_12a
    .packed-switch 0x1
        :pswitch_122
        :pswitch_110
        :pswitch_fe
        :pswitch_e8
        :pswitch_d2
        :pswitch_bc
        :pswitch_a2
        :pswitch_87
        :pswitch_74
        :pswitch_61
        :pswitch_4e
        :pswitch_3b
    .end packed-switch
.end method
