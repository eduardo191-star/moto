.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$KeyRemappingBehavior;
.super Ljava/lang/Object;
.source "MotoDevicePolicyInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "KeyRemappingBehavior"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist CUSTOM_ACTION:I = 0x3

.field public static final whitelist LAUNCH_APP:I = 0x1

.field public static final whitelist NONE:I = 0x0

.field public static final whitelist SEND_BROADCAST:I = 0x2
