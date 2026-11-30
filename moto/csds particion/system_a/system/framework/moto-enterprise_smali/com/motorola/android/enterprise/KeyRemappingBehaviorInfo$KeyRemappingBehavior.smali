.class public interface abstract annotation Lcom/motorola/android/enterprise/KeyRemappingBehaviorInfo$KeyRemappingBehavior;
.super Ljava/lang/Object;
.source "KeyRemappingBehaviorInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/KeyRemappingBehaviorInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "KeyRemappingBehavior"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final CUSTOM_ACTION:I = 0x3

.field public static final LAUNCH_APP:I = 0x1

.field public static final NONE:I = 0x0

.field public static final SEND_BROADCAST:I = 0x2
