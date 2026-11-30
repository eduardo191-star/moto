.class public Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;
.super Landroid/os/Handler;
.source "MtkUiccController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SwitchSlotsHandler"
.end annotation


# static fields
.field protected static final blacklist EVENT_INTERNAL_SWITCH_SLOTS_DONE:I = 0x3e9


# instance fields
.field private blacklist callbackMessage:Landroid/os/Message;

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
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;Ljava/util/List;Landroid/os/Message;)V
    .registers 4
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    .param p3, "response"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/UiccSlotMapping;",
            ">;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 1117
    .local p2, "slotMapping":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/UiccSlotMapping;>;"
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1118
    iput-object p2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->slotMappingList:Ljava/util/List;

    .line 1119
    iput-object p3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->callbackMessage:Landroid/os/Message;

    .line 1120
    return-void
.end method

.method private blacklist getSlotMappingValueFromParas(Ljava/util/List;)I
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/UiccSlotMapping;",
            ">;)I"
        }
    .end annotation

    .line 1146
    .local p1, "slotMappingList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/UiccSlotMapping;>;"
    const/4 v0, 0x0

    .line 1147
    .local v0, "currentMappingValue":I
    const/4 v1, -0x1

    .line 1148
    .local v1, "port":I
    const/4 v2, -0x1

    .line 1149
    .local v2, "physicalSlot":I
    const/4 v3, -0x1

    .line 1150
    .local v3, "logicalSlot":I
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_8
    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/telephony/UiccSlotMapping;

    .line 1151
    .local v5, "slotMapping":Landroid/telephony/UiccSlotMapping;
    invoke-virtual {v5}, Landroid/telephony/UiccSlotMapping;->getPhysicalSlotIndex()I

    move-result v2

    .line 1152
    invoke-virtual {v5}, Landroid/telephony/UiccSlotMapping;->getPortIndex()I

    move-result v1

    .line 1153
    invoke-virtual {v5}, Landroid/telephony/UiccSlotMapping;->getLogicalSlotIndex()I

    move-result v3

    .line 1154
    const/4 v6, -0x1

    if-eq v2, v6, :cond_8

    if-eq v1, v6, :cond_8

    if-ne v3, v6, :cond_28

    .line 1155
    goto :goto_8

    .line 1157
    :cond_28
    add-int/lit8 v2, v2, 0x1

    .line 1158
    add-int/lit8 v1, v1, 0x1

    .line 1159
    if-nez v3, :cond_35

    .line 1160
    shl-int/lit8 v6, v2, 0xc

    shl-int/lit8 v7, v1, 0x8

    or-int/2addr v6, v7

    or-int/2addr v0, v6

    goto :goto_3c

    .line 1161
    :cond_35
    const/4 v6, 0x1

    if-ne v3, v6, :cond_3c

    .line 1162
    shl-int/lit8 v6, v2, 0x4

    or-int/2addr v6, v1

    or-int/2addr v0, v6

    .line 1164
    .end local v5    # "slotMapping":Landroid/telephony/UiccSlotMapping;
    :cond_3c
    :goto_3c
    goto :goto_8

    .line 1165
    :cond_3d
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getSlotMappingValueFromParas value = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1166
    return v0
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 1129
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_3c

    goto :goto_3b

    .line 1131
    :pswitch_6
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    const-string v1, "SwitchSlotsHandler.H.EVENT_INTERNAL_SWITCH_SLOTS_DONE."

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1132
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1133
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->callbackMessage:Landroid/os/Message;

    iget-object v2, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 1134
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->callbackMessage:Landroid/os/Message;

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 1135
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_3b

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->-$$Nest$mneedSaveSlotMappingValue(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 1136
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->slotMappingList:Ljava/util/List;

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->getSlotMappingValueFromParas(Ljava/util/List;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->-$$Nest$msaveSlotMappingValue(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;I)V

    .line 1137
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->-$$Nest$msaveCurrentMepMode(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)V

    .line 1143
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :cond_3b
    :goto_3b
    return-void

    :pswitch_data_3c
    .packed-switch 0x3e9
        :pswitch_6
    .end packed-switch
.end method

.method public blacklist startToSwitchSlots()V
    .registers 4

    .line 1123
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mRadioConfig:Lcom/android/internal/telephony/RadioConfig;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->access$100(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)Lcom/android/internal/telephony/RadioConfig;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->slotMappingList:Ljava/util/List;

    .line 1124
    const/16 v2, 0x3e9

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 1123
    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/RadioConfig;->setSimSlotsMapping(Ljava/util/List;Landroid/os/Message;)V

    .line 1125
    return-void
.end method
