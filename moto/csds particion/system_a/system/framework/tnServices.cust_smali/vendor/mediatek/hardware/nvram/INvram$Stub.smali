.class public abstract Lvendor/mediatek/hardware/nvram/INvram$Stub;
.super Landroid/os/Binder;
.source "INvram.java"

# interfaces
.implements Lvendor/mediatek/hardware/nvram/INvram;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/nvram/INvram;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/nvram/INvram$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_AddBackupFileNum:I = 0x1

.field static final TRANSACTION_BackupAll_NvRam:I = 0x2

.field static final TRANSACTION_BackupData_Special:I = 0x3

.field static final TRANSACTION_BackupToBinRegion_All:I = 0x4

.field static final TRANSACTION_BackupToBinRegion_All_Ex:I = 0x5

.field static final TRANSACTION_BackupToBinRegion_All_Exx:I = 0x6

.field static final TRANSACTION_ReadFileVerInfo:I = 0x7

.field static final TRANSACTION_ResetFileToDefault:I = 0x8

.field static final TRANSACTION_RestoreAll_NvRam:I = 0x9

.field static final TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final TRANSACTION_readFileByName:I = 0xa

.field static final TRANSACTION_readFileBylid:I = 0xb

.field static final TRANSACTION_writeFileByNamevec:I = 0xc

.field static final TRANSACTION_writeFileBylid:I = 0xd


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 90
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 91
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->markVintfStability()V

    .line 92
    sget-object v0, Lvendor/mediatek/hardware/nvram/INvram$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 93
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/nvram/INvram;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 100
    if-nez p0, :cond_4

    .line 101
    const/4 v0, 0x0

    return-object v0

    .line 103
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/nvram/INvram$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 104
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/nvram/INvram;

    if-eqz v1, :cond_14

    .line 105
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/nvram/INvram;

    return-object v1

    .line 107
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/nvram/INvram$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/nvram/INvram$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 111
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

    .line 115
    sget-object v0, Lvendor/mediatek/hardware/nvram/INvram$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 116
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 117
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 119
    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 120
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 121
    return v2

    .line 123
    :cond_16
    if-ne p1, v1, :cond_23

    .line 124
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 125
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 126
    return v2

    .line 128
    :cond_23
    const v1, 0xfffffe

    if-ne p1, v1, :cond_33

    .line 129
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 130
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 131
    return v2

    .line 133
    :cond_33
    packed-switch p1, :pswitch_data_13a

    .line 274
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 261
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 263
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v3, v3

    .line 265
    .local v3, "_arg1":C
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 266
    .local v4, "_arg2":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 267
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->writeFileBylid(IC[B)Lvendor/mediatek/hardware/nvram/ParcelableWriteFileBylidRet;

    move-result-object v5

    .line 268
    .local v5, "_result":Lvendor/mediatek/hardware/nvram/ParcelableWriteFileBylidRet;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 269
    invoke-virtual {p3, v5, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 270
    goto/16 :goto_138

    .line 247
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":C
    .end local v4    # "_arg2":[B
    .end local v5    # "_result":Lvendor/mediatek/hardware/nvram/ParcelableWriteFileBylidRet;
    :pswitch_57
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 249
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 251
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 252
    .restart local v4    # "_arg2":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 253
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->writeFileByNamevec(Ljava/lang/String;I[B)B

    move-result v5

    .line 254
    .local v5, "_result":B
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 255
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeByte(B)V

    .line 256
    goto/16 :goto_138

    .line 235
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":[B
    .end local v5    # "_result":B
    :pswitch_72
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 237
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    int-to-char v3, v3

    .line 238
    .local v3, "_arg1":C
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 239
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->readFileBylid(IC)Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;

    move-result-object v4

    .line 240
    .local v4, "_result":Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 241
    invoke-virtual {p3, v4, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 242
    goto/16 :goto_138

    .line 223
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":C
    .end local v4    # "_result":Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;
    :pswitch_8a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 225
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 226
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 227
    invoke-virtual {p0, v1, v3}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->readFileByName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 228
    .local v4, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 229
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 230
    goto/16 :goto_138

    .line 215
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v3    # "_arg1":I
    .end local v4    # "_result":Ljava/lang/String;
    :pswitch_a1
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->RestoreAll_NvRam()Z

    move-result v1

    .line 216
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 217
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 218
    goto/16 :goto_138

    .line 206
    .end local v1    # "_result":Z
    :pswitch_ad
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 207
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 208
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->ResetFileToDefault(I)Z

    move-result v3

    .line 209
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 210
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 211
    goto/16 :goto_138

    .line 196
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_c0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 197
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 198
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->ReadFileVerInfo(I)Lvendor/mediatek/hardware/nvram/ParcelableReadFileVerInfoRet;

    move-result-object v3

    .line 199
    .local v3, "_result":Lvendor/mediatek/hardware/nvram/ParcelableReadFileVerInfoRet;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 200
    invoke-virtual {p3, v3, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 201
    goto :goto_138

    .line 186
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Lvendor/mediatek/hardware/nvram/ParcelableReadFileVerInfoRet;
    :pswitch_d2
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 187
    .local v1, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 188
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->BackupToBinRegion_All_Exx([B)Z

    move-result v3

    .line 189
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 190
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 191
    goto :goto_138

    .line 176
    .end local v1    # "_arg0":[B
    .end local v3    # "_result":Z
    :pswitch_e4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 177
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 178
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->BackupToBinRegion_All_Ex(I)Z

    move-result v3

    .line 179
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 180
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 181
    goto :goto_138

    .line 168
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_f6
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->BackupToBinRegion_All()Z

    move-result v1

    .line 169
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 170
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 171
    goto :goto_138

    .line 155
    .end local v1    # "_result":Z
    :pswitch_101
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 157
    .local v1, "_arg0":[B
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 159
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 160
    .local v4, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 161
    invoke-virtual {p0, v1, v3, v4}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->BackupData_Special([BII)Z

    move-result v5

    .line 162
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 163
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 164
    goto :goto_138

    .line 147
    .end local v1    # "_arg0":[B
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    .end local v5    # "_result":Z
    :pswitch_11b
    invoke-virtual {p0}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->BackupAll_NvRam()Z

    move-result v1

    .line 148
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 149
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 150
    goto :goto_138

    .line 138
    .end local v1    # "_result":Z
    :pswitch_126
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 139
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 140
    invoke-virtual {p0, v1}, Lvendor/mediatek/hardware/nvram/INvram$Stub;->AddBackupFileNum(I)Z

    move-result v3

    .line 141
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 142
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 143
    nop

    .line 277
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Z
    :goto_138
    return v2

    nop

    :pswitch_data_13a
    .packed-switch 0x1
        :pswitch_126
        :pswitch_11b
        :pswitch_101
        :pswitch_f6
        :pswitch_e4
        :pswitch_d2
        :pswitch_c0
        :pswitch_ad
        :pswitch_a1
        :pswitch_8a
        :pswitch_72
        :pswitch_57
        :pswitch_3b
    .end packed-switch
.end method
