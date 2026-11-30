.class public final synthetic Lcom/android/server/wifi/WifiMetrics$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiMetrics;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiMetrics;

    check-cast p1, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiMetrics;->$r8$lambda$CXESeoQkBzSfYGSwqs3dmLx432E(Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)Z

    move-result p0

    return p0
.end method
