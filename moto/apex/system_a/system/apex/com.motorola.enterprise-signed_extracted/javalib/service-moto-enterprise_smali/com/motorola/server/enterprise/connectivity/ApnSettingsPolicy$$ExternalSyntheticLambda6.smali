.class public final synthetic Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/util/SparseArray;


# direct methods
.method public synthetic constructor <init>(Landroid/util/SparseArray;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda6;->f$0:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda6;->f$0:Landroid/util/SparseArray;

    check-cast p1, [Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->$r8$lambda$iYoAJ4G4WObNaWSEVYtbcXE_mEg(Landroid/util/SparseArray;[Ljava/lang/String;)V

    return-void
.end method
