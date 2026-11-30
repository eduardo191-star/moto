.class public final Landroid/graphics/pdf/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/graphics/pdf/flags/FeatureFlags;


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "FeatureFlagsImplExport"

.field private static blacklist enableEditPdfAnnotations:Z

.field private static blacklist enableEditPdfPageObjects:Z

.field private static blacklist enableEditPdfStampAnnotations:Z

.field private static blacklist enableEditPdfTextAnnotations:Z

.field private static blacklist enableEditPdfTextObjects:Z

.field private static blacklist enableFormFilling:Z

.field private static blacklist enableGetTopPdfPageObjectAtPosition:Z

.field private static blacklist enablePdfViewer:Z

.field private static blacklist enableRenderParamsFormOptions:Z

.field private static volatile blacklist isCached:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 9
    const/4 v0, 0x0

    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    .line 11
    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfAnnotations:Z

    .line 12
    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfPageObjects:Z

    .line 13
    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfStampAnnotations:Z

    .line 14
    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfTextAnnotations:Z

    .line 15
    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfTextObjects:Z

    .line 16
    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableFormFilling:Z

    .line 17
    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableGetTopPdfPageObjectAtPosition:Z

    .line 18
    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enablePdfViewer:Z

    .line 19
    sput-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableRenderParamsFormOptions:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist init()V
    .registers 9

    .line 22
    const-string v0, "FeatureFlagsImplExport"

    const/4 v1, 0x1

    :try_start_3
    const-string v2, "android.graphics.pdf.flags"

    invoke-static {v2}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v2

    .line 23
    .local v2, "reader":Landroid/os/flagging/AconfigPackage;
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const v4, 0x36ee81

    const/16 v5, 0x24

    const/4 v6, 0x0

    if-lt v3, v5, :cond_1b

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_1b

    move v3, v1

    goto :goto_21

    :cond_1b
    const-string v3, "enable_edit_pdf_annotations"

    invoke-virtual {v2, v3, v6}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_21
    sput-boolean v3, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfAnnotations:Z

    .line 24
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_2f

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_2f

    move v3, v1

    goto :goto_35

    :cond_2f
    const-string v3, "enable_edit_pdf_page_objects"

    invoke-virtual {v2, v3, v6}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_35
    sput-boolean v3, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfPageObjects:Z

    .line 25
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_43

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_43

    move v3, v1

    goto :goto_49

    :cond_43
    const-string v3, "enable_edit_pdf_stamp_annotations"

    invoke-virtual {v2, v3, v6}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_49
    sput-boolean v3, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfStampAnnotations:Z

    .line 26
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_57

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_57

    move v3, v1

    goto :goto_5d

    :cond_57
    const-string v3, "enable_edit_pdf_text_annotations"

    invoke-virtual {v2, v3, v6}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_5d
    sput-boolean v3, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfTextAnnotations:Z

    .line 27
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_6b

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_6b

    move v3, v1

    goto :goto_71

    :cond_6b
    const-string v3, "enable_edit_pdf_text_objects"

    invoke-virtual {v2, v3, v6}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_71
    sput-boolean v3, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfTextObjects:Z

    .line 28
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x23

    if-lt v3, v7, :cond_7b

    move v3, v1

    goto :goto_81

    :cond_7b
    const-string v3, "enable_form_filling"

    invoke-virtual {v2, v3, v6}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_81
    sput-boolean v3, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableFormFilling:Z

    .line 29
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_8f

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_8f

    move v3, v1

    goto :goto_95

    :cond_8f
    const-string v3, "enable_get_top_pdf_page_object_at_position"

    invoke-virtual {v2, v3, v6}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_95
    sput-boolean v3, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableGetTopPdfPageObjectAtPosition:Z

    .line 30
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_9d

    move v3, v1

    goto :goto_a3

    :cond_9d
    const-string v3, "enable_pdf_viewer"

    invoke-virtual {v2, v3, v6}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_a3
    sput-boolean v3, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enablePdfViewer:Z

    .line 31
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_b1

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_b1

    move v3, v1

    goto :goto_b7

    :cond_b1
    const-string v3, "enable_render_params_form_options"

    invoke-virtual {v2, v3, v6}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_b7
    sput-boolean v3, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableRenderParamsFormOptions:Z
    :try_end_b9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_b9} :catch_c3
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_b9} :catch_ba

    .end local v2    # "reader":Landroid/os/flagging/AconfigPackage;
    goto :goto_cb

    .line 35
    :catch_ba
    move-exception v2

    .line 38
    .local v2, "e":Ljava/lang/LinkageError;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cc

    .line 32
    .end local v2    # "e":Ljava/lang/LinkageError;
    :catch_c3
    move-exception v2

    .line 34
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_cb
    nop

    .line 40
    :goto_cc
    sput-boolean v1, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    .line 41
    return-void
.end method


# virtual methods
.method public blacklist enableEditPdfAnnotations()Z
    .registers 2

    .line 45
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 46
    invoke-direct {p0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->init()V

    .line 48
    :cond_7
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfAnnotations:Z

    return v0
.end method

.method public blacklist enableEditPdfPageObjects()Z
    .registers 2

    .line 53
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 54
    invoke-direct {p0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->init()V

    .line 56
    :cond_7
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfPageObjects:Z

    return v0
.end method

.method public blacklist enableEditPdfStampAnnotations()Z
    .registers 2

    .line 61
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 62
    invoke-direct {p0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->init()V

    .line 64
    :cond_7
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfStampAnnotations:Z

    return v0
.end method

.method public blacklist enableEditPdfTextAnnotations()Z
    .registers 2

    .line 69
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 70
    invoke-direct {p0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->init()V

    .line 72
    :cond_7
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfTextAnnotations:Z

    return v0
.end method

.method public blacklist enableEditPdfTextObjects()Z
    .registers 2

    .line 77
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 78
    invoke-direct {p0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->init()V

    .line 80
    :cond_7
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableEditPdfTextObjects:Z

    return v0
.end method

.method public blacklist enableFormFilling()Z
    .registers 2

    .line 85
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 86
    invoke-direct {p0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->init()V

    .line 88
    :cond_7
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableFormFilling:Z

    return v0
.end method

.method public blacklist enableGetTopPdfPageObjectAtPosition()Z
    .registers 2

    .line 93
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 94
    invoke-direct {p0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->init()V

    .line 96
    :cond_7
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableGetTopPdfPageObjectAtPosition:Z

    return v0
.end method

.method public blacklist enablePdfViewer()Z
    .registers 2

    .line 101
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 102
    invoke-direct {p0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->init()V

    .line 104
    :cond_7
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enablePdfViewer:Z

    return v0
.end method

.method public blacklist enableRenderParamsFormOptions()Z
    .registers 2

    .line 109
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 110
    invoke-direct {p0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->init()V

    .line 112
    :cond_7
    sget-boolean v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;->enableRenderParamsFormOptions:Z

    return v0
.end method
