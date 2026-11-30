.class public Lmediatek/telecom/MtkTelecomHelper$MtkInCallAdapterHelper;
.super Ljava/lang/Object;
.source "MtkTelecomHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmediatek/telecom/MtkTelecomHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MtkInCallAdapterHelper"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmediatek/telecom/MtkTelecomHelper$MtkInCallAdapterHelper$ICommandProcessor;
    }
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist handleExtCommand(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Lmediatek/telecom/MtkTelecomHelper$MtkInCallAdapterHelper$ICommandProcessor;)Z
    .registers 7
    .param p0, "callId"    # Ljava/lang/String;
    .param p1, "event"    # Ljava/lang/String;
    .param p2, "params"    # Landroid/os/Bundle;
    .param p3, "processor"    # Lmediatek/telecom/MtkTelecomHelper$MtkInCallAdapterHelper$ICommandProcessor;

    .line 94
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 95
    return v0

    .line 98
    :cond_4
    const/4 v1, 0x0

    .line 99
    .local v1, "hasHandled":Z
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_60

    :cond_c
    goto :goto_3e

    :sswitch_d
    const-string v2, "mediatek.telecom.event.REQUEST_HANGUPALL"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_3f

    :sswitch_16
    const-string v0, "mediatek.telecom.event.REQUEST_HANGUP_HOLD"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_3f

    :sswitch_20
    const-string v0, "mediatek.telecom.event.REQUEST_SET_SORTED_INCOMING_CALL_LIST"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x2

    goto :goto_3f

    :sswitch_2a
    const-string v0, "mediatek.telecom.event.REQUEST_START_VOICE_RECORDING"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x3

    goto :goto_3f

    :sswitch_34
    const-string v0, "mediatek.telecom.event.REQUEST_STOP_VOICE_RECORDING"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x4

    goto :goto_3f

    :goto_3e
    const/4 v0, -0x1

    :goto_3f
    packed-switch v0, :pswitch_data_76

    .line 121
    const/4 v1, 0x0

    goto :goto_5f

    .line 117
    :pswitch_44
    invoke-interface {p3}, Lmediatek/telecom/MtkTelecomHelper$MtkInCallAdapterHelper$ICommandProcessor;->stopVoiceRecording()V

    .line 118
    const/4 v1, 0x1

    .line 119
    goto :goto_5f

    .line 113
    :pswitch_49
    invoke-interface {p3}, Lmediatek/telecom/MtkTelecomHelper$MtkInCallAdapterHelper$ICommandProcessor;->startVoiceRecording()V

    .line 114
    const/4 v1, 0x1

    .line 115
    goto :goto_5f

    .line 107
    :pswitch_4e
    const-string v0, "param_string_array_call_ids"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 109
    .local v0, "callIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-interface {p3, v0}, Lmediatek/telecom/MtkTelecomHelper$MtkInCallAdapterHelper$ICommandProcessor;->setSortedIncomingCallList(Ljava/util/ArrayList;)V

    .line 110
    const/4 v1, 0x1

    .line 111
    goto :goto_5f

    .line 103
    .end local v0    # "callIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :pswitch_59
    invoke-interface {p3}, Lmediatek/telecom/MtkTelecomHelper$MtkInCallAdapterHelper$ICommandProcessor;->hangupHold()V

    .line 104
    const/4 v1, 0x1

    .line 105
    goto :goto_5f

    .line 101
    :pswitch_5e
    nop

    .line 123
    :goto_5f
    return v1

    :sswitch_data_60
    .sparse-switch
        0x753423a -> :sswitch_34
        0xc3365b4 -> :sswitch_2a
        0x3e2b7bd8 -> :sswitch_20
        0x4101b83e -> :sswitch_16
        0x590a3821 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_76
    .packed-switch 0x0
        :pswitch_5e
        :pswitch_59
        :pswitch_4e
        :pswitch_49
        :pswitch_44
    .end packed-switch
.end method
