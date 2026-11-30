.class public final synthetic Lcom/android/server/wifi/WifiMetrics$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/util/IntCounter$ProtobufConverter;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final convert(II)Ljava/lang/Object;
    .registers 3

    .line 0
    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiMetrics;->$r8$lambda$yzw1AMyk22D7zNMwk04Xfohqjwc(II)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats$ProvisionFailureCount;

    move-result-object p0

    return-object p0
.end method
