.class public Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;
.super Ljava/lang/Object;
.source "MultiSimSettingController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/MultiSimSettingController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SimCombinationWarningParams"
.end annotation


# instance fields
.field blacklist mSimNames:Ljava/lang/String;

.field blacklist mWarningType:I

.field final synthetic blacklist this$0:Lcom/android/internal/telephony/MultiSimSettingController;


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/MultiSimSettingController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 999
    iput-object p1, p0, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->this$0:Lcom/android/internal/telephony/MultiSimSettingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1000
    iput p1, p0, Lcom/android/internal/telephony/MultiSimSettingController$SimCombinationWarningParams;->mWarningType:I

    return-void
.end method
