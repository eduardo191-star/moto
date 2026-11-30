.class public final synthetic Lcom/android/server/wifi/WifiMetrics$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/util/ObjectCounter$ProtobufConverter;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final convert(Ljava/lang/Object;I)Ljava/lang/Object;
    .registers 3

    .line 0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiMetrics;->$r8$lambda$97mz5MijpwPHhZ_tmNl5ebf8dW8(Ljava/lang/String;I)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    move-result-object p0

    return-object p0
.end method
