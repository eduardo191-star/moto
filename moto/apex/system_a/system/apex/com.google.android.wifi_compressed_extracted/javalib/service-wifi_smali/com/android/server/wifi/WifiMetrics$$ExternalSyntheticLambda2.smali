.class public final synthetic Lcom/android/server/wifi/WifiMetrics$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;

    invoke-static {p1}, Lcom/android/server/wifi/WifiMetrics;->$r8$lambda$uIylHvL4U66OttCuTTbzOLzsMUo(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    move-result-object p0

    return-object p0
.end method
