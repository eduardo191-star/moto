.class public interface abstract annotation Landroid/app/appsearch/safeparcel/SafeParcelable$Field;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Landroid/app/appsearch/safeparcel/SafeParcelable$Field;
        defaultValue = "SAFE_PARCELABLE_NULL_STRING"
        defaultValueUnchecked = "SAFE_PARCELABLE_NULL_STRING"
        getter = "SAFE_PARCELABLE_NULL_STRING"
        type = "SAFE_PARCELABLE_NULL_STRING"
    .end subannotation
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/safeparcel/SafeParcelable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Field"
.end annotation


# virtual methods
.method public abstract blacklist defaultValue()Ljava/lang/String;
.end method

.method public abstract blacklist defaultValueUnchecked()Ljava/lang/String;
.end method

.method public abstract blacklist getter()Ljava/lang/String;
.end method

.method public abstract blacklist id()I
.end method

.method public abstract blacklist type()Ljava/lang/String;
.end method
