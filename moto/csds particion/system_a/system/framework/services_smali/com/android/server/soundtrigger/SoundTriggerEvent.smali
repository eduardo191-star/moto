.class public abstract Lcom/android/server/soundtrigger/SoundTriggerEvent;
.super Lcom/android/server/utils/EventLogger$Event;
.source "SoundTriggerEvent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/soundtrigger/SoundTriggerEvent$SessionEvent;,
        Lcom/android/server/soundtrigger/SoundTriggerEvent$ServiceEvent;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/android/server/utils/EventLogger$Event;-><init>()V

    return-void
.end method


# virtual methods
.method public printLog(ILjava/lang/String;)Lcom/android/server/utils/EventLogger$Event;
    .registers 4
    .param p1, "type"    # I
    .param p2, "tag"    # Ljava/lang/String;

    .line 29
    packed-switch p1, :pswitch_data_24

    .line 41
    invoke-virtual {p0}, Lcom/android/server/utils/EventLogger$Event;->eventToString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    .line 37
    :pswitch_b
    invoke-virtual {p0}, Lcom/android/server/utils/EventLogger$Event;->eventToString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    goto :goto_23

    .line 34
    :pswitch_13
    invoke-virtual {p0}, Lcom/android/server/utils/EventLogger$Event;->eventToString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    goto :goto_23

    .line 31
    :pswitch_1b
    invoke-virtual {p0}, Lcom/android/server/utils/EventLogger$Event;->eventToString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    nop

    .line 43
    :goto_23
    return-object p0

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_13
        :pswitch_b
    .end packed-switch
.end method
