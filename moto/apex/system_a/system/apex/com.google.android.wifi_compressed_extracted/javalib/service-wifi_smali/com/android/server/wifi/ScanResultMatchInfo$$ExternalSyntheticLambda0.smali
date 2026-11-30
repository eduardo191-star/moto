.class public final synthetic Lcom/android/server/wifi/ScanResultMatchInfo$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/StringBuffer;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/StringBuffer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ScanResultMatchInfo$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ScanResultMatchInfo$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuffer;

    check-cast p1, Landroid/net/wifi/SecurityParams;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->$r8$lambda$j-e1DLWblh-_jimY8Jsr8yab4Ok(Ljava/lang/StringBuffer;Landroid/net/wifi/SecurityParams;)V

    return-void
.end method
