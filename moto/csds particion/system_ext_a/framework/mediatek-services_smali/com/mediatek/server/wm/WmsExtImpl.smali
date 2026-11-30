.class public Lcom/mediatek/server/wm/WmsExtImpl;
.super Lcom/mediatek/server/wm/WmsExt;
.source "WmsExtImpl.java"


# static fields
.field private static final APP_RESOLUTION_TUNING_AI_ENABLE:Z

.field private static final DOWNSCALE_CHANGE_IDS:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "WmsExtImpl"

.field private static final TAG_ART:Ljava/lang/String; = "AppResolutionTuner"


# direct methods
.method static constructor <clinit>()V
    .registers 17

    .line 86
    nop

    .line 87
    const-string v0, "ro.vendor.game_aisr_enable"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 86
    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/server/wm/WmsExtImpl;->APP_RESOLUTION_TUNING_AI_ENABLE:Z

    .line 159
    new-instance v0, Landroid/util/ArraySet;

    .line 160
    const-wide/32 v1, 0xa09e1d7

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 161
    const-wide/32 v1, 0xae57a6b

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 162
    const-wide/32 v1, 0xb52b546

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 163
    const-wide/32 v1, 0xa8bb021

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 164
    const-wide/32 v1, 0xb52b573

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 165
    const-wide/32 v1, 0xa8bb06d

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 166
    const-wide/32 v1, 0xb52b550

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 167
    const-wide/32 v1, 0xa8bb033

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 168
    const-wide/32 v1, 0xb52b674

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 169
    const-wide/32 v1, 0xa8bb015

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    .line 170
    const-wide/32 v1, 0xb52b576

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    .line 171
    const-wide/32 v1, 0xb52b676

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    .line 172
    const-wide/32 v1, 0xb52b555

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    .line 173
    const-wide/32 v1, 0xb52b678

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    filled-new-array/range {v3 .. v16}, [Ljava/lang/Long;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    sput-object v0, Lcom/mediatek/server/wm/WmsExtImpl;->DOWNSCALE_CHANGE_IDS:Landroid/util/ArraySet;

    .line 159
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 83
    invoke-direct {p0}, Lcom/mediatek/server/wm/WmsExt;-><init>()V

    return-void
.end method

.method private getTunerList()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;
    .registers 2

    .line 219
    invoke-static {}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getInstance()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$loadResolutionTunerAppList$0(Ljava/lang/Long;)Z
    .registers 5
    .param p0, "it"    # Ljava/lang/Long;

    .line 145
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/32 v2, 0xa09e1d7

    cmp-long v0, v0, v2

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/32 v2, 0xa8bb015

    cmp-long v0, v0, v2

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    return v0
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 107
    const-string v0, "WMSExt dump:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 109
    invoke-static {}, Lcom/mediatek/server/wm/mwc/MwcAppList;->getInstance()Lcom/mediatek/server/wm/mwc/MwcAppList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/server/wm/mwc/MwcAppList;->dump(Ljava/io/PrintWriter;)V

    .line 111
    return-void
.end method

.method public getWindowScaleForAI(Ljava/lang/String;)F
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;

    .line 209
    invoke-direct {p0}, Lcom/mediatek/server/wm/WmsExtImpl;->getTunerList()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getScaleValue(Ljava/lang/String;)F

    move-result v0

    .line 210
    .local v0, "scale":F
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-nez v1, :cond_21

    .line 211
    invoke-direct {p0}, Lcom/mediatek/server/wm/WmsExtImpl;->getTunerList()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getScaleHeight(Ljava/lang/String;)F

    move-result v1

    .line 212
    .local v1, "scaleHeight":F
    invoke-direct {p0}, Lcom/mediatek/server/wm/WmsExtImpl;->getTunerList()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getScaleWidth(Ljava/lang/String;)F

    move-result v2

    .line 213
    .local v2, "scaleWidth":F
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 215
    .end local v1    # "scaleHeight":F
    .end local v2    # "scaleWidth":F
    :cond_21
    return v0
.end method

.method public isAppResolutionTunerAISupport()Z
    .registers 2

    .line 122
    sget-boolean v0, Lcom/mediatek/server/wm/WmsExtImpl;->APP_RESOLUTION_TUNING_AI_ENABLE:Z

    return v0
.end method

.method public isAppResolutionTunerSupport()Z
    .registers 3

    .line 116
    const-string v0, "ro.vendor.app_resolution_tuner"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 117
    const-string v0, "persist.vendor.dbg.disable.art"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_19

    const/4 v1, 0x1

    goto :goto_1a

    :cond_19
    nop

    .line 116
    :goto_1a
    return v1
.end method

.method public loadResolutionTunerAppList()V
    .registers 12

    .line 127
    nop

    .line 128
    invoke-direct {p0}, Lcom/mediatek/server/wm/WmsExtImpl;->getTunerList()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->loadTunerAppList()Ljava/util/ArrayList;

    move-result-object v0

    .line 129
    .local v0, "loadTunerAppList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList$Applic;>;"
    if-eqz v0, :cond_ce

    sget-boolean v1, Lcom/mediatek/server/wm/WmsExtImpl;->APP_RESOLUTION_TUNING_AI_ENABLE:Z

    if-nez v1, :cond_11

    goto/16 :goto_ce

    .line 132
    :cond_11
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_cd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList$Applic;

    .line 133
    .local v2, "applic":Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList$Applic;
    invoke-virtual {v2}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList$Applic;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 134
    .local v3, "packageName":Ljava/lang/String;
    const-wide/32 v4, 0xa8bb015

    .line 135
    .local v4, "changeId":J
    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 137
    .local v6, "enabled":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    invoke-virtual {v2}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList$Applic;->isGameFlow()Z

    move-result v7

    const-string v8, "WmsExtImpl"

    if-eqz v7, :cond_7d

    invoke-virtual {v2}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList$Applic;->getScale()F

    move-result v7

    const/4 v9, 0x0

    cmpl-float v7, v7, v9

    if-nez v7, :cond_4f

    invoke-virtual {v2}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList$Applic;->getScaleHeight()F

    move-result v7

    cmpl-float v7, v7, v9

    if-nez v7, :cond_4f

    .line 138
    invoke-virtual {v2}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList$Applic;->getScaleWidth()F

    move-result v7

    cmpl-float v7, v7, v9

    if-nez v7, :cond_4f

    goto :goto_7d

    .line 142
    :cond_4f
    const-wide/32 v9, 0xa09e1d7

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 143
    const-wide/32 v9, 0xa8bb015

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 144
    sget-object v7, Lcom/mediatek/server/wm/WmsExtImpl;->DOWNSCALE_CHANGE_IDS:Landroid/util/ArraySet;

    invoke-virtual {v7}, Landroid/util/ArraySet;->stream()Ljava/util/stream/Stream;

    move-result-object v7

    new-instance v9, Lcom/mediatek/server/wm/WmsExtImpl$$ExternalSyntheticLambda0;

    invoke-direct {v9}, Lcom/mediatek/server/wm/WmsExtImpl$$ExternalSyntheticLambda0;-><init>()V

    .line 145
    invoke-interface {v7, v9}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v7

    .line 146
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Set;

    .local v7, "disabled":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    goto :goto_95

    .line 139
    .end local v7    # "disabled":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    :cond_7d
    :goto_7d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "loadResolutionTunerAppList disable scale for "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    sget-object v7, Lcom/mediatek/server/wm/WmsExtImpl;->DOWNSCALE_CHANGE_IDS:Landroid/util/ArraySet;

    .line 148
    .restart local v7    # "disabled":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    :goto_95
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "loadResolutionTunerAppList packageName="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", applic="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    nop

    .line 151
    const-string v8, "platform_compat"

    invoke-static {v8}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v8

    check-cast v8, Lcom/android/server/compat/PlatformCompat;

    .line 152
    .local v8, "platformCompat":Lcom/android/server/compat/PlatformCompat;
    new-instance v9, Lcom/android/internal/compat/CompatibilityChangeConfig;

    new-instance v10, Landroid/compat/Compatibility$ChangeConfig;

    invoke-direct {v10, v6, v7}, Landroid/compat/Compatibility$ChangeConfig;-><init>(Ljava/util/Set;Ljava/util/Set;)V

    invoke-direct {v9, v10}, Lcom/android/internal/compat/CompatibilityChangeConfig;-><init>(Landroid/compat/Compatibility$ChangeConfig;)V

    .line 155
    .local v9, "overrides":Lcom/android/internal/compat/CompatibilityChangeConfig;
    invoke-virtual {v8, v9, v3}, Lcom/android/server/compat/PlatformCompat;->setOverrides(Lcom/android/internal/compat/CompatibilityChangeConfig;Ljava/lang/String;)V

    .line 156
    .end local v2    # "applic":Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList$Applic;
    .end local v3    # "packageName":Ljava/lang/String;
    .end local v4    # "changeId":J
    .end local v6    # "enabled":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v7    # "disabled":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v8    # "platformCompat":Lcom/android/server/compat/PlatformCompat;
    .end local v9    # "overrides":Lcom/android/internal/compat/CompatibilityChangeConfig;
    goto/16 :goto_15

    .line 157
    :cond_cd
    return-void

    .line 130
    :cond_ce
    :goto_ce
    return-void
.end method

.method public removeMwcWindow(Lcom/android/server/wm/WindowState;)V
    .registers 3
    .param p1, "win"    # Lcom/android/server/wm/WindowState;

    .line 602
    const/16 v0, 0x8

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/server/wm/WmsExtImpl;->updateWindowForMwcFeature(Lcom/android/server/wm/WindowState;I)V

    .line 603
    return-void
.end method

.method public reportFocusChangedMwcFeature(Lcom/android/server/wm/WindowState;)V
    .registers 5
    .param p1, "win"    # Lcom/android/server/wm/WindowState;

    .line 606
    if-nez p1, :cond_3

    .line 607
    return-void

    .line 609
    :cond_3
    invoke-static {}, Lcom/mediatek/server/wm/mwc/MwcAppList;->getInstance()Lcom/mediatek/server/wm/mwc/MwcAppList;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getOwningPackage()Ljava/lang/String;

    move-result-object v1

    .line 610
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getPid()I

    move-result v2

    .line 609
    invoke-virtual {v0, v1, v2}, Lcom/mediatek/server/wm/mwc/MwcAppList;->reportFocusChangedForMwcFeature(Ljava/lang/String;I)V

    .line 611
    return-void
.end method

.method public setWindowScaleByWL(Lcom/android/server/wm/WindowState;Landroid/view/DisplayInfo;Landroid/view/WindowManager$LayoutParams;II)V
    .registers 13
    .param p1, "win"    # Lcom/android/server/wm/WindowState;
    .param p2, "displayInfo"    # Landroid/view/DisplayInfo;
    .param p3, "attrs"    # Landroid/view/WindowManager$LayoutParams;
    .param p4, "requestedWidth"    # I
    .param p5, "requestedHeight"    # I

    .line 179
    const/high16 v0, 0x3f800000    # 1.0f

    .line 180
    .local v0, "scale":F
    iget v1, p2, Landroid/view/DisplayInfo;->logicalWidth:I

    .line 181
    .local v1, "width":I
    iget v2, p2, Landroid/view/DisplayInfo;->logicalHeight:I

    .line 182
    .local v2, "height":I
    const/4 v3, 0x0

    if-eqz p3, :cond_c

    iget-object v4, p3, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    goto :goto_d

    :cond_c
    move-object v4, v3

    .line 183
    .local v4, "packageName":Ljava/lang/String;
    :goto_d
    if-eqz p3, :cond_1e

    invoke-virtual {p3}, Landroid/view/WindowManager$LayoutParams;->getTitle()Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_1e

    .line 184
    invoke-virtual {p3}, Landroid/view/WindowManager$LayoutParams;->getTitle()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1f

    :cond_1e
    nop

    .line 185
    .local v3, "windowName":Ljava/lang/String;
    :goto_1f
    if-eqz v4, :cond_62

    if-eqz v3, :cond_62

    const-string v5, "FastStarting"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_62

    .line 187
    const-string v5, "Splash Screen"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_62

    .line 189
    const-string v5, "PopupWindow"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_62

    if-ne v2, p5, :cond_3f

    if-eq v1, p4, :cond_50

    :cond_3f
    iget v5, p3, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_62

    iget v5, p3, Landroid/view/WindowManager$LayoutParams;->height:I

    if-ne v5, v6, :cond_62

    iget v5, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    if-nez v5, :cond_62

    iget v5, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    if-nez v5, :cond_62

    .line 194
    :cond_50
    invoke-direct {p0}, Lcom/mediatek/server/wm/WmsExtImpl;->getTunerList()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    move-result-object v5

    invoke-virtual {v5, v4, v3}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->isScaledByWMS(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_62

    .line 195
    invoke-direct {p0}, Lcom/mediatek/server/wm/WmsExtImpl;->getTunerList()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getScaleValue(Ljava/lang/String;)F

    move-result v0

    .line 198
    :cond_62
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v5, v0, v5

    if-eqz v5, :cond_a1

    .line 199
    iput v0, p1, Lcom/android/server/wm/WindowState;->mHWScale:F

    .line 200
    const/4 v5, 0x1

    iput-boolean v5, p1, Lcom/android/server/wm/WindowState;->mNeedHWResizer:Z

    .line 201
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setWindowScaleByWL - new scale = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ,set mEnforceSizeCompat/mNeedHWResizer = true , win : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ,attrs="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 203
    invoke-virtual {p3}, Landroid/view/WindowManager$LayoutParams;->getTitle()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 201
    const-string v6, "AppResolutionTuner"

    invoke-static {v6, v5}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    :cond_a1
    return-void
.end method

.method public updateWindowForMwcFeature(Lcom/android/server/wm/WindowState;I)V
    .registers 22
    .param p1, "win"    # Lcom/android/server/wm/WindowState;
    .param p2, "viewVisibility"    # I

    .line 573
    if-nez p1, :cond_3

    .line 574
    return-void

    .line 576
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getWindowingMode()I

    move-result v10

    .line 577
    .local v10, "windowMode":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getWindowType()I

    move-result v11

    .line 578
    .local v11, "windowType":I
    const/4 v0, 0x3

    if-eq v11, v0, :cond_78

    const/16 v0, 0x7d0

    if-eq v11, v0, :cond_78

    const/16 v0, 0x7e3

    if-eq v11, v0, :cond_78

    const/16 v0, 0x7d5

    if-eq v11, v0, :cond_78

    const/16 v0, 0x7dd

    if-ne v11, v0, :cond_1f

    goto :goto_78

    .line 585
    :cond_1f
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getPid()I

    move-result v12

    .line 586
    .local v12, "pid":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getUid()I

    move-result v13

    .line 587
    .local v13, "uid":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getWindowToken()Landroid/os/IBinder;

    move-result-object v14

    .line 588
    .local v14, "iWindow":Landroid/os/IBinder;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getOwningPackage()Ljava/lang/String;

    move-result-object v15

    .line 589
    .local v15, "owningPackage":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "._"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v14}, Landroid/os/IBinder;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 590
    .local v0, "activity":Ljava/lang/String;
    const/4 v1, -0x1

    .line 591
    .local v1, "activityId":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v9

    .line 592
    .local v9, "activityRecord":Lcom/android/server/wm/ActivityRecord;
    if-eqz v9, :cond_5e

    .line 593
    iget-object v2, v9, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v0, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 594
    invoke-static {v9}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    move-object/from16 v16, v0

    move/from16 v17, v1

    goto :goto_62

    .line 592
    :cond_5e
    move-object/from16 v16, v0

    move/from16 v17, v1

    .line 597
    .end local v0    # "activity":Ljava/lang/String;
    .end local v1    # "activityId":I
    .local v16, "activity":Ljava/lang/String;
    .local v17, "activityId":I
    :goto_62
    invoke-static {}, Lcom/mediatek/server/wm/mwc/MwcAppList;->getInstance()Lcom/mediatek/server/wm/mwc/MwcAppList;

    move-result-object v0

    move-object v1, v15

    move-object/from16 v2, v16

    move/from16 v3, v17

    move v4, v12

    move v5, v13

    move v6, v10

    move v7, v11

    move-object v8, v14

    move-object/from16 v18, v9

    .end local v9    # "activityRecord":Lcom/android/server/wm/ActivityRecord;
    .local v18, "activityRecord":Lcom/android/server/wm/ActivityRecord;
    move/from16 v9, p2

    invoke-virtual/range {v0 .. v9}, Lcom/mediatek/server/wm/mwc/MwcAppList;->reportUpdateWindowForMwcFeature(Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;I)V

    .line 599
    return-void

    .line 583
    .end local v12    # "pid":I
    .end local v13    # "uid":I
    .end local v14    # "iWindow":Landroid/os/IBinder;
    .end local v15    # "owningPackage":Ljava/lang/String;
    .end local v16    # "activity":Ljava/lang/String;
    .end local v17    # "activityId":I
    .end local v18    # "activityRecord":Lcom/android/server/wm/ActivityRecord;
    :cond_78
    :goto_78
    return-void
.end method
