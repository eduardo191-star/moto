.class public final synthetic Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntPredicate;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(I)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->$r8$lambda$pO_VVYPbxg4PVnKZ4CAXIEt7ePo(Ljava/util/List;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method
