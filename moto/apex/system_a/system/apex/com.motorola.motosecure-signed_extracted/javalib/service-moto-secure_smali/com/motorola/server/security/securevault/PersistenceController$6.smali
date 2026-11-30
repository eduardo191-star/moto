.class Lcom/motorola/server/security/securevault/PersistenceController$6;
.super Ljava/util/ArrayList;
.source "PersistenceController.java"


# direct methods
.method constructor <init>()V
    .registers 2

    .line 144
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 145
    const-string v0, "sv_time_of_last_app_resumed_in_sf_context"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    const-string v0, "sv_total_usage_time_of_sf_context"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
