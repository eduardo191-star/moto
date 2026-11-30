.class public final Landroid/graphics/pdf/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags; = null

.field public static final blacklist FLAG_ENABLE_EDIT_PDF_ANNOTATIONS:Ljava/lang/String; = "android.graphics.pdf.flags.enable_edit_pdf_annotations"

.field public static final blacklist FLAG_ENABLE_EDIT_PDF_PAGE_OBJECTS:Ljava/lang/String; = "android.graphics.pdf.flags.enable_edit_pdf_page_objects"

.field public static final blacklist FLAG_ENABLE_EDIT_PDF_STAMP_ANNOTATIONS:Ljava/lang/String; = "android.graphics.pdf.flags.enable_edit_pdf_stamp_annotations"

.field public static final blacklist FLAG_ENABLE_EDIT_PDF_TEXT_ANNOTATIONS:Ljava/lang/String; = "android.graphics.pdf.flags.enable_edit_pdf_text_annotations"

.field public static final blacklist FLAG_ENABLE_EDIT_PDF_TEXT_OBJECTS:Ljava/lang/String; = "android.graphics.pdf.flags.enable_edit_pdf_text_objects"

.field public static final blacklist FLAG_ENABLE_FORM_FILLING:Ljava/lang/String; = "android.graphics.pdf.flags.enable_form_filling"

.field public static final blacklist FLAG_ENABLE_GET_TOP_PDF_PAGE_OBJECT_AT_POSITION:Ljava/lang/String; = "android.graphics.pdf.flags.enable_get_top_pdf_page_object_at_position"

.field public static final blacklist FLAG_ENABLE_PDF_VIEWER:Ljava/lang/String; = "android.graphics.pdf.flags.enable_pdf_viewer"

.field public static final blacklist FLAG_ENABLE_RENDER_PARAMS_FORM_OPTIONS:Ljava/lang/String; = "android.graphics.pdf.flags.enable_render_params_form_options"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 89
    new-instance v0, Landroid/graphics/pdf/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist enableEditPdfAnnotations()Z
    .registers 2

    .line 27
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    .line 28
    const/4 v0, 0x1

    return v0

    .line 30
    :cond_11
    sget-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/graphics/pdf/flags/FeatureFlags;->enableEditPdfAnnotations()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableEditPdfPageObjects()Z
    .registers 2

    .line 34
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    .line 35
    const/4 v0, 0x1

    return v0

    .line 37
    :cond_11
    sget-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/graphics/pdf/flags/FeatureFlags;->enableEditPdfPageObjects()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableEditPdfStampAnnotations()Z
    .registers 2

    .line 41
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    .line 42
    const/4 v0, 0x1

    return v0

    .line 44
    :cond_11
    sget-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/graphics/pdf/flags/FeatureFlags;->enableEditPdfStampAnnotations()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableEditPdfTextAnnotations()Z
    .registers 2

    .line 48
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    .line 49
    const/4 v0, 0x1

    return v0

    .line 51
    :cond_11
    sget-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/graphics/pdf/flags/FeatureFlags;->enableEditPdfTextAnnotations()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableEditPdfTextObjects()Z
    .registers 2

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    .line 56
    const/4 v0, 0x1

    return v0

    .line 58
    :cond_11
    sget-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/graphics/pdf/flags/FeatureFlags;->enableEditPdfTextObjects()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableFormFilling()Z
    .registers 2

    .line 62
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    .line 63
    const/4 v0, 0x1

    return v0

    .line 65
    :cond_8
    sget-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/graphics/pdf/flags/FeatureFlags;->enableFormFilling()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableGetTopPdfPageObjectAtPosition()Z
    .registers 2

    .line 69
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    .line 70
    const/4 v0, 0x1

    return v0

    .line 72
    :cond_11
    sget-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/graphics/pdf/flags/FeatureFlags;->enableGetTopPdfPageObjectAtPosition()Z

    move-result v0

    return v0
.end method

.method public static blacklist enablePdfViewer()Z
    .registers 2

    .line 76
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    .line 77
    const/4 v0, 0x1

    return v0

    .line 79
    :cond_8
    sget-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/graphics/pdf/flags/FeatureFlags;->enablePdfViewer()Z

    move-result v0

    return v0
.end method

.method public static blacklist enableRenderParamsFormOptions()Z
    .registers 2

    .line 83
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    .line 84
    const/4 v0, 0x1

    return v0

    .line 86
    :cond_11
    sget-object v0, Landroid/graphics/pdf/flags/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/graphics/pdf/flags/FeatureFlags;->enableRenderParamsFormOptions()Z

    move-result v0

    return v0
.end method
