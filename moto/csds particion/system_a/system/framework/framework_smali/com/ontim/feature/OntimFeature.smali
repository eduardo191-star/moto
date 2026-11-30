.class public Lcom/ontim/feature/OntimFeature;
.super Ljava/lang/Object;
.source "OntimFeature.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getBoolean(Ljava/lang/String;)Z
    .registers 2
    .param p0, "featureKey"    # Ljava/lang/String;

    .line 14
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/journey/system/JourneyCustomFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method
