.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

.field public final synthetic f$1:Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;->$r8$lambda$7wsRS2ekVqONN2rn83hV0flQQj8(Lcom/android/server/wifi/WifiServiceImpl$LohsSoftApTracker;Lcom/android/server/wifi/LocalOnlyHotspotRequestInfo;)V

    return-void
.end method
