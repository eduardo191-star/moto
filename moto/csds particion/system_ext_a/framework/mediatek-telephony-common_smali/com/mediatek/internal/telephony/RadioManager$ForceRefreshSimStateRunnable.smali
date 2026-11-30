.class public Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;
.super Ljava/lang/Object;
.source "RadioManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/RadioManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ForceRefreshSimStateRunnable"
.end annotation


# instance fields
.field blacklist mRetryPhoneId:I

.field blacklist mRetryPower:Z

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/RadioManager;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/RadioManager;ZI)V
    .registers 4
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/RadioManager;
    .param p2, "power"    # Z
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1031
    iput-object p1, p0, Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1032
    iput-boolean p2, p0, Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;->mRetryPower:Z

    .line 1033
    iput p3, p0, Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;->mRetryPhoneId:I

    .line 1034
    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 1037
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;->mRetryPower:Z

    iget v2, p0, Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;->mRetryPhoneId:I

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/internal/telephony/RadioManager;->forceRefreshSimState(ZI)V

    .line 1038
    return-void
.end method
