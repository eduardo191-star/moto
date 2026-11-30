.class public Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;
.super Landroid/os/Handler;
.source "MtkUiccController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SwitchSimTypeHandler"
.end annotation


# static fields
.field protected static final blacklist EVENT_INTERNAL_SLOT_MAPPING_DONE:I = 0x7d2

.field protected static final blacklist EVENT_INTERNAL_SWITCH_SIM_TYPE_DONE:I = 0x7d1


# instance fields
.field private blacklist callbackMessage:Landroid/os/Message;

.field blacklist mode:I

.field blacklist phoneId:I

.field blacklist slotMappingList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/UiccSlotMapping;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;IILandroid/os/Message;)V
    .registers 6
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    .param p2, "mode"    # I
    .param p3, "phoneId"    # I
    .param p4, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1178
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1179
    iput p2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->mode:I

    .line 1180
    iput p3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->phoneId:I

    .line 1181
    iput-object p4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->callbackMessage:Landroid/os/Message;

    .line 1182
    invoke-direct {p0, p2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->getSlotMappingList(I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->slotMappingList:Ljava/util/List;

    .line 1183
    return-void
.end method

.method private blacklist getSlotMappingList(I)Ljava/util/List;
    .registers 13
    .param p1, "simType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/telephony/UiccSlotMapping;",
            ">;"
        }
    .end annotation

    .line 1241
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->-$$Nest$mgetSavedSlotMappingValue(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)I

    move-result v0

    .line 1242
    .local v0, "mappingValue":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getSlotMappingList value = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1243
    if-nez v0, :cond_22

    .line 1244
    const/4 v1, 0x0

    return-object v1

    .line 1246
    :cond_22
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1247
    .local v1, "uicccSlotMappings":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/UiccSlotMapping;>;"
    const v2, 0xf000

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez p1, :cond_4f

    .line 1248
    and-int/2addr v2, v0

    shr-int/lit8 v2, v2, 0xc

    .line 1249
    .local v2, "physicalSlot0":I
    and-int/lit16 v5, v0, 0xf0

    shr-int/lit8 v5, v5, 0x4

    .line 1250
    .local v5, "physicalSlot1":I
    and-int/lit8 v6, v0, 0xf

    .line 1251
    .local v6, "portId1":I
    const/4 v7, 0x2

    if-lt v2, v7, :cond_ad

    .line 1252
    new-instance v7, Landroid/telephony/UiccSlotMapping;

    invoke-direct {v7, v3, v3, v3}, Landroid/telephony/UiccSlotMapping;-><init>(III)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1253
    new-instance v3, Landroid/telephony/UiccSlotMapping;

    add-int/lit8 v7, v6, -0x1

    add-int/lit8 v8, v5, -0x1

    invoke-direct {v3, v7, v8, v4}, Landroid/telephony/UiccSlotMapping;-><init>(III)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_ad

    .line 1255
    .end local v2    # "physicalSlot0":I
    .end local v5    # "physicalSlot1":I
    .end local v6    # "portId1":I
    :cond_4f
    if-ne p1, v4, :cond_ad

    .line 1256
    and-int/2addr v2, v0

    shr-int/lit8 v2, v2, 0xc

    .line 1257
    .restart local v2    # "physicalSlot0":I
    and-int/lit16 v5, v0, 0xf00

    shr-int/lit8 v5, v5, 0x8

    .line 1258
    .local v5, "portId0":I
    and-int/lit16 v6, v0, 0xf0

    shr-int/lit8 v6, v6, 0x4

    .line 1259
    .local v6, "physicalSlot1":I
    and-int/lit8 v7, v0, 0xf

    .line 1260
    .local v7, "portId1":I
    new-instance v8, Landroid/telephony/UiccSlotMapping;

    add-int/lit8 v9, v5, -0x1

    add-int/lit8 v10, v2, -0x1

    invoke-direct {v8, v9, v10, v3}, Landroid/telephony/UiccSlotMapping;-><init>(III)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1262
    new-instance v3, Landroid/telephony/UiccSlotMapping;

    add-int/lit8 v8, v7, -0x1

    add-int/lit8 v9, v6, -0x1

    invoke-direct {v3, v8, v9, v4}, Landroid/telephony/UiccSlotMapping;-><init>(III)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1264
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getSlotMappingList, physicalSlot0 = "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ", portId0 = "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "; physicalSlot1 = "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ", portId1 = "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    goto :goto_ae

    .line 1255
    .end local v2    # "physicalSlot0":I
    .end local v5    # "portId0":I
    .end local v6    # "physicalSlot1":I
    .end local v7    # "portId1":I
    :cond_ad
    :goto_ad
    nop

    .line 1268
    :goto_ae
    return-object v1
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 1209
    const/4 v0, 0x0

    .line 1210
    .local v0, "ar":Landroid/os/AsyncResult;
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_68

    goto :goto_67

    .line 1230
    :pswitch_7
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    const-string v2, "SwitchSimTypeHandler.H.EVENT_INTERNAL_SLOT_MAPPING_DONE."

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1231
    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->mode:I

    if-nez v1, :cond_67

    .line 1232
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->switchSimTypeAfterSlotChanged()V

    goto :goto_67

    .line 1212
    :pswitch_16
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    const-string v2, "SwitchSimTypeHandler.H.EVENT_INTERNAL_SWITCH_SIM_TYPE_DONE."

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1213
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v0, v1

    check-cast v0, Landroid/os/AsyncResult;

    .line 1214
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->callbackMessage:Landroid/os/Message;

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1215
    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->mode:I

    const/4 v2, 0x1

    if-nez v1, :cond_43

    .line 1216
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->callbackMessage:Landroid/os/Message;

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 1217
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getUiccSlot(I)Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;

    .line 1218
    .local v1, "slot":Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;
    if-eqz v1, :cond_66

    .line 1219
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;->resetPortAndState()V

    goto :goto_66

    .line 1221
    .end local v1    # "slot":Lcom/mediatek/internal/telephony/uicc/MtkUiccSlot;
    :cond_43
    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->mode:I

    if-ne v1, v2, :cond_66

    .line 1222
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->callbackMessage:Landroid/os/Message;

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 1223
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->slotMappingList:Ljava/util/List;

    if-eqz v1, :cond_67

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->slotMappingList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_67

    .line 1224
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    const/16 v2, 0x7d2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->slotMappingList:Ljava/util/List;

    invoke-static {v1, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->-$$Nest$mrunSlotMapping(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;Landroid/os/Message;Ljava/util/List;)V

    goto :goto_67

    .line 1221
    :cond_66
    :goto_66
    nop

    .line 1238
    :cond_67
    :goto_67
    return-void

    :pswitch_data_68
    .packed-switch 0x7d1
        :pswitch_16
        :pswitch_7
    .end packed-switch
.end method

.method public blacklist switchSimType()V
    .registers 4

    .line 1186
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->access$200(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->phoneId:I

    aget-object v0, v0, v1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->mode:I

    .line 1187
    const/16 v2, 0x7d1

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 1186
    invoke-virtual {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->switchSimType(ILandroid/os/Message;)V

    .line 1188
    return-void
.end method

.method public blacklist switchSimTypeAfterSlotChanged()V
    .registers 4

    .line 1191
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->access$300(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->mode:I

    .line 1192
    const/16 v2, 0x7d1

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 1191
    invoke-virtual {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->switchSimType(ILandroid/os/Message;)V

    .line 1193
    return-void
.end method

.method public blacklist switchSlotsOrSimType()V
    .registers 4

    .line 1195
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SwitchSimTypeHandler.switchSlotsOrSimType, mode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->mode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1196
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_23

    .line 1197
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->switchSimType()V

    goto :goto_45

    .line 1198
    :cond_23
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->mode:I

    if-nez v0, :cond_45

    .line 1199
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->slotMappingList:Ljava/util/List;

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->slotMappingList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_34

    goto :goto_42

    .line 1202
    :cond_34
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    const/16 v1, 0x7d2

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->slotMappingList:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->-$$Nest$mrunSlotMapping(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;Landroid/os/Message;Ljava/util/List;)V

    goto :goto_45

    .line 1200
    :cond_42
    :goto_42
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->switchSimType()V

    .line 1206
    :cond_45
    :goto_45
    return-void
.end method
