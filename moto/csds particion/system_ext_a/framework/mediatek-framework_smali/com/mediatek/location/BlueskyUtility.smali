.class public Lcom/mediatek/location/BlueskyUtility;
.super Ljava/lang/Object;
.source "BlueskyUtility.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist sendBlueskyBroadcast(Landroid/content/Context;)V
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 46
    const-string v0, "com.google.android.gms.phenotype.FLAG_OVERRIDE"

    .line 47
    .local v0, "ACTION_GMS_FLAG_OVERRIDE":Ljava/lang/String;
    return-void
.end method
