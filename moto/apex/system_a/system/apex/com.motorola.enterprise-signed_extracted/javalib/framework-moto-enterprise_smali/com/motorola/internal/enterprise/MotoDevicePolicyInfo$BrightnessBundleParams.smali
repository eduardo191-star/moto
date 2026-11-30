.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$BrightnessBundleParams;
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
    name = "BrightnessBundleParams"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist BRIGHTNESS_LEVEL:Ljava/lang/String; = "3"

.field public static final whitelist BRIGHTNESS_PRIORITY:Ljava/lang/String; = "2"

.field public static final whitelist POLICY_STATUS:Ljava/lang/String; = "1"
