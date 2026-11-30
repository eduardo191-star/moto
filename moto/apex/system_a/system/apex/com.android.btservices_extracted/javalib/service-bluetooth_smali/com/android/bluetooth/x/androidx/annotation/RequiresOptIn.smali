.class public interface abstract annotation Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn;
.super Ljava/lang/Object;
.source "RequiresOptIn.kt"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn;
        level = .enum Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;->ERROR:Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;
        message = ""
    .end subannotation
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;
    }
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->ANNOTATION_TYPE:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract level()Lcom/android/bluetooth/x/androidx/annotation/RequiresOptIn$Level;
.end method

.method public abstract message()Ljava/lang/String;
.end method
