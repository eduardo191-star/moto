.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$BtProfiles;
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
    name = "BtProfiles"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist A2DP:I = 0x2

.field public static final whitelist A2DP_SINK:I = 0xb

.field public static final whitelist AVRCP:I = 0xd

.field public static final whitelist AVRCP_CONTROLLER:I = 0xc

.field public static final whitelist BA_TRANSMITTER:I = 0x17

.field public static final whitelist GATT:I = 0x7

.field public static final whitelist HEADSET:I = 0x1

.field public static final whitelist HEADSET_CLIENT:I = 0x10

.field public static final whitelist HEARING_AID:I = 0x15

.field public static final whitelist HID_DEVICE:I = 0x13

.field public static final whitelist HID_HOST:I = 0x4

.field public static final whitelist MAP:I = 0x9

.field public static final whitelist MAP_CLIENT:I = 0x12

.field public static final whitelist OPP:I = 0x14

.field public static final whitelist PAN:I = 0x5

.field public static final whitelist PBAP:I = 0x6

.field public static final whitelist PBAP_CLIENT:I = 0x11

.field public static final whitelist SAP:I = 0xa
