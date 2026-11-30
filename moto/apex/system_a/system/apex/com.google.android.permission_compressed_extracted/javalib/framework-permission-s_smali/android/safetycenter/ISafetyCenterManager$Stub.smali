.class public abstract Landroid/safetycenter/ISafetyCenterManager$Stub;
.super Landroid/os/Binder;
.source "ISafetyCenterManager.java"

# interfaces
.implements Landroid/safetycenter/ISafetyCenterManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/safetycenter/ISafetyCenterManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/safetycenter/ISafetyCenterManager$Stub$Proxy;
    }
.end annotation


# static fields
.field static final blacklist TRANSACTION_addOnSafetyCenterDataChangedListener:I = 0x9

.field static final blacklist TRANSACTION_clearAllSafetySourceDataForTests:I = 0xe

.field static final blacklist TRANSACTION_clearSafetyCenterConfigForTests:I = 0x10

.field static final blacklist TRANSACTION_dismissSafetyCenterIssue:I = 0xb

.field static final blacklist TRANSACTION_executeSafetyCenterIssueAction:I = 0xc

.field static final blacklist TRANSACTION_executeSafetyCenterIssueActionWithTaskId:I = 0xd

.field static final blacklist TRANSACTION_getSafetyCenterConfig:I = 0x7

.field static final blacklist TRANSACTION_getSafetyCenterData:I = 0x8

.field static final blacklist TRANSACTION_getSafetySourceData:I = 0x3

.field static final blacklist TRANSACTION_isSafetyCenterEnabled:I = 0x1

.field static final blacklist TRANSACTION_refreshSafetySources:I = 0x5

.field static final blacklist TRANSACTION_refreshSpecificSafetySources:I = 0x6

.field static final blacklist TRANSACTION_removeOnSafetyCenterDataChangedListener:I = 0xa

.field static final blacklist TRANSACTION_reportSafetySourceError:I = 0x4

.field static final blacklist TRANSACTION_setSafetyCenterConfigForTests:I = 0xf

.field static final blacklist TRANSACTION_setSafetySourceData:I = 0x2


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 136
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 137
    const-string v0, "android.safetycenter.ISafetyCenterManager"

    invoke-virtual {p0, p0, v0}, Landroid/safetycenter/ISafetyCenterManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 138
    return-void
.end method

.method public static blacklist asInterface(Landroid/os/IBinder;)Landroid/safetycenter/ISafetyCenterManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 145
    if-nez p0, :cond_4

    .line 146
    const/4 v0, 0x0

    return-object v0

    .line 148
    :cond_4
    const-string v0, "android.safetycenter.ISafetyCenterManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 149
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/safetycenter/ISafetyCenterManager;

    if-eqz v1, :cond_14

    .line 150
    move-object v1, v0

    check-cast v1, Landroid/safetycenter/ISafetyCenterManager;

    return-object v1

    .line 152
    :cond_14
    new-instance v1, Landroid/safetycenter/ISafetyCenterManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/safetycenter/ISafetyCenterManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 161
    packed-switch p0, :pswitch_data_36

    .line 229
    const/4 v0, 0x0

    return-object v0

    .line 225
    :pswitch_5
    const-string v0, "clearSafetyCenterConfigForTests"

    return-object v0

    .line 221
    :pswitch_8
    const-string v0, "setSafetyCenterConfigForTests"

    return-object v0

    .line 217
    :pswitch_b
    const-string v0, "clearAllSafetySourceDataForTests"

    return-object v0

    .line 213
    :pswitch_e
    const-string v0, "executeSafetyCenterIssueActionWithTaskId"

    return-object v0

    .line 209
    :pswitch_11
    const-string v0, "executeSafetyCenterIssueAction"

    return-object v0

    .line 205
    :pswitch_14
    const-string v0, "dismissSafetyCenterIssue"

    return-object v0

    .line 201
    :pswitch_17
    const-string v0, "removeOnSafetyCenterDataChangedListener"

    return-object v0

    .line 197
    :pswitch_1a
    const-string v0, "addOnSafetyCenterDataChangedListener"

    return-object v0

    .line 193
    :pswitch_1d
    const-string v0, "getSafetyCenterData"

    return-object v0

    .line 189
    :pswitch_20
    const-string v0, "getSafetyCenterConfig"

    return-object v0

    .line 185
    :pswitch_23
    const-string v0, "refreshSpecificSafetySources"

    return-object v0

    .line 181
    :pswitch_26
    const-string v0, "refreshSafetySources"

    return-object v0

    .line 177
    :pswitch_29
    const-string v0, "reportSafetySourceError"

    return-object v0

    .line 173
    :pswitch_2c
    const-string v0, "getSafetySourceData"

    return-object v0

    .line 169
    :pswitch_2f
    const-string v0, "setSafetySourceData"

    return-object v0

    .line 165
    :pswitch_32
    const-string v0, "isSafetyCenterEnabled"

    return-object v0

    nop

    :pswitch_data_36
    .packed-switch 0x1
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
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

    .line 156
    return-object p0
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 775
    const/16 v0, 0xf

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 236
    invoke-static {p1}, Landroid/safetycenter/ISafetyCenterManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 13
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 240
    const-string v6, "android.safetycenter.ISafetyCenterManager"

    .line 241
    .local v6, "descriptor":Ljava/lang/String;
    const/4 v7, 0x1

    if-lt p1, v7, :cond_d

    const v1, 0xffffff

    if-gt p1, v1, :cond_d

    .line 242
    invoke-virtual {p2, v6}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 244
    :cond_d
    const v1, 0x5f4e5446

    if-ne p1, v1, :cond_16

    .line 245
    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 246
    return v7

    .line 248
    :cond_16
    packed-switch p1, :pswitch_data_14a

    .line 420
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 414
    :pswitch_1e
    invoke-virtual {p0}, Landroid/safetycenter/ISafetyCenterManager$Stub;->clearSafetyCenterConfigForTests()V

    .line 415
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 416
    goto/16 :goto_149

    .line 407
    :pswitch_26
    sget-object v1, Landroid/safetycenter/config/SafetyCenterConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/safetycenter/config/SafetyCenterConfig;

    .line 408
    .local v1, "_arg0":Landroid/safetycenter/config/SafetyCenterConfig;
    invoke-virtual {p0, v1}, Landroid/safetycenter/ISafetyCenterManager$Stub;->setSafetyCenterConfigForTests(Landroid/safetycenter/config/SafetyCenterConfig;)V

    .line 409
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 410
    goto/16 :goto_149

    .line 400
    .end local v1    # "_arg0":Landroid/safetycenter/config/SafetyCenterConfig;
    :pswitch_36
    invoke-virtual {p0}, Landroid/safetycenter/ISafetyCenterManager$Stub;->clearAllSafetySourceDataForTests()V

    .line 401
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 402
    goto/16 :goto_149

    .line 387
    :pswitch_3e
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 389
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 391
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 393
    .local v3, "_arg2":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 394
    .local v4, "_arg3":I
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/safetycenter/ISafetyCenterManager$Stub;->executeSafetyCenterIssueActionWithTaskId(Ljava/lang/String;Ljava/lang/String;II)V

    .line 395
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 396
    goto/16 :goto_149

    .line 375
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    .end local v4    # "_arg3":I
    :pswitch_56
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 377
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 379
    .restart local v2    # "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 380
    .restart local v3    # "_arg2":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/safetycenter/ISafetyCenterManager$Stub;->executeSafetyCenterIssueAction(Ljava/lang/String;Ljava/lang/String;I)V

    .line 381
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 382
    goto/16 :goto_149

    .line 365
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    :pswitch_6a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 367
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 368
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/safetycenter/ISafetyCenterManager$Stub;->dismissSafetyCenterIssue(Ljava/lang/String;I)V

    .line 369
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 370
    goto/16 :goto_149

    .line 355
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    :pswitch_7a
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/safetycenter/IOnSafetyCenterDataChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/safetycenter/IOnSafetyCenterDataChangedListener;

    move-result-object v1

    .line 357
    .local v1, "_arg0":Landroid/safetycenter/IOnSafetyCenterDataChangedListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 358
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/safetycenter/ISafetyCenterManager$Stub;->removeOnSafetyCenterDataChangedListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;I)V

    .line 359
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 360
    goto/16 :goto_149

    .line 343
    .end local v1    # "_arg0":Landroid/safetycenter/IOnSafetyCenterDataChangedListener;
    .end local v2    # "_arg1":I
    :pswitch_8e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/safetycenter/IOnSafetyCenterDataChangedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/safetycenter/IOnSafetyCenterDataChangedListener;

    move-result-object v1

    .line 345
    .restart local v1    # "_arg0":Landroid/safetycenter/IOnSafetyCenterDataChangedListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 347
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 348
    .restart local v3    # "_arg2":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/safetycenter/ISafetyCenterManager$Stub;->addOnSafetyCenterDataChangedListener(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Ljava/lang/String;I)V

    .line 349
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 350
    goto/16 :goto_149

    .line 332
    .end local v1    # "_arg0":Landroid/safetycenter/IOnSafetyCenterDataChangedListener;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    :pswitch_a6
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 334
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 335
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/safetycenter/ISafetyCenterManager$Stub;->getSafetyCenterData(Ljava/lang/String;I)Landroid/safetycenter/SafetyCenterData;

    move-result-object v3

    .line 336
    .local v3, "_result":Landroid/safetycenter/SafetyCenterData;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 337
    invoke-virtual {p3, v3, v7}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 338
    goto/16 :goto_149

    .line 324
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    .end local v3    # "_result":Landroid/safetycenter/SafetyCenterData;
    :pswitch_ba
    invoke-virtual {p0}, Landroid/safetycenter/ISafetyCenterManager$Stub;->getSafetyCenterConfig()Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object v1

    .line 325
    .local v1, "_result":Landroid/safetycenter/config/SafetyCenterConfig;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 326
    invoke-virtual {p3, v1, v7}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 327
    goto/16 :goto_149

    .line 313
    .end local v1    # "_result":Landroid/safetycenter/config/SafetyCenterConfig;
    :pswitch_c6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 315
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 317
    .restart local v2    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v3

    .line 318
    .local v3, "_arg2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0, v1, v2, v3}, Landroid/safetycenter/ISafetyCenterManager$Stub;->refreshSpecificSafetySources(IILjava/util/List;)V

    .line 319
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 320
    goto :goto_149

    .line 303
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v3    # "_arg2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :pswitch_d9
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 305
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 306
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Landroid/safetycenter/ISafetyCenterManager$Stub;->refreshSafetySources(II)V

    .line 307
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 308
    goto :goto_149

    .line 289
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :pswitch_e8
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 291
    .local v1, "_arg0":Ljava/lang/String;
    sget-object v2, Landroid/safetycenter/SafetySourceErrorDetails;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceErrorDetails;

    .line 293
    .local v2, "_arg1":Landroid/safetycenter/SafetySourceErrorDetails;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 295
    .local v3, "_arg2":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 296
    .restart local v4    # "_arg3":I
    invoke-virtual {p0, v1, v2, v3, v4}, Landroid/safetycenter/ISafetyCenterManager$Stub;->reportSafetySourceError(Ljava/lang/String;Landroid/safetycenter/SafetySourceErrorDetails;Ljava/lang/String;I)V

    .line 297
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 298
    goto :goto_149

    .line 276
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Landroid/safetycenter/SafetySourceErrorDetails;
    .end local v3    # "_arg2":Ljava/lang/String;
    .end local v4    # "_arg3":I
    :pswitch_103
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 278
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 280
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 281
    .local v3, "_arg2":I
    invoke-virtual {p0, v1, v2, v3}, Landroid/safetycenter/ISafetyCenterManager$Stub;->getSafetySourceData(Ljava/lang/String;Ljava/lang/String;I)Landroid/safetycenter/SafetySourceData;

    move-result-object v4

    .line 282
    .local v4, "_result":Landroid/safetycenter/SafetySourceData;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 283
    invoke-virtual {p3, v4, v7}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 284
    goto :goto_149

    .line 260
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":I
    .end local v4    # "_result":Landroid/safetycenter/SafetySourceData;
    :pswitch_11a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 262
    .restart local v1    # "_arg0":Ljava/lang/String;
    sget-object v2, Landroid/safetycenter/SafetySourceData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceData;

    .line 264
    .local v2, "_arg1":Landroid/safetycenter/SafetySourceData;
    sget-object v3, Landroid/safetycenter/SafetyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/safetycenter/SafetyEvent;

    .line 266
    .local v3, "_arg2":Landroid/safetycenter/SafetyEvent;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    .line 268
    .local v4, "_arg3":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 269
    .local v5, "_arg4":I
    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/safetycenter/ISafetyCenterManager$Stub;->setSafetySourceData(Ljava/lang/String;Landroid/safetycenter/SafetySourceData;Landroid/safetycenter/SafetyEvent;Ljava/lang/String;I)V

    .line 270
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 271
    goto :goto_149

    .line 252
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Landroid/safetycenter/SafetySourceData;
    .end local v3    # "_arg2":Landroid/safetycenter/SafetyEvent;
    .end local v4    # "_arg3":Ljava/lang/String;
    .end local v5    # "_arg4":I
    :pswitch_13e
    invoke-virtual {p0}, Landroid/safetycenter/ISafetyCenterManager$Stub;->isSafetyCenterEnabled()Z

    move-result v0

    .line 253
    .local v0, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 254
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 255
    nop

    .line 423
    .end local v0    # "_result":Z
    :goto_149
    return v7

    :pswitch_data_14a
    .packed-switch 0x1
        :pswitch_13e
        :pswitch_11a
        :pswitch_103
        :pswitch_e8
        :pswitch_d9
        :pswitch_c6
        :pswitch_ba
        :pswitch_a6
        :pswitch_8e
        :pswitch_7a
        :pswitch_6a
        :pswitch_56
        :pswitch_3e
        :pswitch_36
        :pswitch_26
        :pswitch_1e
    .end packed-switch
.end method
