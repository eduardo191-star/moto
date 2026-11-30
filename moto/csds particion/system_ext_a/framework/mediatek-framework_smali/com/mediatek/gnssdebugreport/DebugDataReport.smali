.class public Lcom/mediatek/gnssdebugreport/DebugDataReport;
.super Ljava/lang/Object;
.source "DebugDataReport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugDataAgpsSessionInfo;,
        Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugDataMPE1;,
        Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData843;,
        Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData842;,
        Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData841;,
        Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData840;,
        Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;
    }
.end annotation


# static fields
.field public static final blacklist DATA_KEY:Ljava/lang/String; = "DebugDataReport"

.field public static final blacklist DATA_KEY_TYPE1:Ljava/lang/String; = "data_type1"

.field public static final blacklist JSON_TYPE:Ljava/lang/String; = "type"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
