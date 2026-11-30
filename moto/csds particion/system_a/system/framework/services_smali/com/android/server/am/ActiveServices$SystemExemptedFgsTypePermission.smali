.class Lcom/android/server/am/ActiveServices$SystemExemptedFgsTypePermission;
.super Landroid/app/ForegroundServiceTypePolicy$ForegroundServiceTypePermission;
.source "ActiveServices.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/am/ActiveServices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SystemExemptedFgsTypePermission"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/am/ActiveServices;


# direct methods
.method constructor <init>(Lcom/android/server/am/ActiveServices;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 2949
    iput-object p1, p0, Lcom/android/server/am/ActiveServices$SystemExemptedFgsTypePermission;->this$0:Lcom/android/server/am/ActiveServices;

    .line 2950
    const-string p1, "System exempted"

    invoke-direct {p0, p1}, Landroid/app/ForegroundServiceTypePolicy$ForegroundServiceTypePermission;-><init>(Ljava/lang/String;)V

    .line 2951
    return-void
.end method


# virtual methods
.method public checkPermission(Landroid/content/Context;IILjava/lang/String;Z)I
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callerUid"    # I
    .param p3, "callerPid"    # I
    .param p4, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "allowWhileInUse"    # Z

    .line 2956
    iget-object v0, p0, Lcom/android/server/am/ActiveServices$SystemExemptedFgsTypePermission;->this$0:Lcom/android/server/am/ActiveServices;

    iget-object v0, v0, Lcom/android/server/am/ActiveServices;->mAm:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mAppRestrictionController:Lcom/android/server/am/AppRestrictionController;

    .line 2957
    .local v0, "appRestrictionController":Lcom/android/server/am/AppRestrictionController;
    nop

    .line 2958
    invoke-virtual {v0, p2}, Lcom/android/server/am/AppRestrictionController;->getPotentialSystemExemptionReason(I)I

    move-result v1

    .line 2959
    .local v1, "reason":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_1a

    .line 2960
    nop

    .line 2961
    invoke-virtual {v0, p2, p4}, Lcom/android/server/am/AppRestrictionController;->getPotentialSystemExemptionReason(ILjava/lang/String;)I

    move-result v1

    .line 2962
    if-ne v1, v2, :cond_1a

    .line 2963
    nop

    .line 2964
    invoke-virtual {v0, p2, p4}, Lcom/android/server/am/AppRestrictionController;->getPotentialUserAllowedExemptionReason(ILjava/lang/String;)I

    move-result v1

    .line 2967
    :cond_1a
    const/4 v3, 0x0

    if-ne v1, v2, :cond_32

    .line 2968
    iget-object v4, p0, Lcom/android/server/am/ActiveServices$SystemExemptedFgsTypePermission;->this$0:Lcom/android/server/am/ActiveServices;

    iget-object v4, v4, Lcom/android/server/am/ActiveServices;->mAm:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v4}, Lcom/android/server/am/ActivityManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v4, v5, v3}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p4}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    .line 2970
    const/16 v1, 0x146

    .line 2974
    :cond_32
    sparse-switch v1, :sswitch_data_38

    .line 2993
    return v2

    .line 2991
    :sswitch_36
    return v3

    nop

    :sswitch_data_38
    .sparse-switch
        0xa -> :sswitch_36
        0xb -> :sswitch_36
        0x33 -> :sswitch_36
        0x37 -> :sswitch_36
        0x38 -> :sswitch_36
        0x3f -> :sswitch_36
        0x41 -> :sswitch_36
        0x12c -> :sswitch_36
        0x13f -> :sswitch_36
        0x140 -> :sswitch_36
        0x141 -> :sswitch_36
        0x142 -> :sswitch_36
        0x143 -> :sswitch_36
        0x144 -> :sswitch_36
        0x146 -> :sswitch_36
        0x147 -> :sswitch_36
    .end sparse-switch
.end method
