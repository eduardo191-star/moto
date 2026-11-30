.class public final synthetic Lcom/android/server/wifi/WifiMetrics$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/android/server/wifi/WifiMetrics;->$r8$lambda$k4hduzOT3Zkmel1ltTvnn6xWNBQ(I)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    move-result-object p0

    return-object p0
.end method
