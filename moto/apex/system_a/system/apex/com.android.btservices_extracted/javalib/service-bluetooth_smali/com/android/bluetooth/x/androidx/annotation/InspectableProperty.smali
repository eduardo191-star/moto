.class public interface abstract annotation Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty;
.super Ljava/lang/Object;
.source "InspectableProperty.jvm.kt"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty;
        attributeId = 0x0
        enumMapping = {}
        flagMapping = {}
        hasAttributeId = true
        name = ""
        valueType = .enum Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;->INFERRED:Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;
    .end subannotation
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$EnumEntry;,
        Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$FlagEntry;,
        Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;
    }
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract attributeId()I
.end method

.method public abstract enumMapping()[Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$EnumEntry;
.end method

.method public abstract flagMapping()[Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$FlagEntry;
.end method

.method public abstract hasAttributeId()Z
.end method

.method public abstract name()Ljava/lang/String;
.end method

.method public abstract valueType()Lcom/android/bluetooth/x/androidx/annotation/InspectableProperty$ValueType;
.end method
