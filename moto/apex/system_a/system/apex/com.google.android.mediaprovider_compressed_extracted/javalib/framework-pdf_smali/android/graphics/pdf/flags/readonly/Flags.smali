.class public final Landroid/graphics/pdf/flags/readonly/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Landroid/graphics/pdf/flags/readonly/FeatureFlags; = null

.field public static final blacklist FLAG_ENABLE_EDIT_PDF_STAMP_ANNOTATIONS:Ljava/lang/String; = "android.graphics.pdf.flags.readonly.enable_edit_pdf_stamp_annotations"

.field public static final blacklist FLAG_ENABLE_EDIT_PDF_TEXT_ANNOTATIONS:Ljava/lang/String; = "android.graphics.pdf.flags.readonly.enable_edit_pdf_text_annotations"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Landroid/graphics/pdf/flags/readonly/FeatureFlagsImpl;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/readonly/FeatureFlagsImpl;-><init>()V

    sput-object v0, Landroid/graphics/pdf/flags/readonly/Flags;->FEATURE_FLAGS:Landroid/graphics/pdf/flags/readonly/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist enableEditPdfStampAnnotations()Z
    .registers 1

    .line 15
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist enableEditPdfTextAnnotations()Z
    .registers 1

    .line 21
    const/4 v0, 0x1

    return v0
.end method
