.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;
.super Ljava/lang/Object;
.source "NetworkStatsEventLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PollEvent"
.end annotation


# instance fields
.field public final reason:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p1, :cond_c

    const/16 v0, 0x9

    if-gt p1, v0, :cond_c

    .line 122
    iput p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;->reason:I

    return-void

    .line 120
    :cond_c
    const-string p0, "Unsupported poll reason: "

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static pollReasonNameOf(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_26

    .line 148
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 147
    :pswitch_8
    const-string p0, "UPSTREAM_CHANGED"

    return-object p0

    .line 145
    :pswitch_b
    const-string p0, "REMOVE_UIDS"

    return-object p0

    .line 146
    :pswitch_e
    const-string p0, "REG_CALLBACK"

    return-object p0

    .line 144
    :pswitch_11
    const-string p0, "RAT_CHANGED"

    return-object p0

    .line 143
    :pswitch_14
    const-string p0, "PERIODIC"

    return-object p0

    .line 142
    :pswitch_17
    const-string p0, "OPEN_SESSION"

    return-object p0

    .line 141
    :pswitch_1a
    const-string p0, "NETWORK_STATUS_CHANGED"

    return-object p0

    .line 140
    :pswitch_1d
    const-string p0, "GLOBAL_ALERT"

    return-object p0

    .line 139
    :pswitch_20
    const-string p0, "FORCE_UPDATE"

    return-object p0

    .line 138
    :pswitch_23
    const-string p0, "DUMPSYS"

    return-object p0

    :pswitch_data_26
    .packed-switch 0x0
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
    .end packed-switch
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PollEvent{reason="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;->reason:I

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;->pollReasonNameOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
