.class Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;
.super Landroid/telephony/TelephonyCallback;
.source "CoexManager.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$PhysicalChannelConfigListener;
.implements Landroid/telephony/TelephonyCallback$RadioPowerStateListener;


# instance fields
.field private final mClearCellChannelsRunnable:Ljava/lang/Runnable;

.field private mIsEmpty:Z

.field private mIsPendingEmpty:Z

.field private mIsRadioOn:Z

.field private final mSubId:I

.field final synthetic this$0:Lcom/android/server/wifi/coex/CoexManager;


# direct methods
.method public static synthetic $r8$lambda$RmEyh_dIFCFkbbtX4R_8PGa0vTA(Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->lambda$new$0()V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/coex/CoexManager;I)V
    .registers 3

    .line 195
    iput-object p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    .line 196
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    const/4 p1, 0x1

    .line 187
    iput-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsRadioOn:Z

    .line 188
    iput-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsEmpty:Z

    const/4 p1, 0x0

    .line 189
    iput-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsPendingEmpty:Z

    .line 190
    new-instance p1, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;)V

    iput-object p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mClearCellChannelsRunnable:Ljava/lang/Runnable;

    .line 197
    iput p2, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mSubId:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/coex/CoexManager;ILcom/android/server/wifi/coex/CoexManager-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;-><init>(Lcom/android/server/wifi/coex/CoexManager;I)V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 2

    const/4 v0, 0x0

    .line 191
    iput-boolean v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsPendingEmpty:Z

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->updateCellChannels(Ljava/util/List;)V

    return-void
.end method

.method private updateCellChannels(Ljava/util/List;)V
    .registers 4

    .line 234
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsEmpty:Z

    .line 235
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmCellChannelsPerSubId(Lcom/android/server/wifi/coex/CoexManager;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mSubId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_2c

    .line 239
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmCellChannelsPerSubId(Lcom/android/server/wifi/coex/CoexManager;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mSubId:I

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 240
    iget-object p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {p1}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmIsUsingMockCellChannels(Lcom/android/server/wifi/coex/CoexManager;)Z

    move-result p1

    if-eqz p1, :cond_2d

    :goto_2c
    return-void

    .line 243
    :cond_2d
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {p0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$mgetCellChannelsForAllSubIds(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$mupdateCoexUnsafeChannels(Lcom/android/server/wifi/coex/CoexManager;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public onPhysicalChannelConfigChanged(Ljava/util/List;)V
    .registers 7

    .line 203
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/coex/CoexManager;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onPhysicalChannelConfigChanged: subId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mSubId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isRadioOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsRadioOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", configs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCoexManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    :cond_2f
    iget-boolean v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsRadioOn:Z

    if-nez v0, :cond_34

    goto :goto_72

    .line 212
    :cond_34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 213
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/PhysicalChannelConfig;

    .line 214
    new-instance v3, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;

    iget v4, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mSubId:I

    invoke-direct {v3, v2, v4}, Lcom/android/server/wifi/coex/CoexUtils$CoexCellChannel;-><init>(Landroid/telephony/PhysicalChannelConfig;I)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 218
    :cond_54
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_73

    .line 219
    iget-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsEmpty:Z

    if-nez p1, :cond_72

    iget-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsPendingEmpty:Z

    if-nez p1, :cond_72

    const/4 p1, 0x1

    .line 220
    iput-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsPendingEmpty:Z

    .line 221
    iget-object p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {p1}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmCallbackHandler(Lcom/android/server/wifi/coex/CoexManager;)Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mClearCellChannelsRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_72
    :goto_72
    return-void

    .line 226
    :cond_73
    iget-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsPendingEmpty:Z

    if-eqz p1, :cond_85

    const/4 p1, 0x0

    .line 227
    iput-boolean p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsPendingEmpty:Z

    .line 228
    iget-object p1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {p1}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmCallbackHandler(Lcom/android/server/wifi/coex/CoexManager;)Landroid/os/Handler;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mClearCellChannelsRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 230
    :cond_85
    invoke-direct {p0, v0}, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->updateCellChannels(Ljava/util/List;)V

    return-void
.end method

.method public onRadioPowerStateChanged(I)V
    .registers 4

    .line 248
    iget-object v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {v0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/coex/CoexManager;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRadioPowerStateChanged["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mSubId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCoexManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    const/4 v0, 0x1

    if-ne p1, v0, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    .line 251
    :goto_2a
    iput-boolean v0, p0, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->mIsRadioOn:Z

    if-nez v0, :cond_33

    .line 254
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/coex/CoexManager$CoexTelephonyCallback;->updateCellChannels(Ljava/util/List;)V

    :cond_33
    return-void
.end method
