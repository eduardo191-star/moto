.class interface abstract annotation Lcom/android/server/devicelock/DeviceLockControllerConnectorStub$DevicePseudoState;
.super Ljava/lang/Object;
.source "DeviceLockControllerConnectorStub.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x260a
    name = "DevicePseudoState"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->TYPE_USE:Ljava/lang/annotation/ElementType;
    }
.end annotation


# static fields
.field public static final CLEARED:I = 0x3

.field public static final LOCKED:I = 0x2

.field public static final UNDEFINED:I = 0x0

.field public static final UNLOCKED:I = 0x1
