.class public interface abstract annotation Lcom/motorola/android/enterprise/NavigationModeInfo$Type;
.super Ljava/lang/Object;
.source "NavigationModeInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/NavigationModeInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Type"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final GESTURE_NAVIGATION:I = 0x1

.field public static final THREE_BUTTON_NAVIGATION:I = 0x2

.field public static final USER_DEFINED:I = 0x3
