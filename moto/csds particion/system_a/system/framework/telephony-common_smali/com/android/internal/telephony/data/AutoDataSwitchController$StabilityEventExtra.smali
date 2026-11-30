.class final Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;
.super Ljava/lang/Record;
.source "AutoDataSwitchController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/data/AutoDataSwitchController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StabilityEventExtra"
.end annotation

.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {}
    }
    componentNames = {
        "targetPhoneId",
        "isForPerformance",
        "needValidation"
    }
    componentSignatures = {
        null,
        null,
        null
    }
    componentTypes = {
        I,
        Z,
        Z
    }
.end annotation


# instance fields
.field private final blacklist isForPerformance:Z

.field private final blacklist needValidation:Z

.field private final blacklist targetPhoneId:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetisForPerformance(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->isForPerformance:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetneedValidation(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->needValidation:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgettargetPhoneId(Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->targetPhoneId:I

    return p0
.end method

.method private constructor blacklist <init>(IZZ)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "targetPhoneId",
            "isForPerformance",
            "needValidation"
        }
    .end annotation

    .line 166
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput p1, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->targetPhoneId:I

    iput-boolean p2, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->isForPerformance:Z

    iput-boolean p3, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->needValidation:Z

    return-void
.end method

.method synthetic constructor blacklist <init>(IZZLcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;-><init>(IZZ)V

    return-void
.end method


# virtual methods
.method public final whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 2

    .line 166
    invoke-custom {p0, p1}, call_site_3("equals", (Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;Ljava/lang/Object;)Z, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;, "targetPhoneId;isForPerformance;needValidation", instance-get@Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->targetPhoneId:I, instance-get@Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->isForPerformance:Z, instance-get@Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->needValidation:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final whitelist test-api hashCode()I
    .registers 1

    .line 166
    invoke-custom {p0}, call_site_4("hashCode", (Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)I, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;, "targetPhoneId;isForPerformance;needValidation", instance-get@Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->targetPhoneId:I, instance-get@Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->isForPerformance:Z, instance-get@Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->needValidation:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public blacklist isForPerformance()Z
    .registers 1

    .line 166
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->isForPerformance:Z

    return p0
.end method

.method public blacklist needValidation()Z
    .registers 1

    .line 166
    iget-boolean p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->needValidation:Z

    return p0
.end method

.method public blacklist targetPhoneId()I
    .registers 1

    .line 166
    iget p0, p0, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->targetPhoneId:I

    return p0
.end method

.method public final whitelist test-api toString()Ljava/lang/String;
    .registers 1

    .line 166
    invoke-custom {p0}, call_site_5("toString", (Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;)Ljava/lang/String;, Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;, "targetPhoneId;isForPerformance;needValidation", instance-get@Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->targetPhoneId:I, instance-get@Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->isForPerformance:Z, instance-get@Lcom/android/internal/telephony/data/AutoDataSwitchController$StabilityEventExtra;->needValidation:Z)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
