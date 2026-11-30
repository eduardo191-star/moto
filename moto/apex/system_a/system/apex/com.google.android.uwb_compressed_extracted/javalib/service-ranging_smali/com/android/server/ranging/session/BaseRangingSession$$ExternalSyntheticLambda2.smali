.class public final synthetic Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/BaseRangingSession;

.field public final synthetic f$1:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/BaseRangingSession;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/ranging/session/BaseRangingSession;

    iput-object p2, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/ranging/session/BaseRangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    check-cast p1, Landroid/ranging/RangingDevice;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->$r8$lambda$4O4Cvlu1PiYwVcOlCl4LXQlAfcc(Lcom/android/server/ranging/session/BaseRangingSession;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/ranging/RangingDevice;)V

    return-void
.end method
