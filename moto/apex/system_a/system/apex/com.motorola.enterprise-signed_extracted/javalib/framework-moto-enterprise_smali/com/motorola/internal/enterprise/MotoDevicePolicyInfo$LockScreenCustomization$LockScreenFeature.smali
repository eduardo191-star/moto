.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$LockScreenCustomization$LockScreenFeature;
.super Ljava/lang/Object;
.source "MotoDevicePolicyInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$LockScreenCustomization;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "LockScreenFeature"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist PEEK_DISPLAY_FEATURE:I = 0x1

.field public static final whitelist SCREEN_SAVER_FEATURE:I = 0x0

.field public static final whitelist SHOW_DEVICE_CONTROLS_FEATURE:I = 0x3

.field public static final whitelist SHOW_WALLET_FEATURE:I = 0x2
