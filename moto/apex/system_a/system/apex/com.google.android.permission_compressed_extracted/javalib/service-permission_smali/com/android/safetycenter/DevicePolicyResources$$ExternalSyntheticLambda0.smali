.class public final synthetic Lcom/android/safetycenter/DevicePolicyResources$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/safetycenter/DevicePolicyResources$$ExternalSyntheticLambda0;->f$0:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    iput p2, p0, Lcom/android/safetycenter/DevicePolicyResources$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/safetycenter/DevicePolicyResources$$ExternalSyntheticLambda0;->f$0:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    iget p0, p0, Lcom/android/safetycenter/DevicePolicyResources$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, p0}, Lcom/android/safetycenter/DevicePolicyResources;->$r8$lambda$ec4V-zwGd0AqJ0DYp7OFh1a-XU8(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
