.class public Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;
.super Lvendor/mediatek/hardware/omadm/IOmadmIndication$Stub;
.source "OmadmServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/omadm/OmadmServiceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "OmadmIndication"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/omadm/OmadmServiceImpl;


# direct methods
.method public constructor <init>(Lcom/mediatek/omadm/OmadmServiceImpl;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/omadm/OmadmServiceImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 218
    iput-object p1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-direct {p0}, Lvendor/mediatek/hardware/omadm/IOmadmIndication$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public getApnIntTypeInfo(II)I
    .registers 5
    .param p1, "iidex"    # I
    .param p2, "apncls"    # I

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getApnIntTypeInfo: idex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "class: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "@M_OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    packed-switch p1, :pswitch_data_44

    .line 373
    const-string v0, "OmadmServiceImpl"

    const-string v1, "Fault getApnIntTypeInfo iidex"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    const/4 v0, 0x1

    return v0

    .line 372
    :pswitch_2e
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->is_ApnEnabled(I)I

    move-result v0

    return v0

    .line 371
    :pswitch_35
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ApnId(I)I

    move-result v0

    return v0

    .line 370
    :pswitch_3c
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ApnIpvX(I)I

    move-result v0

    return v0

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_3c
        :pswitch_35
        :pswitch_2e
    .end packed-switch
.end method

.method public getApnStringTypeInfo(II)Ljava/lang/String;
    .registers 5
    .param p1, "iidex"    # I
    .param p2, "apncls"    # I

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getApnStringTypeInfo: idex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "class: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "@M_OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    packed-switch p1, :pswitch_data_36

    .line 341
    const-string v0, "OmadmServiceImpl"

    const-string v1, "Fault getApnStringTypeInfo iidex"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    const-string v0, ""

    return-object v0

    .line 340
    :pswitch_2f
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ApnName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_2f
    .end packed-switch
.end method

.method public getIntTypeInfo(I)I
    .registers 5
    .param p1, "iidex"    # I

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getIntTypeInfo: idex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "@M_OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    const-string v0, "OmadmServiceImpl"

    packed-switch p1, :pswitch_data_52

    .line 311
    goto :goto_43

    .line 310
    :pswitch_1e
    :try_start_1e
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ImsVwfState()I

    move-result v0

    return v0

    .line 309
    :pswitch_25
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ImsLvcState()I

    move-result v0

    return v0

    .line 308
    :pswitch_2c
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ImsVlt()I

    move-result v0

    return v0

    .line 307
    :pswitch_33
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ImsSmsFormat()I

    move-result v0

    return v0

    .line 306
    :pswitch_3a
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1}, Lcom/mediatek/omadm/OmadmServiceImpl;->is_ImsSmsOverIpEnabled()I

    move-result v0

    return v0

    .line 313
    :catch_41
    move-exception v1

    goto :goto_49

    .line 311
    :goto_43
    const-string v1, "Fault getIntTypeInfo iidex"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_48} :catch_41

    .line 315
    goto :goto_4e

    .line 314
    .local v1, "e":Ljava/lang/Exception;
    :goto_49
    const-string v2, "Unexpected Exception "

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 316
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_4e
    const/16 v0, 0xb

    return v0

    nop

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_3a
        :pswitch_33
        :pswitch_2c
        :pswitch_25
        :pswitch_1e
    .end packed-switch
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 226
    const-string v0, "c1c431dc48d56d4b71f427c1ec8ef5aca4bd295a"

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 221
    const/4 v0, 0x1

    return v0
.end method

.method public getStringTypeInfo(I)Ljava/lang/String;
    .registers 5
    .param p1, "iidex"    # I

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getStringTypeInfo: idex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "@M_OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    const-string v0, "Unexpected Exception "

    const-string v1, "OmadmServiceImpl"

    packed-switch p1, :pswitch_data_ec

    .line 297
    :pswitch_1f
    const-string v0, "Fault getStringTypeInfo iidex"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_e8

    .line 295
    :pswitch_26
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_Ext()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 294
    :pswitch_2d
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_Iccid()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 293
    :pswitch_34
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_Language()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 292
    :pswitch_3b
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_Dmversion()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 296
    :pswitch_42
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_Model()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 286
    :pswitch_49
    :try_start_49
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v2}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_Manufacturer()Ljava/lang/String;

    move-result-object v0
    :try_end_4f
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_4f} :catch_50

    return-object v0

    .line 287
    :catch_50
    move-exception v2

    .line 288
    .local v2, "e":Landroid/os/RemoteException;
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 290
    .end local v2    # "e":Landroid/os/RemoteException;
    goto/16 :goto_e8

    .line 278
    :pswitch_56
    :try_start_56
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v2}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_Type()Ljava/lang/String;

    move-result-object v0
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_5c} :catch_5d

    return-object v0

    .line 279
    :catch_5d
    move-exception v2

    .line 280
    .local v2, "e":Ljava/lang/Exception;
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 282
    .end local v2    # "e":Ljava/lang/Exception;
    goto/16 :goto_e8

    .line 270
    :pswitch_63
    :try_start_63
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v2}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_HostID()Ljava/lang/String;

    move-result-object v0
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_69} :catch_6a

    return-object v0

    .line 271
    :catch_6a
    move-exception v2

    .line 272
    .restart local v2    # "e":Ljava/lang/Exception;
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 274
    .end local v2    # "e":Ljava/lang/Exception;
    goto/16 :goto_e8

    .line 267
    :pswitch_70
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_HostDateStamp()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 266
    :pswitch_77
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_HostHWV()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 265
    :pswitch_7e
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_HostFWV()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 264
    :pswitch_85
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_HostSWV()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 258
    :pswitch_8c
    :try_start_8c
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v2}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_HostDeviceModel()Ljava/lang/String;

    move-result-object v0
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_8c .. :try_end_92} :catch_93

    return-object v0

    .line 259
    :catch_93
    move-exception v2

    .line 260
    .restart local v2    # "e":Ljava/lang/Exception;
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 262
    .end local v2    # "e":Ljava/lang/Exception;
    goto :goto_e8

    .line 250
    :pswitch_98
    :try_start_98
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v2}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_HostDeviceManu()Ljava/lang/String;

    move-result-object v0
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_9e} :catch_9f

    return-object v0

    .line 251
    :catch_9f
    move-exception v2

    .line 252
    .restart local v2    # "e":Ljava/lang/Exception;
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 254
    .end local v2    # "e":Ljava/lang/Exception;
    goto :goto_e8

    .line 247
    :pswitch_a4
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_Time()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 246
    :pswitch_ab
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_Date()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 245
    :pswitch_b2
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->support_lrgobj_get()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 244
    :pswitch_b9
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_HWV()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 243
    :pswitch_c0
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_SWV()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 242
    :pswitch_c7
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_FWV()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 236
    :pswitch_ce
    :try_start_ce
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v2}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_DeviceOEM()Ljava/lang/String;

    move-result-object v0
    :try_end_d4
    .catch Ljava/lang/Exception; {:try_start_ce .. :try_end_d4} :catch_d5

    return-object v0

    .line 237
    :catch_d5
    move-exception v2

    .line 238
    .restart local v2    # "e":Ljava/lang/Exception;
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 240
    .end local v2    # "e":Ljava/lang/Exception;
    goto :goto_e8

    .line 233
    :pswitch_da
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_ImsDomain()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 232
    :pswitch_e1
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0}, Lcom/mediatek/omadm/OmadmServiceImpl;->get_DeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 299
    :goto_e8
    const-string v0, ""

    return-object v0

    nop

    :pswitch_data_ec
    .packed-switch 0x0
        :pswitch_e1
        :pswitch_1f
        :pswitch_1f
        :pswitch_1f
        :pswitch_da
        :pswitch_1f
        :pswitch_ce
        :pswitch_c7
        :pswitch_c0
        :pswitch_b9
        :pswitch_b2
        :pswitch_ab
        :pswitch_a4
        :pswitch_98
        :pswitch_8c
        :pswitch_85
        :pswitch_7e
        :pswitch_77
        :pswitch_70
        :pswitch_63
        :pswitch_56
        :pswitch_49
        :pswitch_42
        :pswitch_3b
        :pswitch_34
        :pswitch_2d
        :pswitch_26
    .end packed-switch
.end method

.method public requestAdminNetwork(Z)I
    .registers 6
    .param p1, "enable"    # Z

    .line 395
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestAdminNetwork : enable = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "@M_OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    const/4 v0, 0x0

    .line 398
    .local v0, "ret":I
    :try_start_19
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p1}, Lcom/mediatek/omadm/OmadmServiceImpl;->request_AdminNetwork(Z)I

    move-result v1
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_1f} :catch_21

    move v0, v1

    .line 401
    goto :goto_29

    .line 399
    :catch_21
    move-exception v1

    .line 400
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "OmadmServiceImpl"

    const-string v3, "Unexpected Exception "

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 402
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_29
    return v0
.end method

.method public setApnIntTypeInfo(III)I
    .registers 7
    .param p1, "iidex"    # I
    .param p2, "apncls"    # I
    .param p3, "i_info"    # I

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setApnIntTypeInfo: idex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "class: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "info: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "@M_OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    const-string v0, "OmadmServiceImpl"

    packed-switch p1, :pswitch_data_50

    .line 385
    goto :goto_42

    .line 384
    :pswitch_32
    :try_start_32
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2, p3}, Lcom/mediatek/omadm/OmadmServiceImpl;->enable_Apn(II)I

    move-result v0

    return v0

    .line 383
    :pswitch_39
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2, p3}, Lcom/mediatek/omadm/OmadmServiceImpl;->set_ApnIpvX(II)I

    move-result v0

    return v0

    .line 387
    :catch_40
    move-exception v1

    goto :goto_48

    .line 385
    :goto_42
    const-string v1, "Fault setApnIntTypeInfo iidex"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_47} :catch_40

    .line 389
    goto :goto_4d

    .line 388
    .local v1, "e":Ljava/lang/Exception;
    :goto_48
    const-string v2, "Unexpected Exception "

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 391
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_4d
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_39
        :pswitch_32
    .end packed-switch
.end method

.method public setApnStringTypeInfo(IILjava/lang/String;)I
    .registers 7
    .param p1, "iidex"    # I
    .param p2, "apncls"    # I
    .param p3, "s_info"    # Ljava/lang/String;

    .line 347
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setApnStringTypeInfo: idex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "class: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "info: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "@M_OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    const-string v0, "OmadmServiceImpl"

    packed-switch p1, :pswitch_data_4e

    .line 362
    const-string v1, "Fault setApnStringTypeInfo iidex"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4b

    .line 359
    :pswitch_37
    iget-object v0, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v0, p2, p3}, Lcom/mediatek/omadm/OmadmServiceImpl;->checkApnRestore(ILjava/lang/String;)V

    .line 360
    goto :goto_4b

    .line 352
    :pswitch_3d
    :try_start_3d
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2, p3}, Lcom/mediatek/omadm/OmadmServiceImpl;->set_ApnName(ILjava/lang/String;)I

    move-result v0
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_43} :catch_44

    return v0

    .line 353
    :catch_44
    move-exception v1

    .line 354
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Unexpected Exception "

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 356
    .end local v1    # "e":Ljava/lang/Exception;
    nop

    .line 364
    :goto_4b
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_3d
        :pswitch_37
    .end packed-switch
.end method

.method public setIntTypeInfo(II)I
    .registers 6
    .param p1, "iidex"    # I
    .param p2, "i_info"    # I

    .line 320
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setIntTypeInfo: idex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "info: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "@M_OmadmServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    const-string v0, "OmadmServiceImpl"

    packed-switch p1, :pswitch_data_62

    .line 329
    goto :goto_54

    .line 328
    :pswitch_28
    :try_start_28
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->set_IsFactory(I)I

    move-result v0

    return v0

    .line 327
    :pswitch_2f
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->set_ImsVwfState(I)I

    move-result v0

    return v0

    .line 326
    :pswitch_36
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->set_ImsLvcState(I)I

    move-result v0

    return v0

    .line 325
    :pswitch_3d
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->set_ImsVlt(I)I

    move-result v0

    return v0

    .line 324
    :pswitch_44
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->set_ImsSmsFormat(I)I

    move-result v0

    return v0

    .line 323
    :pswitch_4b
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$OmadmIndication;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->enable_ImsSmsOverIp(I)I

    move-result v0

    return v0

    .line 331
    :catch_52
    move-exception v1

    goto :goto_5a

    .line 329
    :goto_54
    const-string v1, "Fault setIntTypeInfo iidex"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_59} :catch_52

    .line 333
    goto :goto_5f

    .line 332
    .local v1, "e":Ljava/lang/Exception;
    :goto_5a
    const-string v2, "Unexpected Exception "

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 334
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_5f
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_62
    .packed-switch 0x0
        :pswitch_4b
        :pswitch_44
        :pswitch_3d
        :pswitch_36
        :pswitch_2f
        :pswitch_28
    .end packed-switch
.end method
