.class public Landroid/graphics/pdf/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Landroid/graphics/pdf/flags/FeatureFlags;


# instance fields
.field private blacklist mFinalizedFlags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/graphics/pdf/flags/FeatureFlags;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mReadOnlyFlagsSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/function/BiPredicate;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/graphics/pdf/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 18
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Landroid/graphics/pdf/flags/FeatureFlags;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    new-instance v0, Ljava/util/HashSet;

    const-string v1, ""

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    .line 96
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/graphics/pdf/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 101
    new-instance v0, Ljava/util/HashMap;

    const/16 v2, 0xa

    new-array v2, v2, [Ljava/util/Map$Entry;

    .line 103
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const v4, 0x36ee81

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x24

    if-lt v3, v7, :cond_2d

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_2d

    move v3, v5

    goto :goto_2e

    :cond_2d
    move v3, v6

    :goto_2e
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.graphics.pdf.flags.enable_edit_pdf_annotations"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v2, v6

    .line 104
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_46

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_46

    move v3, v5

    goto :goto_47

    :cond_46
    move v3, v6

    :goto_47
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.graphics.pdf.flags.enable_edit_pdf_page_objects"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v2, v5

    .line 105
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_5f

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_5f

    move v3, v5

    goto :goto_60

    :cond_5f
    move v3, v6

    :goto_60
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.graphics.pdf.flags.enable_edit_pdf_stamp_annotations"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x2

    aput-object v3, v2, v8

    .line 106
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_79

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_79

    move v3, v5

    goto :goto_7a

    :cond_79
    move v3, v6

    :goto_7a
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.graphics.pdf.flags.enable_edit_pdf_text_annotations"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x3

    aput-object v3, v2, v8

    .line 107
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_93

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_93

    move v3, v5

    goto :goto_94

    :cond_93
    move v3, v6

    :goto_94
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.graphics.pdf.flags.enable_edit_pdf_text_objects"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x4

    aput-object v3, v2, v8

    .line 108
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x23

    if-lt v3, v8, :cond_a9

    move v3, v5

    goto :goto_aa

    :cond_a9
    move v3, v6

    :goto_aa
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.graphics.pdf.flags.enable_form_filling"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v9, 0x5

    aput-object v3, v2, v9

    .line 109
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_c3

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_c3

    move v3, v5

    goto :goto_c4

    :cond_c3
    move v3, v6

    :goto_c4
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.graphics.pdf.flags.enable_get_top_pdf_page_object_at_position"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v9, 0x6

    aput-object v3, v2, v9

    .line 110
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v8, :cond_d7

    move v3, v5

    goto :goto_d8

    :cond_d7
    move v3, v6

    :goto_d8
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.graphics.pdf.flags.enable_pdf_viewer"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x7

    aput-object v3, v2, v8

    .line 111
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_f0

    invoke-static {}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v4, :cond_f0

    goto :goto_f1

    :cond_f0
    move v5, v6

    :goto_f1
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "android.graphics.pdf.flags.enable_render_params_form_options"

    invoke-static {v4, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v4, 0x8

    aput-object v3, v2, v4

    .line 112
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v1

    const/16 v3, 0x9

    aput-object v1, v2, v3

    .line 102
    invoke-static {v2}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Landroid/graphics/pdf/flags/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    .line 19
    iput-object p1, p0, Landroid/graphics/pdf/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 20
    return-void
.end method


# virtual methods
.method public blacklist enableEditPdfAnnotations()Z
    .registers 3

    .line 24
    new-instance v0, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "android.graphics.pdf.flags.enable_edit_pdf_annotations"

    invoke-virtual {p0, v1, v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableEditPdfPageObjects()Z
    .registers 3

    .line 30
    new-instance v0, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "android.graphics.pdf.flags.enable_edit_pdf_page_objects"

    invoke-virtual {p0, v1, v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableEditPdfStampAnnotations()Z
    .registers 3

    .line 36
    new-instance v0, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "android.graphics.pdf.flags.enable_edit_pdf_stamp_annotations"

    invoke-virtual {p0, v1, v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableEditPdfTextAnnotations()Z
    .registers 3

    .line 42
    new-instance v0, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "android.graphics.pdf.flags.enable_edit_pdf_text_annotations"

    invoke-virtual {p0, v1, v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableEditPdfTextObjects()Z
    .registers 3

    .line 48
    new-instance v0, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "android.graphics.pdf.flags.enable_edit_pdf_text_objects"

    invoke-virtual {p0, v1, v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableFormFilling()Z
    .registers 3

    .line 54
    new-instance v0, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "android.graphics.pdf.flags.enable_form_filling"

    invoke-virtual {p0, v1, v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableGetTopPdfPageObjectAtPosition()Z
    .registers 3

    .line 60
    new-instance v0, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "android.graphics.pdf.flags.enable_get_top_pdf_page_object_at_position"

    invoke-virtual {p0, v1, v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enablePdfViewer()Z
    .registers 3

    .line 66
    new-instance v0, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "android.graphics.pdf.flags.enable_pdf_viewer"

    invoke-virtual {p0, v1, v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableRenderParamsFormOptions()Z
    .registers 3

    .line 72
    new-instance v0, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "android.graphics.pdf.flags.enable_render_params_form_options"

    invoke-virtual {p0, v1, v0}, Landroid/graphics/pdf/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 82
    const-string v7, "android.graphics.pdf.flags.enable_pdf_viewer"

    const-string v8, "android.graphics.pdf.flags.enable_render_params_form_options"

    const-string v0, "android.graphics.pdf.flags.enable_edit_pdf_annotations"

    const-string v1, "android.graphics.pdf.flags.enable_edit_pdf_page_objects"

    const-string v2, "android.graphics.pdf.flags.enable_edit_pdf_stamp_annotations"

    const-string v3, "android.graphics.pdf.flags.enable_edit_pdf_text_annotations"

    const-string v4, "android.graphics.pdf.flags.enable_edit_pdf_text_objects"

    const-string v5, "android.graphics.pdf.flags.enable_form_filling"

    const-string v6, "android.graphics.pdf.flags.enable_get_top_pdf_page_object_at_position"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 4
    .param p1, "flagName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/graphics/pdf/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 78
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/graphics/pdf/flags/FeatureFlags;>;"
    iget-object v0, p0, Landroid/graphics/pdf/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagFinalized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 117
    iget-object v0, p0, Landroid/graphics/pdf/flags/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 118
    const/4 v0, 0x0

    return v0

    .line 120
    :cond_a
    iget-object v0, p0, Landroid/graphics/pdf/flags/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
