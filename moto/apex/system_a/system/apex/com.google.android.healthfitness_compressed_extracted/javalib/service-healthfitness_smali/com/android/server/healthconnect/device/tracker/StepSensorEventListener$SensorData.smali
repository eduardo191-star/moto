.class final Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;
.super Ljava/lang/Record;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {}
    }
    componentAnnotations = {
        {},
        {}
    }
    componentNames = {
        "sensorValue",
        "sensorTimestampNanos"
    }
    componentSignatures = {
        null,
        null
    }
    componentTypes = {
        I,
        J
    }
.end annotation


# instance fields
.field private final sensorTimestampNanos:J

.field private final sensorValue:I


# direct methods
.method static bridge synthetic -$$Nest$fgetsensorTimestampNanos(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorTimestampNanos:J

    .line 2
    .line 3
    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetsensorValue(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorValue:I

    .line 2
    .line 3
    return p0
.end method

.method constructor <init>(IJ)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorValue:I

    .line 5
    .line 6
    iput-wide p2, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorTimestampNanos:J

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    invoke-custom {p0, p1}, call_site_11("equals", (Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;Ljava/lang/Object;)Z, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;, "sensorValue;sensorTimestampNanos", instance-get@Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorValue:I, instance-get@Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorTimestampNanos:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_12("hashCode", (Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)I, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;, "sensorValue;sensorTimestampNanos", instance-get@Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorValue:I, instance-get@Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorTimestampNanos:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 1
    invoke-custom {p0}, call_site_13("toString", (Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)Ljava/lang/String;, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;, "sensorValue;sensorTimestampNanos", instance-get@Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorValue:I, instance-get@Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->sensorTimestampNanos:J)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
