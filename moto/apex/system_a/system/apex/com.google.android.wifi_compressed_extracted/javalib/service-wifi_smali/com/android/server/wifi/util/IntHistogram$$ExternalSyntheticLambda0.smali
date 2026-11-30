.class public final synthetic Lcom/android/server/wifi/util/IntHistogram$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/util/IntHistogram$ProtobufConverter;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final convert(III)Ljava/lang/Object;
    .registers 4

    .line 0
    invoke-static {p1, p2, p3}, Lcom/android/server/wifi/util/IntHistogram;->$r8$lambda$V3zbi51Zxk7lhlkgGaPvftwP4PQ(III)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object p0

    return-object p0
.end method
