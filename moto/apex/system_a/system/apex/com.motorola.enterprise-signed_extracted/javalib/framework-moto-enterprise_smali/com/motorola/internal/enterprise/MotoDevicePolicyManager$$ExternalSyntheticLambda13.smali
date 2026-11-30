.class public final synthetic Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

.field public final synthetic blacklist f$1:Z


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda13;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iput-boolean p2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda13;->f$1:Z

    return-void
.end method


# virtual methods
.method public final blacklist call()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda13;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iget-boolean p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda13;->f$1:Z

    invoke-static {v0, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->$r8$lambda$SptC4WE2PlStUWiRZJQMghCVITA(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    return-void
.end method
