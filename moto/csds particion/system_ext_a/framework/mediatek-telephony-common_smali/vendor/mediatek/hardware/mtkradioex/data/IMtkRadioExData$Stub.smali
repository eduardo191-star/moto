.class public abstract Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;
.super Landroid/os/Binder;
.source "IMtkRadioExData.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_dataConnectionAttach:I = 0x1

.field static final blacklist TRANSACTION_dataConnectionDetach:I = 0x2

.field static final blacklist TRANSACTION_enableDsdaIndication:I = 0x3

.field static final blacklist TRANSACTION_getDsdaStatus:I = 0x4

.field static final blacklist TRANSACTION_getInterfaceHash:I = 0xfffffe

.field static final blacklist TRANSACTION_getInterfaceVersion:I = 0xffffff

.field static final blacklist TRANSACTION_resetAllConnections:I = 0x5

.field static final blacklist TRANSACTION_resetMdDataRetryCount:I = 0x6

.field static final blacklist TRANSACTION_responseAcknowledgementMtk:I = 0x9

.field static final blacklist TRANSACTION_setFdMode:I = 0x7

.field static final blacklist TRANSACTION_setResponseFunctionsAssist:I = 0xb

.field static final blacklist TRANSACTION_setResponseFunctionsMtk:I = 0xa

.field static final blacklist TRANSACTION_setupDataCallSlice:I = 0xc

.field static final blacklist TRANSACTION_syncDataSettingsToMd:I = 0x8


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 74
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 75
    invoke-virtual {p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->markVintfStability()V

    .line 76
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 77
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 84
    if-nez p0, :cond_4

    .line 85
    const/4 v0, 0x0

    return-object v0

    .line 87
    :cond_4
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 88
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    if-eqz v1, :cond_14

    .line 89
    move-object v1, v0

    check-cast v1, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData;

    return-object v1

    .line 91
    :cond_14
    new-instance v1, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub$Proxy;

    invoke-direct {v1, p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 95
    return-object p0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 37
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 99
    move-object/from16 v15, p0

    move/from16 v14, p1

    move-object/from16 v13, p2

    move-object/from16 v12, p3

    sget-object v11, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->DESCRIPTOR:Ljava/lang/String;

    .line 100
    .local v11, "descriptor":Ljava/lang/String;
    const v0, 0xffffff

    const/4 v10, 0x1

    if-lt v14, v10, :cond_15

    if-gt v14, v0, :cond_15

    .line 101
    invoke-virtual {v13, v11}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 103
    :cond_15
    const v1, 0x5f4e5446

    if-ne v14, v1, :cond_1e

    .line 104
    invoke-virtual {v12, v11}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 105
    return v10

    .line 107
    :cond_1e
    if-ne v14, v0, :cond_2b

    .line 108
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->getInterfaceVersion()I

    move-result v0

    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 110
    return v10

    .line 112
    :cond_2b
    const v0, 0xfffffe

    if-ne v14, v0, :cond_3b

    .line 113
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 114
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->getInterfaceHash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 115
    return v10

    .line 117
    :cond_3b
    packed-switch v14, :pswitch_data_1ba

    .line 274
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 241
    :pswitch_43
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v16

    .line 243
    .local v16, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v17

    .line 245
    .local v17, "_arg1":I
    sget-object v0, Landroid/hardware/radio/data/DataProfileInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Landroid/hardware/radio/data/DataProfileInfo;

    .line 247
    .local v18, "_arg2":Landroid/hardware/radio/data/DataProfileInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v19

    .line 249
    .local v19, "_arg3":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v20

    .line 251
    .local v20, "_arg4":I
    sget-object v0, Landroid/hardware/radio/data/LinkAddress;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v21, v0

    check-cast v21, [Landroid/hardware/radio/data/LinkAddress;

    .line 253
    .local v21, "_arg5":[Landroid/hardware/radio/data/LinkAddress;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v22

    .line 255
    .local v22, "_arg6":[Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v23

    .line 257
    .local v23, "_arg7":I
    sget-object v0, Landroid/hardware/radio/data/SliceInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, Landroid/hardware/radio/data/SliceInfo;

    .line 259
    .local v24, "_arg8":Landroid/hardware/radio/data/SliceInfo;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v25

    .line 261
    .local v25, "_arg9":Z
    sget-object v0, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v13, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v26, v0

    check-cast v26, Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;

    .line 263
    .local v26, "_arg10":Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v27

    .line 265
    .local v27, "_arg11":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v28

    .line 267
    .local v28, "_arg12":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v29

    .line 268
    .local v29, "_arg13":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 269
    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v2, v17

    move-object/from16 v3, v18

    move/from16 v4, v19

    move/from16 v5, v20

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move/from16 v8, v23

    move-object/from16 v9, v24

    move/from16 v30, v10

    move/from16 v10, v25

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .local v31, "descriptor":Ljava/lang/String;
    move-object/from16 v11, v26

    move-object/from16 v12, v27

    move/from16 v13, v28

    move/from16 v14, v29

    invoke-virtual/range {v0 .. v14}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->setupDataCallSlice(IILandroid/hardware/radio/data/DataProfileInfo;ZI[Landroid/hardware/radio/data/LinkAddress;[Ljava/lang/String;ILandroid/hardware/radio/data/SliceInfo;ZLvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;Ljava/lang/String;II)V

    .line 270
    goto/16 :goto_1b8

    .line 233
    .end local v16    # "_arg0":I
    .end local v17    # "_arg1":I
    .end local v18    # "_arg2":Landroid/hardware/radio/data/DataProfileInfo;
    .end local v19    # "_arg3":Z
    .end local v20    # "_arg4":I
    .end local v21    # "_arg5":[Landroid/hardware/radio/data/LinkAddress;
    .end local v22    # "_arg6":[Ljava/lang/String;
    .end local v23    # "_arg7":I
    .end local v24    # "_arg8":Landroid/hardware/radio/data/SliceInfo;
    .end local v25    # "_arg9":Z
    .end local v26    # "_arg10":Lvendor/mediatek/hardware/mtkradioex/data/TrafficDescriptor;
    .end local v27    # "_arg11":Ljava/lang/String;
    .end local v28    # "_arg12":I
    .end local v29    # "_arg13":I
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_bd
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mtkradioex/assist/IAssistRadioResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/assist/IAssistRadioResponse;

    move-result-object v0

    .line 234
    .local v0, "_arg0":Lvendor/mediatek/hardware/mtkradioex/assist/IAssistRadioResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 235
    invoke-virtual {v15, v0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->setResponseFunctionsAssist(Lvendor/mediatek/hardware/mtkradioex/assist/IAssistRadioResponse;)V

    .line 236
    goto/16 :goto_1b8

    .line 223
    .end local v0    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/assist/IAssistRadioResponse;
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_d1
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;

    move-result-object v0

    .line 225
    .local v0, "_arg0":Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;->asInterface(Landroid/os/IBinder;)Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;

    move-result-object v1

    .line 226
    .local v1, "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 227
    invoke-virtual {v15, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->setResponseFunctionsMtk(Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;)V

    .line 228
    goto/16 :goto_1b8

    .line 217
    .end local v0    # "_arg0":Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataResponse;
    .end local v1    # "_arg1":Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication;
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_ed
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->responseAcknowledgementMtk()V

    .line 218
    goto/16 :goto_1b8

    .line 206
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_f6
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 208
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 210
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 211
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 212
    invoke-virtual {v15, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->syncDataSettingsToMd(I[II)V

    .line 213
    goto/16 :goto_1b8

    .line 190
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":I
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_10e
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 192
    .local v6, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 194
    .local v7, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 196
    .local v8, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 198
    .local v9, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v10

    .line 199
    .local v10, "_arg4":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 200
    move-object/from16 v0, p0

    move v1, v6

    move v2, v7

    move v3, v8

    move v4, v9

    move v5, v10

    invoke-virtual/range {v0 .. v5}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->setFdMode(IIIII)V

    .line 201
    goto/16 :goto_1b8

    .line 178
    .end local v6    # "_arg0":I
    .end local v7    # "_arg1":I
    .end local v8    # "_arg2":I
    .end local v9    # "_arg3":I
    .end local v10    # "_arg4":I
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_135
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 180
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 182
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 183
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 184
    invoke-virtual {v15, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->resetMdDataRetryCount(ILjava/lang/String;I)V

    .line 185
    goto/16 :goto_1b8

    .line 168
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_arg2":I
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_14d
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 170
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 171
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 172
    invoke-virtual {v15, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->resetAllConnections(II)V

    .line 173
    goto :goto_1b8

    .line 158
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_160
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 160
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 161
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 162
    invoke-virtual {v15, v0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->getDsdaStatus(II)V

    .line 163
    goto :goto_1b8

    .line 146
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_173
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 148
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 150
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 151
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 152
    invoke-virtual {v15, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->enableDsdaIndication(IZI)V

    .line 153
    goto :goto_1b8

    .line 134
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":I
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_18a
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 136
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 138
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 139
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 140
    invoke-virtual {v15, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->dataConnectionDetach(III)V

    .line 141
    goto :goto_1b8

    .line 122
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v31    # "descriptor":Ljava/lang/String;
    .restart local v11    # "descriptor":Ljava/lang/String;
    :pswitch_1a1
    move/from16 v30, v10

    move-object/from16 v31, v11

    .end local v11    # "descriptor":Ljava/lang/String;
    .restart local v31    # "descriptor":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 124
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 126
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 127
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 128
    invoke-virtual {v15, v0, v1, v2}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExData$Stub;->dataConnectionAttach(III)V

    .line 129
    nop

    .line 277
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :goto_1b8
    return v30

    nop

    :pswitch_data_1ba
    .packed-switch 0x1
        :pswitch_1a1
        :pswitch_18a
        :pswitch_173
        :pswitch_160
        :pswitch_14d
        :pswitch_135
        :pswitch_10e
        :pswitch_f6
        :pswitch_ed
        :pswitch_d1
        :pswitch_bd
        :pswitch_43
    .end packed-switch
.end method
