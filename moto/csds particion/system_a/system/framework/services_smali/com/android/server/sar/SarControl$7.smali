.class Lcom/android/server/sar/SarControl$7;
.super Ljava/lang/Object;
.source "SarControl.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioPortUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sar/SarControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sar/SarControl;


# direct methods
.method constructor <init>(Lcom/android/server/sar/SarControl;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/sar/SarControl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1078
    iput-object p1, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioPatchListUpdate([Landroid/media/AudioPatch;)V
    .registers 11
    .param p1, "patchList"    # [Landroid/media/AudioPatch;

    .line 1087
    const/4 v0, 0x0

    .line 1089
    .local v0, "earpiece":Z
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1091
    .local v1, "curTime":J
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "lastReturnTime"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetlastReturnTime(Lcom/android/server/sar/SarControl;)J

    move-result-wide v4

    sub-long v4, v1, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LagosSarControl"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1092
    iget-object v3, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetlastReturnTime(Lcom/android/server/sar/SarControl;)J

    move-result-wide v5

    sub-long v5, v1, v5

    const-wide/16 v7, 0x5dc

    cmp-long v3, v5, v7

    if-lez v3, :cond_39

    .line 1094
    const-string/jumbo v3, "lastReturnTime continue"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3f

    .line 1096
    :cond_39
    const-string/jumbo v3, "lastReturnTime return"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1099
    :goto_3f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onAudioPatchListUpdate"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v6}, Lcom/android/server/sar/SarControl;->-$$Nest$misVoiceCallOnEarpiece(Lcom/android/server/sar/SarControl;)Z

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v5}, Lcom/android/server/sar/SarControl;->-$$Nest$misInCommunicationOrInCall(Lcom/android/server/sar/SarControl;)Z

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1101
    iget-object v3, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3, v1, v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fputlastReturnTime(Lcom/android/server/sar/SarControl;J)V

    .line 1103
    iget-object v3, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$misInCommunicationOrInCall(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eqz v3, :cond_85

    .line 1123
    iget-object v3, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$misVoiceCallOnEarpiece(Lcom/android/server/sar/SarControl;)Z

    move-result v0

    .line 1126
    :cond_85
    iget-object v3, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmEarpiece(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eq v3, v0, :cond_b7

    .line 1127
    iget-object v3, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3, v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmEarpiece(Lcom/android/server/sar/SarControl;Z)V

    .line 1128
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onAudioPortUpdate mEarpiece:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmEarpiece(Lcom/android/server/sar/SarControl;)Z

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1129
    iget-object v3, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1130
    iget-object v3, p0, Lcom/android/server/sar/SarControl$7;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1133
    :cond_b7
    return-void
.end method

.method public onAudioPortListUpdate([Landroid/media/AudioPort;)V
    .registers 4
    .param p1, "portList"    # [Landroid/media/AudioPort;

    .line 1082
    const-string v0, "LagosSarControl"

    const-string/jumbo v1, "onAudioPortListUpdate"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    return-void
.end method

.method public onServiceDied()V
    .registers 3

    .line 1137
    const-string v0, "LagosSarControl"

    const-string/jumbo v1, "onAudioPortUpdate onServiceDied"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1138
    return-void
.end method
