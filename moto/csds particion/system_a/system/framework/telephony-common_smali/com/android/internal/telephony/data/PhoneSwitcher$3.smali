.class Lcom/android/internal/telephony/data/PhoneSwitcher$3;
.super Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
.source "PhoneSwitcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/internal/telephony/data/PhoneSwitcher;-><init>(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/data/PhoneSwitcher;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/data/PhoneSwitcher;Ljava/util/concurrent/Executor;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 528
    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$3;->this$0:Lcom/android/internal/telephony/data/PhoneSwitcher;

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method


# virtual methods
.method public blacklist onDataEnabledChanged(ZILjava/lang/String;)V
    .registers 4
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 533
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$3;->this$0:Lcom/android/internal/telephony/data/PhoneSwitcher;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onDataEnabledChanged()V

    return-void
.end method

.method public blacklist onDataEnabledOverrideChanged(ZI)V
    .registers 3

    const/4 p1, 0x3

    if-ne p2, p1, :cond_8

    .line 544
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$3;->this$0:Lcom/android/internal/telephony/data/PhoneSwitcher;

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onDataEnabledChanged()V

    :cond_8
    return-void
.end method

.method public blacklist onDataRoamingEnabledChanged(Z)V
    .registers 2

    .line 551
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$3;->this$0:Lcom/android/internal/telephony/data/PhoneSwitcher;

    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    return-void
.end method
