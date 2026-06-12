// joltc.odin — Raw C foreign bindings for the joltc library (Jolt Physics C wrapper).
// This file provides 1:1 mappings of the joltc.h C API. Convenience wrappers belong in physics.odin.

package physics

foreign import joltc "system:joltc"

// ============================================================================
// Constants (#define JPH_*)
// ============================================================================

JPH_DEFAULT_COLLISION_TOLERANCE :: 1.0e-4
JPH_DEFAULT_PENETRATION_TOLERANCE :: 1.0e-4
JPH_DEFAULT_CONVEX_RADIUS :: 0.05
JPH_CAPSULE_PROJECTION_SLOP :: 0.02
JPH_MAX_PHYSICS_JOBS :: 2048
JPH_MAX_PHYSICS_BARRIERS :: 8
JPH_INVALID_COLLISION_GROUP_ID :: ~u32(0)
JPH_INVALID_COLLISION_SUBGROUP_ID :: ~u32(0)
JPH_M_PI :: 3.14159265358979323846

JPH_DOUBLE_PRECISION :: #config(JPH_DOUBLE_PRECISION, false)

// ============================================================================
// Basic Type Aliases
// ============================================================================

JPH_Bool :: u32
JPH_BodyID :: u32
JPH_SubShapeID :: u32
JPH_ObjectLayer :: u32
JPH_BroadPhaseLayer :: u8
JPH_CollisionGroupID :: u32
JPH_CollisionSubGroupID :: u32
JPH_CharacterID :: u32
JPH_Color :: u32

// ============================================================================
// Concrete Structs (with actual fields - defined as Odin structs)
// ============================================================================

JPH_Vec3 :: struct {
	x, y, z: f32,
}

JPH_Vec4 :: struct {
	x, y, z, w: f32,
}

JPH_Quat :: struct {
	x, y, z, w: f32,
}

JPH_Plane :: struct {
	normal:   JPH_Vec3,
	distance: f32,
}

JPH_Mat4 :: struct {
	column: [4]JPH_Vec4,
}

JPH_Point :: struct {
	x, y: f32,
}

when JPH_DOUBLE_PRECISION {
	JPH_RVec3 :: struct {
		x, y, z: f64,
	}

	JPH_RMat4 :: struct {
		column:  [3]JPH_Vec4,
		column3: JPH_RVec3,
	}
} else {
	JPH_RVec3 :: JPH_Vec3
	JPH_RMat4 :: JPH_Mat4
}

JPH_AABox :: struct {
	min, max: JPH_Vec3,
}

JPH_Triangle :: struct {
	v1, v2, v3:  JPH_Vec3,
	materialIndex: u32,
}

JPH_IndexedTriangleNoMaterial :: struct {
	i1, i2, i3: u32,
}

JPH_IndexedTriangle :: struct {
	i1, i2, i3:   u32,
	materialIndex: u32,
	userData:      u32,
}

JPH_MassProperties :: struct {
	mass:    f32,
	inertia: JPH_Mat4,
}

JPH_SoftVertex :: struct {
	position, velocity: JPH_Vec3,
	invMass:            f32,
}

JPH_SoftFace :: struct {
	vertex1, vertex2, vertex3: u32,
	materialIndex:             u32,
}

JPH_ContactSettings :: struct {
	combinedFriction:               f32,
	combinedRestitution:            f32,
	invMassScale1:                  f32,
	invInertiaScale1:               f32,
	invMassScale2:                  f32,
	invInertiaScale2:               f32,
	isSensor:                       JPH_Bool,
	relativeLinearSurfaceVelocity:  JPH_Vec3,
	relativeAngularSurfaceVelocity: JPH_Vec3,
}

JPH_CollideSettingsBase :: struct {
	activeEdgeMode:             JPH_ActiveEdgeMode,
	collectFacesMode:           JPH_CollectFacesMode,
	collisionTolerance:         f32,
	penetrationTolerance:       f32,
	activeEdgeMovementDirection: JPH_Vec3,
}

JPH_CollideShapeSettings :: struct {
	base:                  JPH_CollideSettingsBase,
	maxSeparationDistance: f32,
	backFaceMode:          JPH_BackFaceMode,
}

JPH_ShapeCastSettings :: struct {
	base:                           JPH_CollideSettingsBase,
	backFaceModeTriangles:          JPH_BackFaceMode,
	backFaceModeConvex:             JPH_BackFaceMode,
	useShrunkenShapeAndConvexRadius: bool,
	returnDeepestPoint:              bool,
}

JPH_RayCastSettings :: struct {
	backFaceModeTriangles: JPH_BackFaceMode,
	backFaceModeConvex:    JPH_BackFaceMode,
	treatConvexAsSolid:    bool,
}

JPH_SpringSettings :: struct {
	mode:                  JPH_SpringMode,
	frequencyOrStiffness:  f32,
	damping:               f32,
}

JPH_MotorSettings :: struct {
	springSettings: JPH_SpringSettings,
	minForceLimit:  f32,
	maxForceLimit:  f32,
	minTorqueLimit: f32,
	maxTorqueLimit: f32,
}

JPH_SubShapeIDPair :: struct {
	Body1ID:     JPH_BodyID,
	subShapeID1: JPH_SubShapeID,
	Body2ID:     JPH_BodyID,
	subShapeID2: JPH_SubShapeID,
}

JPH_BroadPhaseCastResult :: struct {
	bodyID:   JPH_BodyID,
	fraction: f32,
}

JPH_RayCastResult :: struct {
	bodyID:      JPH_BodyID,
	fraction:    f32,
	subShapeID2: JPH_SubShapeID,
}

JPH_CollidePointResult :: struct {
	bodyID:      JPH_BodyID,
	subShapeID2: JPH_SubShapeID,
}

JPH_CollideShapeResult :: struct {
	contactPointOn1:  JPH_Vec3,
	contactPointOn2:  JPH_Vec3,
	penetrationAxis:  JPH_Vec3,
	penetrationDepth: f32,
	subShapeID1:      JPH_SubShapeID,
	subShapeID2:      JPH_SubShapeID,
	bodyID2:          JPH_BodyID,
	shape1FaceCount:  u32,
	shape1Faces:      ^JPH_Vec3,
	shape2FaceCount:  u32,
	shape2Faces:      ^JPH_Vec3,
}

JPH_ShapeCastResult :: struct {
	contactPointOn1:  JPH_Vec3,
	contactPointOn2:  JPH_Vec3,
	penetrationAxis:  JPH_Vec3,
	penetrationDepth: f32,
	subShapeID1:      JPH_SubShapeID,
	subShapeID2:      JPH_SubShapeID,
	bodyID2:          JPH_BodyID,
	fraction:         f32,
	isBackFaceHit:    bool,
}

JPH_DrawSettings :: struct {
	drawGetSupportFunction:        bool,
	drawSupportDirection:          bool,
	drawGetSupportingFace:         bool,
	drawShape:                     bool,
	drawShapeWireframe:            bool,
	drawShapeColor:                JPH_BodyManager_ShapeColor,
	drawBoundingBox:               bool,
	drawCenterOfMassTransform:     bool,
	drawWorldTransform:            bool,
	drawVelocity:                  bool,
	drawMassAndInertia:            bool,
	drawSleepStats:                bool,
	drawSoftBodyVertices:          bool,
	drawSoftBodyVertexVelocities:  bool,
	drawSoftBodyEdgeConstraints:   bool,
	drawSoftBodyBendConstraints:   bool,
	drawSoftBodyVolumeConstraints: bool,
	drawSoftBodySkinConstraints:   bool,
	drawSoftBodyLRAConstraints:    bool,
	drawSoftBodyPredictedBounds:   bool,
	drawSoftBodyConstraintColor:   JPH_SoftBodyConstraintColor,
}

JPH_SupportingFace :: struct {
	count:    u32,
	vertices: [32]JPH_Vec3,
}

JPH_CollisionGroup :: struct {
	groupFilter: JPH_GroupFilter,
	groupID:     JPH_CollisionGroupID,
	subGroupID:  JPH_CollisionSubGroupID,
}

JPH_CollisionEstimationResultImpulse :: struct {
	contactImpulse:   f32,
	frictionImpulse1: f32,
	frictionImpulse2: f32,
}

JPH_CollisionEstimationResult :: struct {
	linearVelocity1:  JPH_Vec3,
	angularVelocity1: JPH_Vec3,
	linearVelocity2:  JPH_Vec3,
	angularVelocity2: JPH_Vec3,
	tangent1:         JPH_Vec3,
	tangent2:         JPH_Vec3,
	impulseCount:     u32,
	impulses:         ^JPH_CollisionEstimationResultImpulse,
}

JPH_BodyLockRead :: struct {
	lockInterface: ^JPH_BodyLockInterface,
	mutex:         rawptr,
	body:          ^JPH_Body,
}

JPH_BodyLockWrite :: struct {
	lockInterface: ^JPH_BodyLockInterface,
	mutex:         rawptr,
	body:          ^JPH_Body,
}

JPH_ExtendedUpdateSettings :: struct {
	stickToFloorStepDown:            JPH_Vec3,
	walkStairsStepUp:                JPH_Vec3,
	walkStairsMinStepForward:        f32,
	walkStairsStepForwardTest:       f32,
	walkStairsCosAngleForwardContact: f32,
	walkStairsStepDownExtra:         JPH_Vec3,
}

JPH_CharacterBaseSettings :: struct {
	up:                          JPH_Vec3,
	supportingVolume:            JPH_Plane,
	maxSlopeAngle:               f32,
	enhancedInternalEdgeRemoval: bool,
	shape:                       ^JPH_Shape,
}

JPH_CharacterSettings :: struct {
	base:          JPH_CharacterBaseSettings,
	layer:         JPH_ObjectLayer,
	mass:          f32,
	friction:      f32,
	gravityFactor: f32,
	allowedDOFs:   JPH_AllowedDOFs,
}

JPH_CharacterVirtualSettings :: struct {
	base:                      JPH_CharacterBaseSettings,
	ID:                        JPH_CharacterID,
	mass:                      f32,
	maxStrength:               f32,
	shapeOffset:               JPH_Vec3,
	backFaceMode:              JPH_BackFaceMode,
	predictiveContactDistance: f32,
	maxCollisionIterations:    u32,
	maxConstraintIterations:   u32,
	minTimeRemaining:          f32,
	collisionTolerance:        f32,
	characterPadding:          f32,
	maxNumHits:                u32,
	hitReductionCosMaxAngle:   f32,
	penetrationRecoverySpeed:  f32,
	innerBodyShape:            ^JPH_Shape,
	innerBodyIDOverride:       JPH_BodyID,
	innerBodyLayer:            JPH_ObjectLayer,
}

JPH_CharacterContactSettings :: struct {
	canPushCharacter:   bool,
	canReceiveImpulses: bool,
}

JPH_CharacterVirtualContact :: struct {
	hash:              u64,
	bodyB:             JPH_BodyID,
	characterIDB:      JPH_CharacterID,
	subShapeIDB:       JPH_SubShapeID,
	position:          JPH_RVec3,
	linearVelocity:    JPH_Vec3,
	contactNormal:     JPH_Vec3,
	surfaceNormal:     JPH_Vec3,
	distance:          f32,
	fraction:          f32,
	motionTypeB:       JPH_MotionType,
	isSensorB:         bool,
	characterB:        ^JPH_CharacterVirtual,
	userData:          u64,
	material:          ^JPH_PhysicsMaterial,
	hadCollision:      bool,
	wasDiscarded:      bool,
	canPushCharacter:  bool,
}

JobSystemThreadPoolConfig :: struct {
	maxJobs:     u32,
	maxBarriers: u32,
	numThreads:  i32,
}

JPH_JobSystemConfig :: struct {
	ctx:        rawptr,
	queueJob:       JPH_QueueJobCallback,
	queueJobs:      JPH_QueueJobsCallback,
	maxConcurrency: u32,
	maxBarriers:    u32,
}

JPH_PhysicsSystemSettings :: struct {
	maxBodies:                    u32,
	numBodyMutexes:               u32,
	maxBodyPairs:                 u32,
	maxContactConstraints:        u32,
	_padding:                     u32,
	broadPhaseLayerInterface:     JPH_BroadPhaseLayerInterface,
	objectLayerPairFilter:        JPH_ObjectLayerPairFilter,
	objectVsBroadPhaseLayerFilter: JPH_ObjectVsBroadPhaseLayerFilter,
}

JPH_PhysicsSettings :: struct {
	maxInFlightBodyPairs:                i32,
	stepListenersBatchSize:              i32,
	stepListenerBatchesPerJob:           i32,
	baumgarte:                           f32,
	speculativeContactDistance:          f32,
	penetrationSlop:                     f32,
	linearCastThreshold:                 f32,
	linearCastMaxPenetration:            f32,
	manifoldTolerance:                   f32,
	maxPenetrationDistance:              f32,
	bodyPairCacheMaxDeltaPositionSq:     f32,
	bodyPairCacheCosMaxDeltaRotationDiv2: f32,
	contactNormalCosMaxDeltaRotation:    f32,
	contactPointPreserveLambdaMaxDistSq: f32,
	numVelocitySteps:                    u32,
	numPositionSteps:                    u32,
	minVelocityForRestitution:           f32,
	timeBeforeSleep:                     f32,
	pointVelocitySleepThreshold:         f32,
	deterministicSimulation:             bool,
	constraintWarmStart:                 bool,
	useBodyPairContactCache:             bool,
	useManifoldReduction:                bool,
	useLargeIslandSplitter:              bool,
	allowSleeping:                       bool,
	checkActiveEdges:                    bool,
}

JPH_ConstraintSettings :: struct {
	enabled:                  bool,
	constraintPriority:       u32,
	numVelocityStepsOverride: u32,
	numPositionStepsOverride: u32,
	drawConstraintSize:       f32,
	userData:                 u64,
}

JPH_FixedConstraintSettings :: struct {
	base:            JPH_ConstraintSettings,
	space:           JPH_ConstraintSpace,
	autoDetectPoint: bool,
	point1:          JPH_RVec3,
	axisX1:          JPH_Vec3,
	axisY1:          JPH_Vec3,
	point2:          JPH_RVec3,
	axisX2:          JPH_Vec3,
	axisY2:          JPH_Vec3,
}

JPH_DistanceConstraintSettings :: struct {
	base:                 JPH_ConstraintSettings,
	space:                JPH_ConstraintSpace,
	point1:               JPH_RVec3,
	point2:               JPH_RVec3,
	minDistance:          f32,
	maxDistance:          f32,
	limitsSpringSettings: JPH_SpringSettings,
}

JPH_PointConstraintSettings :: struct {
	base:   JPH_ConstraintSettings,
	space:  JPH_ConstraintSpace,
	point1: JPH_RVec3,
	point2: JPH_RVec3,
}

JPH_HingeConstraintSettings :: struct {
	base:                 JPH_ConstraintSettings,
	space:                JPH_ConstraintSpace,
	point1:               JPH_RVec3,
	hingeAxis1:           JPH_Vec3,
	normalAxis1:          JPH_Vec3,
	point2:               JPH_RVec3,
	hingeAxis2:           JPH_Vec3,
	normalAxis2:          JPH_Vec3,
	limitsMin:            f32,
	limitsMax:            f32,
	limitsSpringSettings: JPH_SpringSettings,
	maxFrictionTorque:    f32,
	motorSettings:        JPH_MotorSettings,
}

JPH_SliderConstraintSettings :: struct {
	base:                 JPH_ConstraintSettings,
	space:                JPH_ConstraintSpace,
	autoDetectPoint:      bool,
	point1:               JPH_RVec3,
	sliderAxis1:          JPH_Vec3,
	normalAxis1:          JPH_Vec3,
	point2:               JPH_RVec3,
	sliderAxis2:          JPH_Vec3,
	normalAxis2:          JPH_Vec3,
	limitsMin:            f32,
	limitsMax:            f32,
	limitsSpringSettings: JPH_SpringSettings,
	maxFrictionForce:     f32,
	motorSettings:        JPH_MotorSettings,
}

JPH_ConeConstraintSettings :: struct {
	base:          JPH_ConstraintSettings,
	space:         JPH_ConstraintSpace,
	point1:        JPH_RVec3,
	twistAxis1:    JPH_Vec3,
	point2:        JPH_RVec3,
	twistAxis2:    JPH_Vec3,
	halfConeAngle: f32,
}

JPH_SwingTwistConstraintSettings :: struct {
	base:                JPH_ConstraintSettings,
	space:               JPH_ConstraintSpace,
	position1:           JPH_RVec3,
	twistAxis1:          JPH_Vec3,
	planeAxis1:          JPH_Vec3,
	position2:           JPH_RVec3,
	twistAxis2:          JPH_Vec3,
	planeAxis2:          JPH_Vec3,
	swingType:           JPH_SwingType,
	normalHalfConeAngle: f32,
	planeHalfConeAngle:  f32,
	twistMinAngle:       f32,
	twistMaxAngle:       f32,
	maxFrictionTorque:   f32,
	swingMotorSettings:  JPH_MotorSettings,
	twistMotorSettings:  JPH_MotorSettings,
}

JPH_SixDOFConstraintSettings :: struct {
	base:                 JPH_ConstraintSettings,
	space:                JPH_ConstraintSpace,
	position1:            JPH_RVec3,
	axisX1:               JPH_Vec3,
	axisY1:               JPH_Vec3,
	position2:            JPH_RVec3,
	axisX2:               JPH_Vec3,
	axisY2:               JPH_Vec3,
	maxFriction:          [6]f32,
	swingType:            JPH_SwingType,
	limitMin:             [6]f32,
	limitMax:             [6]f32,
	limitsSpringSettings: [3]JPH_SpringSettings,
	motorSettings:        [6]JPH_MotorSettings,
}

JPH_GearConstraintSettings :: struct {
	base:       JPH_ConstraintSettings,
	space:      JPH_ConstraintSpace,
	hingeAxis1: JPH_Vec3,
	hingeAxis2: JPH_Vec3,
	ratio:      f32,
}

JPH_VehicleAntiRollBar :: struct {
	leftWheel:  i32,
	rightWheel: i32,
	stiffness:  f32,
}

JPH_VehicleConstraintSettings :: struct {
	base:              JPH_ConstraintSettings,
	up:                JPH_Vec3,
	forward:           JPH_Vec3,
	maxPitchRollAngle: f32,
	wheelsCount:       u32,
	wheels:            ^^JPH_WheelSettings,
	antiRollBarsCount: u32,
	antiRollBars:      ^JPH_VehicleAntiRollBar,
	controller:        ^JPH_VehicleControllerSettings,
}

JPH_VehicleEngineSettings :: struct {
	maxTorque:        f32,
	minRPM:           f32,
	maxRPM:           f32,
	normalizedTorque: ^JPH_LinearCurve,
	inertia:          f32,
	angularDamping:   f32,
}

JPH_VehicleDifferentialSettings :: struct {
	leftWheel:         i32,
	rightWheel:        i32,
	differentialRatio: f32,
	leftRightSplit:    f32,
	limitedSlipRatio:  f32,
	engineTorqueRatio: f32,
}

JPH_VehicleTrackSettings :: struct {
	drivenWheel:       u32,
	wheels:            ^u32,
	wheelsCount:       u32,
	inertia:           f32,
	angularDamping:    f32,
	maxBrakeTorque:    f32,
	differentialRatio: f32,
}

JPH_SkeletonJoint :: struct {
	name:             cstring,
	parentName:       cstring,
	parentJointIndex: i32,
}

JPH_PhysicsStepListenerContext :: struct {
	deltaTime:     f32,
	isFirstStep:   JPH_Bool,
	isLastStep:    JPH_Bool,
	physicsSystem: ^JPH_PhysicsSystem,
}

// ============================================================================
// Opaque Types (distinct rawptr handles)
// ============================================================================

JPH_BroadPhaseLayerInterface :: distinct rawptr
JPH_ObjectVsBroadPhaseLayerFilter :: distinct rawptr
JPH_ObjectLayerPairFilter :: distinct rawptr
JPH_BroadPhaseLayerFilter :: distinct rawptr
JPH_ObjectLayerFilter :: distinct rawptr
JPH_BodyFilter :: distinct rawptr
JPH_ShapeFilter :: distinct rawptr
JPH_SimShapeFilter :: distinct rawptr
JPH_PhysicsStepListener :: distinct rawptr
JPH_PhysicsSystem :: distinct rawptr
JPH_PhysicsMaterial :: distinct rawptr
JPH_LinearCurve :: distinct rawptr

JPH_ShapeSettings :: distinct rawptr
JPH_ConvexShapeSettings :: distinct rawptr
JPH_SphereShapeSettings :: distinct rawptr
JPH_BoxShapeSettings :: distinct rawptr
JPH_PlaneShapeSettings :: distinct rawptr
JPH_TriangleShapeSettings :: distinct rawptr
JPH_CapsuleShapeSettings :: distinct rawptr
JPH_TaperedCapsuleShapeSettings :: distinct rawptr
JPH_CylinderShapeSettings :: distinct rawptr
JPH_TaperedCylinderShapeSettings :: distinct rawptr
JPH_ConvexHullShapeSettings :: distinct rawptr
JPH_CompoundShapeSettings :: distinct rawptr
JPH_StaticCompoundShapeSettings :: distinct rawptr
JPH_MutableCompoundShapeSettings :: distinct rawptr
JPH_MeshShapeSettings :: distinct rawptr
JPH_HeightFieldShapeSettings :: distinct rawptr
JPH_RotatedTranslatedShapeSettings :: distinct rawptr
JPH_ScaledShapeSettings :: distinct rawptr
JPH_OffsetCenterOfMassShapeSettings :: distinct rawptr
JPH_EmptyShapeSettings :: distinct rawptr

JPH_Shape :: distinct rawptr
JPH_ConvexShape :: distinct rawptr
JPH_SphereShape :: distinct rawptr
JPH_BoxShape :: distinct rawptr
JPH_PlaneShape :: distinct rawptr
JPH_CapsuleShape :: distinct rawptr
JPH_CylinderShape :: distinct rawptr
JPH_TaperedCylinderShape :: distinct rawptr
JPH_TriangleShape :: distinct rawptr
JPH_TaperedCapsuleShape :: distinct rawptr
JPH_ConvexHullShape :: distinct rawptr
JPH_CompoundShape :: distinct rawptr
JPH_StaticCompoundShape :: distinct rawptr
JPH_MutableCompoundShape :: distinct rawptr
JPH_MeshShape :: distinct rawptr
JPH_HeightFieldShape :: distinct rawptr
JPH_DecoratedShape :: distinct rawptr
JPH_RotatedTranslatedShape :: distinct rawptr
JPH_ScaledShape :: distinct rawptr
JPH_OffsetCenterOfMassShape :: distinct rawptr
JPH_EmptyShape :: distinct rawptr

JPH_BodyCreationSettings :: distinct rawptr
JPH_SoftBodyCreationSettings :: distinct rawptr
JPH_SoftBodySharedSettings :: distinct rawptr
JPH_BodyInterface :: distinct rawptr
JPH_BodyLockInterface :: distinct rawptr
JPH_BroadPhaseQuery :: distinct rawptr
JPH_NarrowPhaseQuery :: distinct rawptr
JPH_MotionProperties :: distinct rawptr
JPH_Body :: distinct rawptr

JPH_ContactListener :: distinct rawptr
JPH_ContactManifold :: distinct rawptr

JPH_GroupFilter :: distinct rawptr
JPH_GroupFilterTable :: distinct rawptr

JPH_BodyActivationListener :: distinct rawptr
JPH_BodyDrawFilter :: distinct rawptr
JPH_SharedMutex :: distinct rawptr
JPH_DebugRenderer :: distinct rawptr

JPH_Constraint :: distinct rawptr
JPH_TwoBodyConstraint :: distinct rawptr
JPH_FixedConstraint :: distinct rawptr
JPH_DistanceConstraint :: distinct rawptr
JPH_PointConstraint :: distinct rawptr
JPH_HingeConstraint :: distinct rawptr
JPH_SliderConstraint :: distinct rawptr
JPH_ConeConstraint :: distinct rawptr
JPH_SwingTwistConstraint :: distinct rawptr
JPH_SixDOFConstraint :: distinct rawptr
JPH_GearConstraint :: distinct rawptr

JPH_CharacterBase :: distinct rawptr
JPH_Character :: distinct rawptr
JPH_CharacterVirtual :: distinct rawptr
JPH_CharacterContactListener :: distinct rawptr
JPH_CharacterVsCharacterCollision :: distinct rawptr

JPH_Skeleton :: distinct rawptr
JPH_SkeletonPose :: distinct rawptr
JPH_SkeletalAnimation :: distinct rawptr
JPH_SkeletonMapper :: distinct rawptr
JPH_RagdollSettings :: distinct rawptr
JPH_Ragdoll :: distinct rawptr

JPH_BodyLockMultiRead :: distinct rawptr
JPH_BodyLockMultiWrite :: distinct rawptr

JPH_TempAllocator :: distinct rawptr
JPH_JobSystem :: distinct rawptr

JPH_WheelSettings :: distinct rawptr
JPH_WheelSettingsWV :: distinct rawptr
JPH_WheelSettingsTV :: distinct rawptr
JPH_Wheel :: distinct rawptr
JPH_WheelWV :: distinct rawptr
JPH_WheelTV :: distinct rawptr
JPH_VehicleEngine :: distinct rawptr
JPH_VehicleTransmission :: distinct rawptr
JPH_VehicleTransmissionSettings :: distinct rawptr
JPH_VehicleCollisionTester :: distinct rawptr
JPH_VehicleCollisionTesterRay :: distinct rawptr
JPH_VehicleCollisionTesterCastSphere :: distinct rawptr
JPH_VehicleCollisionTesterCastCylinder :: distinct rawptr
JPH_VehicleConstraint :: distinct rawptr
JPH_VehicleControllerSettings :: distinct rawptr
JPH_WheeledVehicleControllerSettings :: distinct rawptr
JPH_MotorcycleControllerSettings :: distinct rawptr
JPH_TrackedVehicleControllerSettings :: distinct rawptr
JPH_WheeledVehicleController :: distinct rawptr
JPH_MotorcycleController :: distinct rawptr
JPH_TrackedVehicleController :: distinct rawptr
JPH_VehicleController :: distinct rawptr
JPH_VehicleTrack :: distinct rawptr

// ============================================================================
// Enums
// ============================================================================

JPH_PhysicsUpdateError :: enum u32 {
	None                   = 0,
	ManifoldCacheFull      = 1 << 0,
	BodyPairCacheFull      = 1 << 1,
	ContactConstraintsFull = 1 << 2,
}

JPH_BodyType :: enum u32 {
	Rigid = 0,
	Soft  = 1,
}

JPH_MotionType :: enum u32 {
	Static    = 0,
	Kinematic = 1,
	Dynamic   = 2,
}

JPH_Activation :: enum u32 {
	Activate     = 0,
	DontActivate = 1,
}

JPH_ValidateResult :: enum u32 {
	AcceptAllContactsForThisBodyPair = 0,
	AcceptContact                    = 1,
	RejectContact                    = 2,
	RejectAllContactsForThisBodyPair = 3,
}

JPH_ShapeType :: enum u32 {
	Convex     = 0,
	Compound   = 1,
	Decorated  = 2,
	Mesh       = 3,
	HeightField = 4,
	SoftBody   = 5,
	User1      = 6,
	User2      = 7,
	User3      = 8,
	User4      = 9,
}

JPH_ShapeSubType :: enum u32 {
	Sphere            = 0,
	Box               = 1,
	Triangle          = 2,
	Capsule           = 3,
	TaperedCapsule    = 4,
	Cylinder          = 5,
	ConvexHull        = 6,
	StaticCompound    = 7,
	MutableCompound   = 8,
	RotatedTranslated = 9,
	Scaled            = 10,
	OffsetCenterOfMass = 11,
	Mesh              = 12,
	HeightField       = 13,
	SoftBody          = 14,
}

JPH_ConstraintType :: enum u32 {
	Constraint        = 0,
	TwoBodyConstraint = 1,
}

JPH_ConstraintSubType :: enum u32 {
	Fixed        = 0,
	Point        = 1,
	Hinge        = 2,
	Slider       = 3,
	Distance     = 4,
	Cone         = 5,
	SwingTwist   = 6,
	SixDOF       = 7,
	Path         = 8,
	Vehicle      = 9,
	RackAndPinion = 10,
	Gear         = 11,
	Pulley       = 12,
	User1        = 13,
	User2        = 14,
	User3        = 15,
	User4        = 16,
}

JPH_ConstraintSpace :: enum u32 {
	LocalToBodyCOM = 0,
	WorldSpace     = 1,
}

JPH_MotionQuality :: enum u32 {
	Discrete   = 0,
	LinearCast = 1,
}

JPH_OverrideMassProperties :: enum u32 {
	CalculateMassAndInertia = 0,
	CalculateInertia        = 1,
	MassAndInertiaProvided  = 2,
}

JPH_AllowedDOFs :: enum u32 {
	All          = 0b111111,
	TranslationX = 0b000001,
	TranslationY = 0b000010,
	TranslationZ = 0b000100,
	RotationX    = 0b001000,
	RotationY    = 0b010000,
	RotationZ    = 0b100000,
	Plane2D      = 0b000001 | 0b000010 | 0b100000,
}

JPH_GroundState :: enum u32 {
	OnGround      = 0,
	OnSteepGround = 1,
	NotSupported  = 2,
	InAir         = 3,
}

JPH_BackFaceMode :: enum u32 {
	IgnoreBackFaces      = 0,
	CollideWithBackFaces = 1,
}

JPH_ActiveEdgeMode :: enum u32 {
	CollideOnlyWithActive = 0,
	CollideWithAll        = 1,
}

JPH_CollectFacesMode :: enum u32 {
	CollectFaces = 0,
	NoFaces      = 1,
}

JPH_MotorState :: enum u32 {
	Off      = 0,
	Velocity = 1,
	Position = 2,
}

JPH_CollisionCollectorType :: enum u32 {
	AllHit       = 0,
	AllHitSorted = 1,
	ClosestHit   = 2,
	AnyHit       = 3,
}

JPH_SwingType :: enum u32 {
	Cone    = 0,
	Pyramid = 1,
}

JPH_SixDOFConstraintAxis :: enum u32 {
	TranslationX = 0,
	TranslationY = 1,
	TranslationZ = 2,
	RotationX    = 3,
	RotationY    = 4,
	RotationZ    = 5,
}

JPH_SpringMode :: enum u32 {
	FrequencyAndDamping = 0,
	StiffnessAndDamping = 1,
}

JPH_SoftBodyConstraintColor :: enum u32 {
	ConstraintType  = 0,
	ConstraintGroup = 1,
	ConstraintOrder = 2,
}

JPH_SoftBodyBendType :: enum u32 {
	None     = 0,
	Distance = 1,
	Dihedral = 2,
}

JPH_BodyManager_ShapeColor :: enum u32 {
	InstanceColor  = 0,
	ShapeTypeColor = 1,
	MotionTypeColor = 2,
	SleepColor     = 3,
	IslandColor    = 4,
	MaterialColor  = 5,
}

JPH_DebugRenderer_CastShadow :: enum u32 {
	On  = 0,
	Off = 1,
}

JPH_DebugRenderer_DrawMode :: enum u32 {
	Solid     = 0,
	Wireframe = 1,
}

JPH_Mesh_Shape_BuildQuality :: enum u32 {
	FavorRuntimePerformance = 0,
	FavorBuildSpeed         = 1,
}

JPH_TransmissionMode :: enum u32 {
	Auto   = 0,
	Manual = 1,
}

JPH_TrackSide :: enum u32 {
	Left  = 0,
	Right = 1,
}

// ============================================================================
// Callback Types (proc "c")
// ============================================================================

JPH_TraceFunc :: #type proc "c" (message: cstring)
JPH_AssertFailureFunc :: #type proc "c" (expression: cstring, message: cstring, file: cstring, line: u32) -> bool

JPH_JobFunction :: #type proc "c" (arg: rawptr)
JPH_QueueJobCallback :: #type proc "c" (ctx: rawptr, job: JPH_JobFunction, arg: rawptr)
JPH_QueueJobsCallback :: #type proc "c" (ctx: rawptr, job: JPH_JobFunction, args: ^rawptr, count: u32)

JPH_TireMaxImpulseCallback :: #type proc "c" (
	userData: rawptr,
	wheelIndex: u32,
	outLongitudinalImpulse: ^f32,
	outLateralImpulse: ^f32,
	suspensionImpulse: f32,
	longitudinalFriction: f32,
	lateralFriction: f32,
	longitudinalSlip: f32,
	lateralSlip: f32,
	deltaTime: f32,
)

// Result callbacks (void return)
JPH_CastRayResultCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_RayCastResult)
JPH_RayCastBodyResultCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_BroadPhaseCastResult)
JPH_CollideShapeBodyResultCallback :: #type proc "c" (ctx: rawptr, result: JPH_BodyID)
JPH_CollidePointResultCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_CollidePointResult)
JPH_CollideShapeResultCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_CollideShapeResult)
JPH_CastShapeResultCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_ShapeCastResult)

// Collector callbacks (float return)
JPH_CastRayCollectorCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_RayCastResult) -> f32
JPH_RayCastBodyCollectorCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_BroadPhaseCastResult) -> f32
JPH_CollideShapeBodyCollectorCallback :: #type proc "c" (ctx: rawptr, result: JPH_BodyID) -> f32
JPH_CollidePointCollectorCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_CollidePointResult) -> f32
JPH_CollideShapeCollectorCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_CollideShapeResult) -> f32
JPH_CastShapeCollectorCallback :: #type proc "c" (ctx: rawptr, result: ^JPH_ShapeCastResult) -> f32

// ============================================================================
// Procs Structs (callback vtables)
// ============================================================================

JPH_PhysicsStepListener_Procs :: struct {
	OnStep: #type proc "c" (userData: rawptr, ctx: ^JPH_PhysicsStepListenerContext),
}

JPH_BroadPhaseLayerFilter_Procs :: struct {
	ShouldCollide: #type proc "c" (userData: rawptr, layer: JPH_BroadPhaseLayer) -> bool,
}

JPH_ObjectLayerFilter_Procs :: struct {
	ShouldCollide: #type proc "c" (userData: rawptr, layer: JPH_ObjectLayer) -> bool,
}

JPH_BodyFilter_Procs :: struct {
	ShouldCollide:       #type proc "c" (userData: rawptr, bodyID: JPH_BodyID) -> bool,
	ShouldCollideLocked: #type proc "c" (userData: rawptr, body: ^JPH_Body) -> bool,
}

JPH_ShapeFilter_Procs :: struct {
	ShouldCollide:  #type proc "c" (userData: rawptr, shape2: ^JPH_Shape, subShapeIDOfShape2: ^JPH_SubShapeID) -> bool,
	ShouldCollide2: #type proc "c" (userData: rawptr, shape1: ^JPH_Shape, subShapeIDOfShape1: ^JPH_SubShapeID, shape2: ^JPH_Shape, subShapeIDOfShape2: ^JPH_SubShapeID) -> bool,
}

JPH_SimShapeFilter_Procs :: struct {
	ShouldCollide: #type proc "c" (
		userData: rawptr,
		body1: ^JPH_Body,
		shape1: ^JPH_Shape,
		subShapeIDOfShape1: ^JPH_SubShapeID,
		body2: ^JPH_Body,
		shape2: ^JPH_Shape,
		subShapeIDOfShape2: ^JPH_SubShapeID,
	) -> bool,
}

JPH_ContactListener_Procs :: struct {
	OnContactValidate: #type proc "c" (
		userData: rawptr,
		body1: ^JPH_Body,
		body2: ^JPH_Body,
		baseOffset: ^JPH_RVec3,
		collisionResult: ^JPH_CollideShapeResult,
	) -> JPH_ValidateResult,

	OnContactAdded: #type proc "c" (
		userData: rawptr,
		body1: ^JPH_Body,
		body2: ^JPH_Body,
		manifold: ^JPH_ContactManifold,
		settings: ^JPH_ContactSettings,
	),

	OnContactPersisted: #type proc "c" (
		userData: rawptr,
		body1: ^JPH_Body,
		body2: ^JPH_Body,
		manifold: ^JPH_ContactManifold,
		settings: ^JPH_ContactSettings,
	),

	OnContactRemoved: #type proc "c" (
		userData: rawptr,
		subShapePair: ^JPH_SubShapeIDPair,
	),
}

JPH_BodyActivationListener_Procs :: struct {
	OnBodyActivated:   #type proc "c" (userData: rawptr, bodyID: JPH_BodyID, bodyUserData: u64),
	OnBodyDeactivated: #type proc "c" (userData: rawptr, bodyID: JPH_BodyID, bodyUserData: u64),
}

JPH_BodyDrawFilter_Procs :: struct {
	ShouldDraw: #type proc "c" (userData: rawptr, body: ^JPH_Body) -> bool,
}

JPH_CharacterContactListener_Procs :: struct {
	OnAdjustBodyVelocity: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		body2: ^JPH_Body,
		ioLinearVelocity: ^JPH_Vec3,
		ioAngularVelocity: ^JPH_Vec3,
	),

	OnContactValidate: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		bodyID2: JPH_BodyID,
		subShapeID2: JPH_SubShapeID,
	) -> bool,

	OnCharacterContactValidate: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		otherCharacter: ^JPH_CharacterVirtual,
		subShapeID2: JPH_SubShapeID,
	) -> bool,

	OnContactAdded: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		bodyID2: JPH_BodyID,
		subShapeID2: JPH_SubShapeID,
		contactPosition: ^JPH_RVec3,
		contactNormal: ^JPH_Vec3,
		ioSettings: ^JPH_CharacterContactSettings,
	),

	OnContactPersisted: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		bodyID2: JPH_BodyID,
		subShapeID2: JPH_SubShapeID,
		contactPosition: ^JPH_RVec3,
		contactNormal: ^JPH_Vec3,
		ioSettings: ^JPH_CharacterContactSettings,
	),

	OnContactRemoved: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		bodyID2: JPH_BodyID,
		subShapeID2: JPH_SubShapeID,
	),

	OnCharacterContactAdded: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		otherCharacter: ^JPH_CharacterVirtual,
		subShapeID2: JPH_SubShapeID,
		contactPosition: ^JPH_RVec3,
		contactNormal: ^JPH_Vec3,
		ioSettings: ^JPH_CharacterContactSettings,
	),

	OnCharacterContactPersisted: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		otherCharacter: ^JPH_CharacterVirtual,
		subShapeID2: JPH_SubShapeID,
		contactPosition: ^JPH_RVec3,
		contactNormal: ^JPH_Vec3,
		ioSettings: ^JPH_CharacterContactSettings,
	),

	OnCharacterContactRemoved: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		otherCharacterID: JPH_CharacterID,
		subShapeID2: JPH_SubShapeID,
	),

	OnContactSolve: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		bodyID2: JPH_BodyID,
		subShapeID2: JPH_SubShapeID,
		contactPosition: ^JPH_RVec3,
		contactNormal: ^JPH_Vec3,
		contactVelocity: ^JPH_Vec3,
		contactMaterial: ^JPH_PhysicsMaterial,
		characterVelocity: ^JPH_Vec3,
		newCharacterVelocity: ^JPH_Vec3,
	),

	OnCharacterContactSolve: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		otherCharacter: ^JPH_CharacterVirtual,
		subShapeID2: JPH_SubShapeID,
		contactPosition: ^JPH_RVec3,
		contactNormal: ^JPH_Vec3,
		contactVelocity: ^JPH_Vec3,
		contactMaterial: ^JPH_PhysicsMaterial,
		characterVelocity: ^JPH_Vec3,
		newCharacterVelocity: ^JPH_Vec3,
	),
}

JPH_CharacterVsCharacterCollision_Procs :: struct {
	CollideCharacter: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		centerOfMassTransform: ^JPH_RMat4,
		collideShapeSettings: ^JPH_CollideShapeSettings,
		baseOffset: ^JPH_RVec3,
	),

	CastCharacter: #type proc "c" (
		userData: rawptr,
		character: ^JPH_CharacterVirtual,
		centerOfMassTransform: ^JPH_RMat4,
		direction: ^JPH_Vec3,
		shapeCastSettings: ^JPH_ShapeCastSettings,
		baseOffset: ^JPH_RVec3,
	),
}

JPH_DebugRenderer_Procs :: struct {
	DrawLine:     #type proc "c" (userData: rawptr, from: ^JPH_RVec3, to: ^JPH_RVec3, color: JPH_Color),
	DrawTriangle: #type proc "c" (userData: rawptr, v1: ^JPH_RVec3, v2: ^JPH_RVec3, v3: ^JPH_RVec3, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow),
	DrawText3D:   #type proc "c" (userData: rawptr, position: ^JPH_RVec3, str: cstring, color: JPH_Color, height: f32),
}

// ============================================================================
// Foreign Functions
// ============================================================================

foreign joltc {

	// --- Init / Shutdown ---

	@(link_name="JPH_Init")
	jph_init :: proc "c" () -> bool ---

	@(link_name="JPH_Shutdown")
	jph_shutdown :: proc "c" () ---

	@(link_name="JPH_SetTraceHandler")
	jph_set_trace_handler :: proc "c" (handler: JPH_TraceFunc) ---

	@(link_name="JPH_SetAssertFailureHandler")
	jph_set_assert_failure_handler :: proc "c" (handler: JPH_AssertFailureFunc) ---

	// --- Struct Free Members ---

	@(link_name="JPH_CollideShapeResult_FreeMembers")
	jph_collide_shape_result_free_members :: proc "c" (result: ^JPH_CollideShapeResult) ---

	@(link_name="JPH_CollisionEstimationResult_FreeMembers")
	jph_collision_estimation_result_free_members :: proc "c" (result: ^JPH_CollisionEstimationResult) ---

	// --- JobSystem ---

	@(link_name="JPH_JobSystemThreadPool_Create")
	jph_job_system_thread_pool_create :: proc "c" (config: ^JobSystemThreadPoolConfig) -> JPH_JobSystem ---

	@(link_name="JPH_JobSystemCallback_Create")
	jph_job_system_callback_create :: proc "c" (config: ^JPH_JobSystemConfig) -> JPH_JobSystem ---

	@(link_name="JPH_JobSystem_Destroy")
	jph_job_system_destroy :: proc "c" (jobSystem: JPH_JobSystem) ---

	// --- TempAllocator ---

	@(link_name="JPH_TempAllocator_Create")
	jph_temp_allocator_create :: proc "c" (size: u32) -> JPH_TempAllocator ---

	@(link_name="JPH_TempAllocatorMalloc_Create")
	jph_temp_allocator_malloc_create :: proc "c" () -> JPH_TempAllocator ---

	@(link_name="JPH_TempAllocator_Destroy")
	jph_temp_allocator_destroy :: proc "c" (allocator: JPH_TempAllocator) ---

	// --- BroadPhaseLayerInterface ---

	@(link_name="JPH_BroadPhaseLayerInterface_Destroy")
	jph_broad_phase_layer_interface_destroy :: proc "c" (bpInterface: JPH_BroadPhaseLayerInterface) ---

	@(link_name="JPH_BroadPhaseLayerInterfaceMask_Create")
	jph_broad_phase_layer_interface_mask_create :: proc "c" (numBroadPhaseLayers: u32) -> JPH_BroadPhaseLayerInterface ---

	@(link_name="JPH_BroadPhaseLayerInterfaceMask_ConfigureLayer")
	jph_broad_phase_layer_interface_mask_configure_layer :: proc "c" (bpInterface: JPH_BroadPhaseLayerInterface, broadPhaseLayer: JPH_BroadPhaseLayer, groupsToInclude: u32, groupsToExclude: u32) ---

	@(link_name="JPH_BroadPhaseLayerInterfaceTable_Create")
	jph_broad_phase_layer_interface_table_create :: proc "c" (numObjectLayers: u32, numBroadPhaseLayers: u32) -> JPH_BroadPhaseLayerInterface ---

	@(link_name="JPH_BroadPhaseLayerInterfaceTable_MapObjectToBroadPhaseLayer")
	jph_broad_phase_layer_interface_table_map_object_to_broad_phase_layer :: proc "c" (bpInterface: JPH_BroadPhaseLayerInterface, objectLayer: JPH_ObjectLayer, broadPhaseLayer: JPH_BroadPhaseLayer) ---

	// --- ObjectLayerPairFilter ---

	@(link_name="JPH_ObjectLayerPairFilter_Destroy")
	jph_object_layer_pair_filter_destroy :: proc "c" (filter: JPH_ObjectLayerPairFilter) ---

	@(link_name="JPH_ObjectLayerPairFilterMask_Create")
	jph_object_layer_pair_filter_mask_create :: proc "c" () -> JPH_ObjectLayerPairFilter ---

	@(link_name="JPH_ObjectLayerPairFilterMask_GetObjectLayer")
	jph_object_layer_pair_filter_mask_get_object_layer :: proc "c" (group: u32, mask: u32) -> JPH_ObjectLayer ---

	@(link_name="JPH_ObjectLayerPairFilterMask_GetGroup")
	jph_object_layer_pair_filter_mask_get_group :: proc "c" (layer: JPH_ObjectLayer) -> u32 ---

	@(link_name="JPH_ObjectLayerPairFilterMask_GetMask")
	jph_object_layer_pair_filter_mask_get_mask :: proc "c" (layer: JPH_ObjectLayer) -> u32 ---

	@(link_name="JPH_ObjectLayerPairFilterTable_Create")
	jph_object_layer_pair_filter_table_create :: proc "c" (numObjectLayers: u32) -> JPH_ObjectLayerPairFilter ---

	@(link_name="JPH_ObjectLayerPairFilterTable_DisableCollision")
	jph_object_layer_pair_filter_table_disable_collision :: proc "c" (objectFilter: JPH_ObjectLayerPairFilter, layer1: JPH_ObjectLayer, layer2: JPH_ObjectLayer) ---

	@(link_name="JPH_ObjectLayerPairFilterTable_EnableCollision")
	jph_object_layer_pair_filter_table_enable_collision :: proc "c" (objectFilter: JPH_ObjectLayerPairFilter, layer1: JPH_ObjectLayer, layer2: JPH_ObjectLayer) ---

	@(link_name="JPH_ObjectLayerPairFilterTable_ShouldCollide")
	jph_object_layer_pair_filter_table_should_collide :: proc "c" (objectFilter: JPH_ObjectLayerPairFilter, layer1: JPH_ObjectLayer, layer2: JPH_ObjectLayer) -> bool ---

	// --- ObjectVsBroadPhaseLayerFilter ---

	@(link_name="JPH_ObjectVsBroadPhaseLayerFilter_Destroy")
	jph_object_vs_broad_phase_layer_filter_destroy :: proc "c" (filter: JPH_ObjectVsBroadPhaseLayerFilter) ---

	@(link_name="JPH_ObjectVsBroadPhaseLayerFilterMask_Create")
	jph_object_vs_broad_phase_layer_filter_mask_create :: proc "c" (broadPhaseLayerInterface: JPH_BroadPhaseLayerInterface) -> JPH_ObjectVsBroadPhaseLayerFilter ---

	@(link_name="JPH_ObjectVsBroadPhaseLayerFilterTable_Create")
	jph_object_vs_broad_phase_layer_filter_table_create :: proc "c" (
		broadPhaseLayerInterface: JPH_BroadPhaseLayerInterface, numBroadPhaseLayers: u32,
		objectLayerPairFilter: JPH_ObjectLayerPairFilter, numObjectLayers: u32,
	) -> JPH_ObjectVsBroadPhaseLayerFilter ---

	// --- DrawSettings ---

	@(link_name="JPH_DrawSettings_InitDefault")
	jph_draw_settings_init_default :: proc "c" (settings: ^JPH_DrawSettings) ---

	// --- PhysicsSystem ---

	@(link_name="JPH_PhysicsSystem_Create")
	jph_physics_system_create :: proc "c" (settings: ^JPH_PhysicsSystemSettings) -> JPH_PhysicsSystem ---

	@(link_name="JPH_PhysicsSystem_Destroy")
	jph_physics_system_destroy :: proc "c" (system: JPH_PhysicsSystem) ---

	@(link_name="JPH_PhysicsSystem_SetPhysicsSettings")
	jph_physics_system_set_physics_settings :: proc "c" (system: JPH_PhysicsSystem, settings: ^JPH_PhysicsSettings) ---

	@(link_name="JPH_PhysicsSystem_GetPhysicsSettings")
	jph_physics_system_get_physics_settings :: proc "c" (system: JPH_PhysicsSystem, result: ^JPH_PhysicsSettings) ---

	@(link_name="JPH_PhysicsSystem_OptimizeBroadPhase")
	jph_physics_system_optimize_broad_phase :: proc "c" (system: JPH_PhysicsSystem) ---

	@(link_name="JPH_PhysicsSystem_Update")
	jph_physics_system_update :: proc "c" (system: JPH_PhysicsSystem, deltaTime: f32, collisionSteps: i32, jobSystem: JPH_JobSystem) -> JPH_PhysicsUpdateError ---

	@(link_name="JPH_PhysicsSystem_Update2")
	jph_physics_system_update2 :: proc "c" (system: JPH_PhysicsSystem, deltaTime: f32, collisionSteps: i32, tempAllocator: JPH_TempAllocator, jobSystem: JPH_JobSystem) -> JPH_PhysicsUpdateError ---

	@(link_name="JPH_PhysicsSystem_GetBodyInterface")
	jph_physics_system_get_body_interface :: proc "c" (system: JPH_PhysicsSystem) -> JPH_BodyInterface ---

	@(link_name="JPH_PhysicsSystem_GetBodyInterfaceNoLock")
	jph_physics_system_get_body_interface_no_lock :: proc "c" (system: JPH_PhysicsSystem) -> JPH_BodyInterface ---

	@(link_name="JPH_PhysicsSystem_GetBodyLockInterface")
	jph_physics_system_get_body_lock_interface :: proc "c" (system: JPH_PhysicsSystem) -> ^JPH_BodyLockInterface ---

	@(link_name="JPH_PhysicsSystem_GetBodyLockInterfaceNoLock")
	jph_physics_system_get_body_lock_interface_no_lock :: proc "c" (system: JPH_PhysicsSystem) -> ^JPH_BodyLockInterface ---

	@(link_name="JPH_PhysicsSystem_GetBroadPhaseQuery")
	jph_physics_system_get_broad_phase_query :: proc "c" (system: JPH_PhysicsSystem) -> JPH_BroadPhaseQuery ---

	@(link_name="JPH_PhysicsSystem_GetNarrowPhaseQuery")
	jph_physics_system_get_narrow_phase_query :: proc "c" (system: JPH_PhysicsSystem) -> JPH_NarrowPhaseQuery ---

	@(link_name="JPH_PhysicsSystem_GetNarrowPhaseQueryNoLock")
	jph_physics_system_get_narrow_phase_query_no_lock :: proc "c" (system: JPH_PhysicsSystem) -> JPH_NarrowPhaseQuery ---

	@(link_name="JPH_PhysicsSystem_SetContactListener")
	jph_physics_system_set_contact_listener :: proc "c" (system: JPH_PhysicsSystem, listener: JPH_ContactListener) ---

	@(link_name="JPH_PhysicsSystem_SetBodyActivationListener")
	jph_physics_system_set_body_activation_listener :: proc "c" (system: JPH_PhysicsSystem, listener: JPH_BodyActivationListener) ---

	@(link_name="JPH_PhysicsSystem_SetSimShapeFilter")
	jph_physics_system_set_sim_shape_filter :: proc "c" (system: JPH_PhysicsSystem, filter: JPH_SimShapeFilter) ---

	@(link_name="JPH_PhysicsSystem_WereBodiesInContact")
	jph_physics_system_were_bodies_in_contact :: proc "c" (system: JPH_PhysicsSystem, body1: JPH_BodyID, body2: JPH_BodyID) -> bool ---

	@(link_name="JPH_PhysicsSystem_GetNumBodies")
	jph_physics_system_get_num_bodies :: proc "c" (system: JPH_PhysicsSystem) -> u32 ---

	@(link_name="JPH_PhysicsSystem_GetNumActiveBodies")
	jph_physics_system_get_num_active_bodies :: proc "c" (system: JPH_PhysicsSystem, type: JPH_BodyType) -> u32 ---

	@(link_name="JPH_PhysicsSystem_GetMaxBodies")
	jph_physics_system_get_max_bodies :: proc "c" (system: JPH_PhysicsSystem) -> u32 ---

	@(link_name="JPH_PhysicsSystem_GetNumConstraints")
	jph_physics_system_get_num_constraints :: proc "c" (system: JPH_PhysicsSystem) -> u32 ---

	@(link_name="JPH_PhysicsSystem_SetGravity")
	jph_physics_system_set_gravity :: proc "c" (system: JPH_PhysicsSystem, value: ^JPH_Vec3) ---

	@(link_name="JPH_PhysicsSystem_GetGravity")
	jph_physics_system_get_gravity :: proc "c" (system: JPH_PhysicsSystem, result: ^JPH_Vec3) ---

	@(link_name="JPH_PhysicsSystem_AddConstraint")
	jph_physics_system_add_constraint :: proc "c" (system: JPH_PhysicsSystem, constraint: JPH_Constraint) ---

	@(link_name="JPH_PhysicsSystem_RemoveConstraint")
	jph_physics_system_remove_constraint :: proc "c" (system: JPH_PhysicsSystem, constraint: JPH_Constraint) ---

	@(link_name="JPH_PhysicsSystem_AddConstraints")
	jph_physics_system_add_constraints :: proc "c" (system: JPH_PhysicsSystem, constraints: ^JPH_Constraint, count: u32) ---

	@(link_name="JPH_PhysicsSystem_RemoveConstraints")
	jph_physics_system_remove_constraints :: proc "c" (system: JPH_PhysicsSystem, constraints: ^JPH_Constraint, count: u32) ---

	@(link_name="JPH_PhysicsSystem_AddStepListener")
	jph_physics_system_add_step_listener :: proc "c" (system: JPH_PhysicsSystem, listener: JPH_PhysicsStepListener) ---

	@(link_name="JPH_PhysicsSystem_RemoveStepListener")
	jph_physics_system_remove_step_listener :: proc "c" (system: JPH_PhysicsSystem, listener: JPH_PhysicsStepListener) ---

	@(link_name="JPH_PhysicsSystem_GetBodies")
	jph_physics_system_get_bodies :: proc "c" (system: JPH_PhysicsSystem, ids: ^JPH_BodyID, count: u32) ---

	@(link_name="JPH_PhysicsSystem_GetActiveBodies")
	jph_physics_system_get_active_bodies :: proc "c" (system: JPH_PhysicsSystem, type: JPH_BodyType, ids: ^JPH_BodyID, count: u32) ---

	@(link_name="JPH_PhysicsSystem_GetActiveBodiesUnsafe")
	jph_physics_system_get_active_bodies_unsafe :: proc "c" (system: JPH_PhysicsSystem, type: JPH_BodyType) -> ^JPH_BodyID ---

	@(link_name="JPH_PhysicsSystem_GetConstraints")
	jph_physics_system_get_constraints :: proc "c" (system: JPH_PhysicsSystem, constraints: ^JPH_Constraint, count: u32) ---

	@(link_name="JPH_PhysicsSystem_ActivateBodiesInAABox")
	jph_physics_system_activate_bodies_in_aa_box :: proc "c" (system: JPH_PhysicsSystem, box: ^JPH_AABox, layer: JPH_ObjectLayer) ---

	@(link_name="JPH_PhysicsSystem_DrawBodies")
	jph_physics_system_draw_bodies :: proc "c" (system: JPH_PhysicsSystem, settings: ^JPH_DrawSettings, renderer: JPH_DebugRenderer, bodyFilter: JPH_BodyDrawFilter) ---

	@(link_name="JPH_PhysicsSystem_DrawConstraints")
	jph_physics_system_draw_constraints :: proc "c" (system: JPH_PhysicsSystem, renderer: JPH_DebugRenderer) ---

	@(link_name="JPH_PhysicsSystem_DrawConstraintLimits")
	jph_physics_system_draw_constraint_limits :: proc "c" (system: JPH_PhysicsSystem, renderer: JPH_DebugRenderer) ---

	@(link_name="JPH_PhysicsSystem_DrawConstraintReferenceFrame")
	jph_physics_system_draw_constraint_reference_frame :: proc "c" (system: JPH_PhysicsSystem, renderer: JPH_DebugRenderer) ---

	@(link_name="JPH_PhysicsSystem_GetBodyPtr")
	jph_physics_system_get_body_ptr :: proc "c" (system: JPH_PhysicsSystem, bodyID: JPH_BodyID) -> ^JPH_Body ---

	// --- PhysicsStepListener ---

	@(link_name="JPH_PhysicsStepListener_SetProcs")
	jph_physics_step_listener_set_procs :: proc "c" (procs: ^JPH_PhysicsStepListener_Procs) ---

	@(link_name="JPH_PhysicsStepListener_Create")
	jph_physics_step_listener_create :: proc "c" (userData: rawptr) -> JPH_PhysicsStepListener ---

	@(link_name="JPH_PhysicsStepListener_Destroy")
	jph_physics_step_listener_destroy :: proc "c" (listener: JPH_PhysicsStepListener) ---

	// --- Math ---

	@(link_name="JPH_Math_Sin")
	jph_math_sin :: proc "c" (value: f32) -> f32 ---

	@(link_name="JPH_Math_Cos")
	jph_math_cos :: proc "c" (value: f32) -> f32 ---

	// Quat
	@(link_name="JPH_Quat_FromTo")
	jph_quat_from_to :: proc "c" (from: ^JPH_Vec3, to: ^JPH_Vec3, quat: ^JPH_Quat) ---

	@(link_name="JPH_Quat_GetAxisAngle")
	jph_quat_get_axis_angle :: proc "c" (quat: ^JPH_Quat, outAxis: ^JPH_Vec3, outAngle: ^f32) ---

	@(link_name="JPH_Quat_GetEulerAngles")
	jph_quat_get_euler_angles :: proc "c" (quat: ^JPH_Quat, result: ^JPH_Vec3) ---

	@(link_name="JPH_Quat_RotateAxisX")
	jph_quat_rotate_axis_x :: proc "c" (quat: ^JPH_Quat, result: ^JPH_Vec3) ---

	@(link_name="JPH_Quat_RotateAxisY")
	jph_quat_rotate_axis_y :: proc "c" (quat: ^JPH_Quat, result: ^JPH_Vec3) ---

	@(link_name="JPH_Quat_RotateAxisZ")
	jph_quat_rotate_axis_z :: proc "c" (quat: ^JPH_Quat, result: ^JPH_Vec3) ---

	@(link_name="JPH_Quat_Inversed")
	jph_quat_inversed :: proc "c" (quat: ^JPH_Quat, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_GetPerpendicular")
	jph_quat_get_perpendicular :: proc "c" (quat: ^JPH_Quat, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_GetRotationAngle")
	jph_quat_get_rotation_angle :: proc "c" (quat: ^JPH_Quat, axis: ^JPH_Vec3) -> f32 ---

	@(link_name="JPH_Quat_FromEulerAngles")
	jph_quat_from_euler_angles :: proc "c" (angles: ^JPH_Vec3, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_Add")
	jph_quat_add :: proc "c" (q1: ^JPH_Quat, q2: ^JPH_Quat, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_Subtract")
	jph_quat_subtract :: proc "c" (q1: ^JPH_Quat, q2: ^JPH_Quat, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_Multiply")
	jph_quat_multiply :: proc "c" (q1: ^JPH_Quat, q2: ^JPH_Quat, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_MultiplyScalar")
	jph_quat_multiply_scalar :: proc "c" (q: ^JPH_Quat, scalar: f32, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_DivideScalar")
	jph_quat_divide_scalar :: proc "c" (q: ^JPH_Quat, scalar: f32, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_Dot")
	jph_quat_dot :: proc "c" (q1: ^JPH_Quat, q2: ^JPH_Quat, result: ^f32) ---

	@(link_name="JPH_Quat_Conjugated")
	jph_quat_conjugated :: proc "c" (quat: ^JPH_Quat, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_GetTwist")
	jph_quat_get_twist :: proc "c" (quat: ^JPH_Quat, axis: ^JPH_Vec3, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_GetSwingTwist")
	jph_quat_get_swing_twist :: proc "c" (quat: ^JPH_Quat, outSwing: ^JPH_Quat, outTwist: ^JPH_Quat) ---

	@(link_name="JPH_Quat_Lerp")
	jph_quat_lerp :: proc "c" (from: ^JPH_Quat, to: ^JPH_Quat, fraction: f32, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_Slerp")
	jph_quat_slerp :: proc "c" (from: ^JPH_Quat, to: ^JPH_Quat, fraction: f32, result: ^JPH_Quat) ---

	@(link_name="JPH_Quat_Rotate")
	jph_quat_rotate :: proc "c" (quat: ^JPH_Quat, vec: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Quat_InverseRotate")
	jph_quat_inverse_rotate :: proc "c" (quat: ^JPH_Quat, vec: ^JPH_Vec3, result: ^JPH_Vec3) ---

	// Vec3
	@(link_name="JPH_Vec3_AxisX")
	jph_vec3_axis_x :: proc "c" (result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_AxisY")
	jph_vec3_axis_y :: proc "c" (result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_AxisZ")
	jph_vec3_axis_z :: proc "c" (result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_IsClose")
	jph_vec3_is_close :: proc "c" (v1: ^JPH_Vec3, v2: ^JPH_Vec3, maxDistSq: f32) -> bool ---

	@(link_name="JPH_Vec3_IsNearZero")
	jph_vec3_is_near_zero :: proc "c" (v: ^JPH_Vec3, maxDistSq: f32) -> bool ---

	@(link_name="JPH_Vec3_IsNormalized")
	jph_vec3_is_normalized :: proc "c" (v: ^JPH_Vec3, tolerance: f32) -> bool ---

	@(link_name="JPH_Vec3_IsNaN")
	jph_vec3_is_nan :: proc "c" (v: ^JPH_Vec3) -> bool ---

	@(link_name="JPH_Vec3_Negate")
	jph_vec3_negate :: proc "c" (v: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_Normalized")
	jph_vec3_normalized :: proc "c" (v: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_Cross")
	jph_vec3_cross :: proc "c" (v1: ^JPH_Vec3, v2: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_Abs")
	jph_vec3_abs :: proc "c" (v: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_Length")
	jph_vec3_length :: proc "c" (v: ^JPH_Vec3) -> f32 ---

	@(link_name="JPH_Vec3_LengthSquared")
	jph_vec3_length_squared :: proc "c" (v: ^JPH_Vec3) -> f32 ---

	@(link_name="JPH_Vec3_DotProduct")
	jph_vec3_dot_product :: proc "c" (v1: ^JPH_Vec3, v2: ^JPH_Vec3, result: ^f32) ---

	@(link_name="JPH_Vec3_Normalize")
	jph_vec3_normalize :: proc "c" (v: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_Add")
	jph_vec3_add :: proc "c" (v1: ^JPH_Vec3, v2: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_Subtract")
	jph_vec3_subtract :: proc "c" (v1: ^JPH_Vec3, v2: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_Multiply")
	jph_vec3_multiply :: proc "c" (v1: ^JPH_Vec3, v2: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_MultiplyScalar")
	jph_vec3_multiply_scalar :: proc "c" (v: ^JPH_Vec3, scalar: f32, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_MultiplyMatrix")
	jph_vec3_multiply_matrix :: proc "c" (left: ^JPH_Mat4, right: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_Divide")
	jph_vec3_divide :: proc "c" (v1: ^JPH_Vec3, v2: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_DivideScalar")
	jph_vec3_divide_scalar :: proc "c" (v: ^JPH_Vec3, scalar: f32, result: ^JPH_Vec3) ---

	@(link_name="JPH_Vec3_GetNormalizedPerpendicular")
	jph_vec3_get_normalized_perpendicular :: proc "c" (v: ^JPH_Vec3, result: ^JPH_Vec3) ---

	// Mat4
	@(link_name="JPH_Mat4_Add")
	jph_mat4_add :: proc "c" (m1: ^JPH_Mat4, m2: ^JPH_Mat4, result: ^JPH_Mat4) ---

	@(link_name="JPH_Mat4_Subtract")
	jph_mat4_subtract :: proc "c" (m1: ^JPH_Mat4, m2: ^JPH_Mat4, result: ^JPH_Mat4) ---

	@(link_name="JPH_Mat4_Multiply")
	jph_mat4_multiply :: proc "c" (m1: ^JPH_Mat4, m2: ^JPH_Mat4, result: ^JPH_Mat4) ---

	@(link_name="JPH_Mat4_MultiplyScalar")
	jph_mat4_multiply_scalar :: proc "c" (m: ^JPH_Mat4, scalar: f32, result: ^JPH_Mat4) ---

	@(link_name="JPH_Mat4_Zero")
	jph_mat4_zero :: proc "c" (result: ^JPH_Mat4) ---

	@(link_name="JPH_Mat4_Identity")
	jph_mat4_identity :: proc "c" (result: ^JPH_Mat4) ---

	@(link_name="JPH_Mat4_Rotation")
	jph_mat4_rotation :: proc "c" (result: ^JPH_Mat4, rotation: ^JPH_Quat) ---

	@(link_name="JPH_Mat4_Rotation2")
	jph_mat4_rotation2 :: proc "c" (result: ^JPH_Mat4, axis: ^JPH_Vec3, angle: f32) ---

	@(link_name="JPH_Mat4_Translation")
	jph_mat4_translation :: proc "c" (result: ^JPH_Mat4, translation: ^JPH_Vec3) ---

	@(link_name="JPH_Mat4_RotationTranslation")
	jph_mat4_rotation_translation :: proc "c" (result: ^JPH_Mat4, rotation: ^JPH_Quat, translation: ^JPH_Vec3) ---

	@(link_name="JPH_Mat4_InverseRotationTranslation")
	jph_mat4_inverse_rotation_translation :: proc "c" (result: ^JPH_Mat4, rotation: ^JPH_Quat, translation: ^JPH_Vec3) ---

	@(link_name="JPH_Mat4_Scale")
	jph_mat4_scale :: proc "c" (result: ^JPH_Mat4, scale: ^JPH_Vec3) ---

	@(link_name="JPH_Mat4_Transposed")
	jph_mat4_transposed :: proc "c" (m: ^JPH_Mat4, result: ^JPH_Mat4) ---

	@(link_name="JPH_Mat4_Inversed")
	jph_mat4_inversed :: proc "c" (mtx: ^JPH_Mat4, result: ^JPH_Mat4) ---

	@(link_name="JPH_Mat4_GetAxisX")
	jph_mat4_get_axis_x :: proc "c" (mtx: ^JPH_Mat4, result: ^JPH_Vec3) ---

	@(link_name="JPH_Mat4_GetAxisY")
	jph_mat4_get_axis_y :: proc "c" (mtx: ^JPH_Mat4, result: ^JPH_Vec3) ---

	@(link_name="JPH_Mat4_GetAxisZ")
	jph_mat4_get_axis_z :: proc "c" (mtx: ^JPH_Mat4, result: ^JPH_Vec3) ---

	@(link_name="JPH_Mat4_GetTranslation")
	jph_mat4_get_translation :: proc "c" (mtx: ^JPH_Mat4, result: ^JPH_Vec3) ---

	@(link_name="JPH_Mat4_GetQuaternion")
	jph_mat4_get_quaternion :: proc "c" (mtx: ^JPH_Mat4, result: ^JPH_Quat) ---

	// RMat4 (only when JPH_DOUBLE_PRECISION)
	when JPH_DOUBLE_PRECISION {
		@(link_name="JPH_RMat4_Zero")
		jph_rmat4_zero :: proc "c" (result: ^JPH_RMat4) ---

		@(link_name="JPH_RMat4_Identity")
		jph_rmat4_identity :: proc "c" (result: ^JPH_RMat4) ---

		@(link_name="JPH_RMat4_Rotation")
		jph_rmat4_rotation :: proc "c" (result: ^JPH_RMat4, rotation: ^JPH_Quat) ---

		@(link_name="JPH_RMat4_Translation")
		jph_rmat4_translation :: proc "c" (result: ^JPH_RMat4, translation: ^JPH_RVec3) ---

		@(link_name="JPH_RMat4_RotationTranslation")
		jph_rmat4_rotation_translation :: proc "c" (result: ^JPH_RMat4, rotation: ^JPH_Quat, translation: ^JPH_RVec3) ---

		@(link_name="JPH_RMat4_InverseRotationTranslation")
		jph_rmat4_inverse_rotation_translation :: proc "c" (result: ^JPH_RMat4, rotation: ^JPH_Quat, translation: ^JPH_RVec3) ---

		@(link_name="JPH_RMat4_Scale")
		jph_rmat4_scale :: proc "c" (result: ^JPH_RMat4, scale: ^JPH_Vec3) ---

		@(link_name="JPH_RMat4_Inversed")
		jph_rmat4_inversed :: proc "c" (m: ^JPH_RMat4, result: ^JPH_RMat4) ---
	}


	// --- PhysicsMaterial ---

	@(link_name="JPH_PhysicsMaterial_Create")
	jph_physics_material_create :: proc "c" (name: cstring, color: u32) -> JPH_PhysicsMaterial ---

	@(link_name="JPH_PhysicsMaterial_Destroy")
	jph_physics_material_destroy :: proc "c" (material: JPH_PhysicsMaterial) ---

	@(link_name="JPH_PhysicsMaterial_GetDebugName")
	jph_physics_material_get_debug_name :: proc "c" (material: JPH_PhysicsMaterial) -> cstring ---

	@(link_name="JPH_PhysicsMaterial_GetDebugColor")
	jph_physics_material_get_debug_color :: proc "c" (material: JPH_PhysicsMaterial) -> u32 ---

	// --- GroupFilter / GroupFilterTable ---

	@(link_name="JPH_GroupFilter_Destroy")
	jph_group_filter_destroy :: proc "c" (groupFilter: JPH_GroupFilter) ---

	@(link_name="JPH_GroupFilter_CanCollide")
	jph_group_filter_can_collide :: proc "c" (groupFilter: JPH_GroupFilter, group1: ^JPH_CollisionGroup, group2: ^JPH_CollisionGroup) -> bool ---

	@(link_name="JPH_GroupFilterTable_Create")
	jph_group_filter_table_create :: proc "c" (numSubGroups: u32) -> JPH_GroupFilterTable ---

	@(link_name="JPH_GroupFilterTable_DisableCollision")
	jph_group_filter_table_disable_collision :: proc "c" (table: JPH_GroupFilterTable, subGroup1: JPH_CollisionSubGroupID, subGroup2: JPH_CollisionSubGroupID) ---

	@(link_name="JPH_GroupFilterTable_EnableCollision")
	jph_group_filter_table_enable_collision :: proc "c" (table: JPH_GroupFilterTable, subGroup1: JPH_CollisionSubGroupID, subGroup2: JPH_CollisionSubGroupID) ---

	@(link_name="JPH_GroupFilterTable_IsCollisionEnabled")
	jph_group_filter_table_is_collision_enabled :: proc "c" (table: JPH_GroupFilterTable, subGroup1: JPH_CollisionSubGroupID, subGroup2: JPH_CollisionSubGroupID) -> bool ---

	// --- ShapeSettings (base) ---

	@(link_name="JPH_ShapeSettings_Destroy")
	jph_shape_settings_destroy :: proc "c" (settings: JPH_ShapeSettings) ---

	@(link_name="JPH_ShapeSettings_GetUserData")
	jph_shape_settings_get_user_data :: proc "c" (settings: JPH_ShapeSettings) -> u64 ---

	@(link_name="JPH_ShapeSettings_SetUserData")
	jph_shape_settings_set_user_data :: proc "c" (settings: JPH_ShapeSettings, userData: u64) ---

	// --- Shape (base) ---

	@(link_name="JPH_Shape_Draw")
	jph_shape_draw :: proc "c" (shape: JPH_Shape, renderer: JPH_DebugRenderer, centerOfMassTransform: ^JPH_RMat4, scale: ^JPH_Vec3, color: JPH_Color, useMaterialColors: bool, drawWireframe: bool) ---

	@(link_name="JPH_Shape_Destroy")
	jph_shape_destroy :: proc "c" (shape: JPH_Shape) ---

	@(link_name="JPH_Shape_GetType")
	jph_shape_get_type :: proc "c" (shape: JPH_Shape) -> JPH_ShapeType ---

	@(link_name="JPH_Shape_GetSubType")
	jph_shape_get_sub_type :: proc "c" (shape: JPH_Shape) -> JPH_ShapeSubType ---

	@(link_name="JPH_Shape_GetUserData")
	jph_shape_get_user_data :: proc "c" (shape: JPH_Shape) -> u64 ---

	@(link_name="JPH_Shape_SetUserData")
	jph_shape_set_user_data :: proc "c" (shape: JPH_Shape, userData: u64) ---

	@(link_name="JPH_Shape_MustBeStatic")
	jph_shape_must_be_static :: proc "c" (shape: JPH_Shape) -> bool ---

	@(link_name="JPH_Shape_GetCenterOfMass")
	jph_shape_get_center_of_mass :: proc "c" (shape: JPH_Shape, result: ^JPH_Vec3) ---

	@(link_name="JPH_Shape_GetLocalBounds")
	jph_shape_get_local_bounds :: proc "c" (shape: JPH_Shape, result: ^JPH_AABox) ---

	@(link_name="JPH_Shape_GetSubShapeIDBitsRecursive")
	jph_shape_get_sub_shape_id_bits_recursive :: proc "c" (shape: JPH_Shape) -> u32 ---

	@(link_name="JPH_Shape_GetWorldSpaceBounds")
	jph_shape_get_world_space_bounds :: proc "c" (shape: JPH_Shape, centerOfMassTransform: ^JPH_RMat4, scale: ^JPH_Vec3, result: ^JPH_AABox) ---

	@(link_name="JPH_Shape_GetInnerRadius")
	jph_shape_get_inner_radius :: proc "c" (shape: JPH_Shape) -> f32 ---

	@(link_name="JPH_Shape_GetMassProperties")
	jph_shape_get_mass_properties :: proc "c" (shape: JPH_Shape, result: ^JPH_MassProperties) ---

	@(link_name="JPH_Shape_GetLeafShape")
	jph_shape_get_leaf_shape :: proc "c" (shape: JPH_Shape, subShapeID: JPH_SubShapeID, remainder: ^JPH_SubShapeID) -> JPH_Shape ---

	@(link_name="JPH_Shape_GetMaterial")
	jph_shape_get_material :: proc "c" (shape: JPH_Shape, subShapeID: JPH_SubShapeID) -> JPH_PhysicsMaterial ---

	@(link_name="JPH_Shape_GetSurfaceNormal")
	jph_shape_get_surface_normal :: proc "c" (shape: JPH_Shape, subShapeID: JPH_SubShapeID, localPosition: ^JPH_Vec3, normal: ^JPH_Vec3) ---

	@(link_name="JPH_Shape_GetSupportingFace")
	jph_shape_get_supporting_face :: proc "c" (shape: JPH_Shape, subShapeID: JPH_SubShapeID, direction: ^JPH_Vec3, scale: ^JPH_Vec3, centerOfMassTransform: ^JPH_Mat4, outVertices: ^JPH_SupportingFace) ---

	@(link_name="JPH_Shape_GetVolume")
	jph_shape_get_volume :: proc "c" (shape: JPH_Shape) -> f32 ---

	@(link_name="JPH_Shape_IsValidScale")
	jph_shape_is_valid_scale :: proc "c" (shape: JPH_Shape, scale: ^JPH_Vec3) -> bool ---

	@(link_name="JPH_Shape_MakeScaleValid")
	jph_shape_make_scale_valid :: proc "c" (shape: JPH_Shape, scale: ^JPH_Vec3, result: ^JPH_Vec3) ---

	@(link_name="JPH_Shape_ScaleShape")
	jph_shape_scale_shape :: proc "c" (shape: JPH_Shape, scale: ^JPH_Vec3) -> JPH_Shape ---

	@(link_name="JPH_Shape_CastRay")
	jph_shape_cast_ray :: proc "c" (shape: JPH_Shape, origin: ^JPH_Vec3, direction: ^JPH_Vec3, hit: ^JPH_RayCastResult) -> bool ---

	@(link_name="JPH_Shape_CastRay2")
	jph_shape_cast_ray2 :: proc "c" (shape: JPH_Shape, origin: ^JPH_Vec3, direction: ^JPH_Vec3, rayCastSettings: ^JPH_RayCastSettings, collectorType: JPH_CollisionCollectorType, callback: JPH_CastRayResultCallback, userData: rawptr, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_Shape_CollidePoint")
	jph_shape_collide_point :: proc "c" (shape: JPH_Shape, point: ^JPH_Vec3, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_Shape_CollidePoint2")
	jph_shape_collide_point2 :: proc "c" (shape: JPH_Shape, point: ^JPH_Vec3, collectorType: JPH_CollisionCollectorType, callback: JPH_CollidePointResultCallback, userData: rawptr, shapeFilter: JPH_ShapeFilter) -> bool ---

	// --- ConvexShape ---

	@(link_name="JPH_ConvexShapeSettings_GetDensity")
	jph_convex_shape_settings_get_density :: proc "c" (shape: JPH_ConvexShapeSettings) -> f32 ---

	@(link_name="JPH_ConvexShapeSettings_SetDensity")
	jph_convex_shape_settings_set_density :: proc "c" (shape: JPH_ConvexShapeSettings, value: f32) ---

	@(link_name="JPH_ConvexShape_GetDensity")
	jph_convex_shape_get_density :: proc "c" (shape: JPH_ConvexShape) -> f32 ---

	@(link_name="JPH_ConvexShape_SetDensity")
	jph_convex_shape_set_density :: proc "c" (shape: JPH_ConvexShape, inDensity: f32) ---

	// --- BoxShape ---

	@(link_name="JPH_BoxShapeSettings_Create")
	jph_box_shape_settings_create :: proc "c" (halfExtent: ^JPH_Vec3, convexRadius: f32) -> JPH_BoxShapeSettings ---

	@(link_name="JPH_BoxShapeSettings_CreateShape")
	jph_box_shape_settings_create_shape :: proc "c" (settings: JPH_BoxShapeSettings) -> JPH_BoxShape ---

	@(link_name="JPH_BoxShape_Create")
	jph_box_shape_create :: proc "c" (halfExtent: ^JPH_Vec3, convexRadius: f32) -> JPH_BoxShape ---

	@(link_name="JPH_BoxShape_GetHalfExtent")
	jph_box_shape_get_half_extent :: proc "c" (shape: JPH_BoxShape, halfExtent: ^JPH_Vec3) ---

	@(link_name="JPH_BoxShape_GetConvexRadius")
	jph_box_shape_get_convex_radius :: proc "c" (shape: JPH_BoxShape) -> f32 ---

	// --- SphereShape ---

	@(link_name="JPH_SphereShapeSettings_Create")
	jph_sphere_shape_settings_create :: proc "c" (radius: f32) -> JPH_SphereShapeSettings ---

	@(link_name="JPH_SphereShapeSettings_CreateShape")
	jph_sphere_shape_settings_create_shape :: proc "c" (settings: JPH_SphereShapeSettings) -> JPH_SphereShape ---

	@(link_name="JPH_SphereShapeSettings_GetRadius")
	jph_sphere_shape_settings_get_radius :: proc "c" (settings: JPH_SphereShapeSettings) -> f32 ---

	@(link_name="JPH_SphereShapeSettings_SetRadius")
	jph_sphere_shape_settings_set_radius :: proc "c" (settings: JPH_SphereShapeSettings, radius: f32) ---

	@(link_name="JPH_SphereShape_Create")
	jph_sphere_shape_create :: proc "c" (radius: f32) -> JPH_SphereShape ---

	@(link_name="JPH_SphereShape_GetRadius")
	jph_sphere_shape_get_radius :: proc "c" (shape: JPH_SphereShape) -> f32 ---

	// --- PlaneShape ---

	@(link_name="JPH_PlaneShapeSettings_Create")
	jph_plane_shape_settings_create :: proc "c" (plane: ^JPH_Plane, material: JPH_PhysicsMaterial, halfExtent: f32) -> JPH_PlaneShapeSettings ---

	@(link_name="JPH_PlaneShapeSettings_CreateShape")
	jph_plane_shape_settings_create_shape :: proc "c" (settings: JPH_PlaneShapeSettings) -> JPH_PlaneShape ---

	@(link_name="JPH_PlaneShape_Create")
	jph_plane_shape_create :: proc "c" (plane: ^JPH_Plane, material: JPH_PhysicsMaterial, halfExtent: f32) -> JPH_PlaneShape ---

	@(link_name="JPH_PlaneShape_GetPlane")
	jph_plane_shape_get_plane :: proc "c" (shape: JPH_PlaneShape, result: ^JPH_Plane) ---

	@(link_name="JPH_PlaneShape_GetHalfExtent")
	jph_plane_shape_get_half_extent :: proc "c" (shape: JPH_PlaneShape) -> f32 ---

	// --- TriangleShape ---

	@(link_name="JPH_TriangleShapeSettings_Create")
	jph_triangle_shape_settings_create :: proc "c" (v1: ^JPH_Vec3, v2: ^JPH_Vec3, v3: ^JPH_Vec3, convexRadius: f32) -> JPH_TriangleShapeSettings ---

	@(link_name="JPH_TriangleShapeSettings_CreateShape")
	jph_triangle_shape_settings_create_shape :: proc "c" (settings: JPH_TriangleShapeSettings) -> JPH_TriangleShape ---

	@(link_name="JPH_TriangleShape_Create")
	jph_triangle_shape_create :: proc "c" (v1: ^JPH_Vec3, v2: ^JPH_Vec3, v3: ^JPH_Vec3, convexRadius: f32) -> JPH_TriangleShape ---

	@(link_name="JPH_TriangleShape_GetConvexRadius")
	jph_triangle_shape_get_convex_radius :: proc "c" (shape: JPH_TriangleShape) -> f32 ---

	@(link_name="JPH_TriangleShape_GetVertex1")
	jph_triangle_shape_get_vertex1 :: proc "c" (shape: JPH_TriangleShape, result: ^JPH_Vec3) ---

	@(link_name="JPH_TriangleShape_GetVertex2")
	jph_triangle_shape_get_vertex2 :: proc "c" (shape: JPH_TriangleShape, result: ^JPH_Vec3) ---

	@(link_name="JPH_TriangleShape_GetVertex3")
	jph_triangle_shape_get_vertex3 :: proc "c" (shape: JPH_TriangleShape, result: ^JPH_Vec3) ---

	// --- CapsuleShape ---

	@(link_name="JPH_CapsuleShapeSettings_Create")
	jph_capsule_shape_settings_create :: proc "c" (halfHeightOfCylinder: f32, radius: f32) -> JPH_CapsuleShapeSettings ---

	@(link_name="JPH_CapsuleShapeSettings_CreateShape")
	jph_capsule_shape_settings_create_shape :: proc "c" (settings: JPH_CapsuleShapeSettings) -> JPH_CapsuleShape ---

	@(link_name="JPH_CapsuleShape_Create")
	jph_capsule_shape_create :: proc "c" (halfHeightOfCylinder: f32, radius: f32) -> JPH_CapsuleShape ---

	@(link_name="JPH_CapsuleShape_GetRadius")
	jph_capsule_shape_get_radius :: proc "c" (shape: JPH_CapsuleShape) -> f32 ---

	@(link_name="JPH_CapsuleShape_GetHalfHeightOfCylinder")
	jph_capsule_shape_get_half_height_of_cylinder :: proc "c" (shape: JPH_CapsuleShape) -> f32 ---

	// --- CylinderShape ---

	@(link_name="JPH_CylinderShapeSettings_Create")
	jph_cylinder_shape_settings_create :: proc "c" (halfHeight: f32, radius: f32, convexRadius: f32) -> JPH_CylinderShapeSettings ---

	@(link_name="JPH_CylinderShapeSettings_CreateShape")
	jph_cylinder_shape_settings_create_shape :: proc "c" (settings: JPH_CylinderShapeSettings) -> JPH_CylinderShape ---

	@(link_name="JPH_CylinderShape_Create")
	jph_cylinder_shape_create :: proc "c" (halfHeight: f32, radius: f32) -> JPH_CylinderShape ---

	@(link_name="JPH_CylinderShape_GetRadius")
	jph_cylinder_shape_get_radius :: proc "c" (shape: JPH_CylinderShape) -> f32 ---

	@(link_name="JPH_CylinderShape_GetHalfHeight")
	jph_cylinder_shape_get_half_height :: proc "c" (shape: JPH_CylinderShape) -> f32 ---

	// --- TaperedCylinderShape ---

	@(link_name="JPH_TaperedCylinderShapeSettings_Create")
	jph_tapered_cylinder_shape_settings_create :: proc "c" (halfHeightOfTaperedCylinder: f32, topRadius: f32, bottomRadius: f32, convexRadius: f32, material: JPH_PhysicsMaterial) -> JPH_TaperedCylinderShapeSettings ---

	@(link_name="JPH_TaperedCylinderShapeSettings_CreateShape")
	jph_tapered_cylinder_shape_settings_create_shape :: proc "c" (settings: JPH_TaperedCylinderShapeSettings) -> JPH_TaperedCylinderShape ---

	@(link_name="JPH_TaperedCylinderShape_GetTopRadius")
	jph_tapered_cylinder_shape_get_top_radius :: proc "c" (shape: JPH_TaperedCylinderShape) -> f32 ---

	@(link_name="JPH_TaperedCylinderShape_GetBottomRadius")
	jph_tapered_cylinder_shape_get_bottom_radius :: proc "c" (shape: JPH_TaperedCylinderShape) -> f32 ---

	@(link_name="JPH_TaperedCylinderShape_GetConvexRadius")
	jph_tapered_cylinder_shape_get_convex_radius :: proc "c" (shape: JPH_TaperedCylinderShape) -> f32 ---

	@(link_name="JPH_TaperedCylinderShape_GetHalfHeight")
	jph_tapered_cylinder_shape_get_half_height :: proc "c" (shape: JPH_TaperedCylinderShape) -> f32 ---

	// --- ConvexHullShape ---

	@(link_name="JPH_ConvexHullShapeSettings_Create")
	jph_convex_hull_shape_settings_create :: proc "c" (points: ^JPH_Vec3, pointsCount: u32, maxConvexRadius: f32) -> JPH_ConvexHullShapeSettings ---

	@(link_name="JPH_ConvexHullShapeSettings_CreateShape")
	jph_convex_hull_shape_settings_create_shape :: proc "c" (settings: JPH_ConvexHullShapeSettings) -> JPH_ConvexHullShape ---

	@(link_name="JPH_ConvexHullShape_GetNumPoints")
	jph_convex_hull_shape_get_num_points :: proc "c" (shape: JPH_ConvexHullShape) -> u32 ---

	@(link_name="JPH_ConvexHullShape_GetPoint")
	jph_convex_hull_shape_get_point :: proc "c" (shape: JPH_ConvexHullShape, index: u32, result: ^JPH_Vec3) ---

	@(link_name="JPH_ConvexHullShape_GetNumFaces")
	jph_convex_hull_shape_get_num_faces :: proc "c" (shape: JPH_ConvexHullShape) -> u32 ---

	@(link_name="JPH_ConvexHullShape_GetNumVerticesInFace")
	jph_convex_hull_shape_get_num_vertices_in_face :: proc "c" (shape: JPH_ConvexHullShape, faceIndex: u32) -> u32 ---

	@(link_name="JPH_ConvexHullShape_GetFaceVertices")
	jph_convex_hull_shape_get_face_vertices :: proc "c" (shape: JPH_ConvexHullShape, faceIndex: u32, maxVertices: u32, vertices: ^u32) -> u32 ---


	// --- MeshShape ---

	@(link_name="JPH_MeshShapeSettings_Create")
	jph_mesh_shape_settings_create :: proc "c" (triangles: ^JPH_Triangle, triangleCount: u32) -> JPH_MeshShapeSettings ---

	@(link_name="JPH_MeshShapeSettings_Create2")
	jph_mesh_shape_settings_create2 :: proc "c" (vertices: ^JPH_Vec3, verticesCount: u32, triangles: ^JPH_IndexedTriangle, triangleCount: u32) -> JPH_MeshShapeSettings ---

	@(link_name="JPH_MeshShapeSettings_GetMaxTrianglesPerLeaf")
	jph_mesh_shape_settings_get_max_triangles_per_leaf :: proc "c" (settings: JPH_MeshShapeSettings) -> u32 ---

	@(link_name="JPH_MeshShapeSettings_SetMaxTrianglesPerLeaf")
	jph_mesh_shape_settings_set_max_triangles_per_leaf :: proc "c" (settings: JPH_MeshShapeSettings, value: u32) ---

	@(link_name="JPH_MeshShapeSettings_GetActiveEdgeCosThresholdAngle")
	jph_mesh_shape_settings_get_active_edge_cos_threshold_angle :: proc "c" (settings: JPH_MeshShapeSettings) -> f32 ---

	@(link_name="JPH_MeshShapeSettings_SetActiveEdgeCosThresholdAngle")
	jph_mesh_shape_settings_set_active_edge_cos_threshold_angle :: proc "c" (settings: JPH_MeshShapeSettings, value: f32) ---

	@(link_name="JPH_MeshShapeSettings_GetPerTriangleUserData")
	jph_mesh_shape_settings_get_per_triangle_user_data :: proc "c" (settings: JPH_MeshShapeSettings) -> bool ---

	@(link_name="JPH_MeshShapeSettings_SetPerTriangleUserData")
	jph_mesh_shape_settings_set_per_triangle_user_data :: proc "c" (settings: JPH_MeshShapeSettings, value: bool) ---

	@(link_name="JPH_MeshShapeSettings_GetBuildQuality")
	jph_mesh_shape_settings_get_build_quality :: proc "c" (settings: JPH_MeshShapeSettings) -> JPH_Mesh_Shape_BuildQuality ---

	@(link_name="JPH_MeshShapeSettings_SetBuildQuality")
	jph_mesh_shape_settings_set_build_quality :: proc "c" (settings: JPH_MeshShapeSettings, value: JPH_Mesh_Shape_BuildQuality) ---

	@(link_name="JPH_MeshShapeSettings_Sanitize")
	jph_mesh_shape_settings_sanitize :: proc "c" (settings: JPH_MeshShapeSettings) ---

	@(link_name="JPH_MeshShapeSettings_CreateShape")
	jph_mesh_shape_settings_create_shape :: proc "c" (settings: JPH_MeshShapeSettings) -> JPH_MeshShape ---

	@(link_name="JPH_MeshShape_GetTriangleUserData")
	jph_mesh_shape_get_triangle_user_data :: proc "c" (shape: JPH_MeshShape, id: JPH_SubShapeID) -> u32 ---

	// --- HeightFieldShape ---

	@(link_name="JPH_HeightFieldShapeSettings_Create")
	jph_height_field_shape_settings_create :: proc "c" (samples: ^f32, offset: ^JPH_Vec3, scale: ^JPH_Vec3, sampleCount: u32, materialIndices: ^u8) -> JPH_HeightFieldShapeSettings ---

	@(link_name="JPH_HeightFieldShapeSettings_DetermineMinAndMaxSample")
	jph_height_field_shape_settings_determine_min_and_max_sample :: proc "c" (settings: JPH_HeightFieldShapeSettings, pOutMinValue: ^f32, pOutMaxValue: ^f32, pOutQuantizationScale: ^f32) ---

	@(link_name="JPH_HeightFieldShapeSettings_CalculateBitsPerSampleForError")
	jph_height_field_shape_settings_calculate_bits_per_sample_for_error :: proc "c" (settings: JPH_HeightFieldShapeSettings, maxError: f32) -> u32 ---

	@(link_name="JPH_HeightFieldShapeSettings_GetOffset")
	jph_height_field_shape_settings_get_offset :: proc "c" (shape: JPH_HeightFieldShapeSettings, result: ^JPH_Vec3) ---

	@(link_name="JPH_HeightFieldShapeSettings_SetOffset")
	jph_height_field_shape_settings_set_offset :: proc "c" (settings: JPH_HeightFieldShapeSettings, value: ^JPH_Vec3) ---

	@(link_name="JPH_HeightFieldShapeSettings_GetScale")
	jph_height_field_shape_settings_get_scale :: proc "c" (shape: JPH_HeightFieldShapeSettings, result: ^JPH_Vec3) ---

	@(link_name="JPH_HeightFieldShapeSettings_SetScale")
	jph_height_field_shape_settings_set_scale :: proc "c" (settings: JPH_HeightFieldShapeSettings, value: ^JPH_Vec3) ---

	@(link_name="JPH_HeightFieldShapeSettings_GetSampleCount")
	jph_height_field_shape_settings_get_sample_count :: proc "c" (settings: JPH_HeightFieldShapeSettings) -> u32 ---

	@(link_name="JPH_HeightFieldShapeSettings_SetSampleCount")
	jph_height_field_shape_settings_set_sample_count :: proc "c" (settings: JPH_HeightFieldShapeSettings, value: u32) ---

	@(link_name="JPH_HeightFieldShapeSettings_GetMinHeightValue")
	jph_height_field_shape_settings_get_min_height_value :: proc "c" (settings: JPH_HeightFieldShapeSettings) -> f32 ---

	@(link_name="JPH_HeightFieldShapeSettings_SetMinHeightValue")
	jph_height_field_shape_settings_set_min_height_value :: proc "c" (settings: JPH_HeightFieldShapeSettings, value: f32) ---

	@(link_name="JPH_HeightFieldShapeSettings_GetMaxHeightValue")
	jph_height_field_shape_settings_get_max_height_value :: proc "c" (settings: JPH_HeightFieldShapeSettings) -> f32 ---

	@(link_name="JPH_HeightFieldShapeSettings_SetMaxHeightValue")
	jph_height_field_shape_settings_set_max_height_value :: proc "c" (settings: JPH_HeightFieldShapeSettings, value: f32) ---

	@(link_name="JPH_HeightFieldShapeSettings_GetBlockSize")
	jph_height_field_shape_settings_get_block_size :: proc "c" (settings: JPH_HeightFieldShapeSettings) -> u32 ---

	@(link_name="JPH_HeightFieldShapeSettings_SetBlockSize")
	jph_height_field_shape_settings_set_block_size :: proc "c" (settings: JPH_HeightFieldShapeSettings, value: u32) ---

	@(link_name="JPH_HeightFieldShapeSettings_GetBitsPerSample")
	jph_height_field_shape_settings_get_bits_per_sample :: proc "c" (settings: JPH_HeightFieldShapeSettings) -> u32 ---

	@(link_name="JPH_HeightFieldShapeSettings_SetBitsPerSample")
	jph_height_field_shape_settings_set_bits_per_sample :: proc "c" (settings: JPH_HeightFieldShapeSettings, value: u32) ---

	@(link_name="JPH_HeightFieldShapeSettings_GetActiveEdgeCosThresholdAngle")
	jph_height_field_shape_settings_get_active_edge_cos_threshold_angle :: proc "c" (settings: JPH_HeightFieldShapeSettings) -> f32 ---

	@(link_name="JPH_HeightFieldShapeSettings_SetActiveEdgeCosThresholdAngle")
	jph_height_field_shape_settings_set_active_edge_cos_threshold_angle :: proc "c" (settings: JPH_HeightFieldShapeSettings, value: f32) ---

	@(link_name="JPH_HeightFieldShapeSettings_CreateShape")
	jph_height_field_shape_settings_create_shape :: proc "c" (settings: JPH_HeightFieldShapeSettings) -> JPH_HeightFieldShape ---

	@(link_name="JPH_HeightFieldShape_GetSampleCount")
	jph_height_field_shape_get_sample_count :: proc "c" (shape: JPH_HeightFieldShape) -> u32 ---

	@(link_name="JPH_HeightFieldShape_GetBlockSize")
	jph_height_field_shape_get_block_size :: proc "c" (shape: JPH_HeightFieldShape) -> u32 ---

	@(link_name="JPH_HeightFieldShape_GetMaterial")
	jph_height_field_shape_get_material :: proc "c" (shape: JPH_HeightFieldShape, x: u32, y: u32) -> JPH_PhysicsMaterial ---

	@(link_name="JPH_HeightFieldShape_GetPosition")
	jph_height_field_shape_get_position :: proc "c" (shape: JPH_HeightFieldShape, x: u32, y: u32, result: ^JPH_Vec3) ---

	@(link_name="JPH_HeightFieldShape_IsNoCollision")
	jph_height_field_shape_is_no_collision :: proc "c" (shape: JPH_HeightFieldShape, x: u32, y: u32) -> bool ---

	@(link_name="JPH_HeightFieldShape_ProjectOntoSurface")
	jph_height_field_shape_project_onto_surface :: proc "c" (shape: JPH_HeightFieldShape, localPosition: ^JPH_Vec3, outSurfacePosition: ^JPH_Vec3, outSubShapeID: ^JPH_SubShapeID) -> bool ---

	@(link_name="JPH_HeightFieldShape_GetMinHeightValue")
	jph_height_field_shape_get_min_height_value :: proc "c" (shape: JPH_HeightFieldShape) -> f32 ---

	@(link_name="JPH_HeightFieldShape_GetMaxHeightValue")
	jph_height_field_shape_get_max_height_value :: proc "c" (shape: JPH_HeightFieldShape) -> f32 ---

	// --- TaperedCapsuleShape ---

	@(link_name="JPH_TaperedCapsuleShapeSettings_Create")
	jph_tapered_capsule_shape_settings_create :: proc "c" (halfHeightOfTaperedCylinder: f32, topRadius: f32, bottomRadius: f32) -> JPH_TaperedCapsuleShapeSettings ---

	@(link_name="JPH_TaperedCapsuleShapeSettings_CreateShape")
	jph_tapered_capsule_shape_settings_create_shape :: proc "c" (settings: JPH_TaperedCapsuleShapeSettings) -> JPH_TaperedCapsuleShape ---

	@(link_name="JPH_TaperedCapsuleShape_GetTopRadius")
	jph_tapered_capsule_shape_get_top_radius :: proc "c" (shape: JPH_TaperedCapsuleShape) -> f32 ---

	@(link_name="JPH_TaperedCapsuleShape_GetBottomRadius")
	jph_tapered_capsule_shape_get_bottom_radius :: proc "c" (shape: JPH_TaperedCapsuleShape) -> f32 ---

	@(link_name="JPH_TaperedCapsuleShape_GetHalfHeight")
	jph_tapered_capsule_shape_get_half_height :: proc "c" (shape: JPH_TaperedCapsuleShape) -> f32 ---

	// --- CompoundShape ---

	@(link_name="JPH_CompoundShapeSettings_AddShape")
	jph_compound_shape_settings_add_shape :: proc "c" (settings: JPH_CompoundShapeSettings, position: ^JPH_Vec3, rotation: ^JPH_Quat, shapeSettings: JPH_ShapeSettings, userData: u32) ---

	@(link_name="JPH_CompoundShapeSettings_AddShape2")
	jph_compound_shape_settings_add_shape2 :: proc "c" (settings: JPH_CompoundShapeSettings, position: ^JPH_Vec3, rotation: ^JPH_Quat, shape: JPH_Shape, userData: u32) ---

	@(link_name="JPH_CompoundShape_GetNumSubShapes")
	jph_compound_shape_get_num_sub_shapes :: proc "c" (shape: JPH_CompoundShape) -> u32 ---

	@(link_name="JPH_CompoundShape_GetSubShape")
	jph_compound_shape_get_sub_shape :: proc "c" (shape: JPH_CompoundShape, index: u32, subShape: ^JPH_Shape, positionCOM: ^JPH_Vec3, rotation: ^JPH_Quat, userData: ^u32) ---

	@(link_name="JPH_CompoundShape_GetSubShapeIndexFromID")
	jph_compound_shape_get_sub_shape_index_from_id :: proc "c" (shape: JPH_CompoundShape, id: JPH_SubShapeID, remainder: ^JPH_SubShapeID) -> u32 ---

	// --- StaticCompoundShape ---

	@(link_name="JPH_StaticCompoundShapeSettings_Create")
	jph_static_compound_shape_settings_create :: proc "c" () -> JPH_StaticCompoundShapeSettings ---

	@(link_name="JPH_StaticCompoundShape_Create")
	jph_static_compound_shape_create :: proc "c" (settings: JPH_StaticCompoundShapeSettings) -> JPH_StaticCompoundShape ---

	// --- MutableCompoundShape ---

	@(link_name="JPH_MutableCompoundShapeSettings_Create")
	jph_mutable_compound_shape_settings_create :: proc "c" () -> JPH_MutableCompoundShapeSettings ---

	@(link_name="JPH_MutableCompoundShape_Create")
	jph_mutable_compound_shape_create :: proc "c" (settings: JPH_MutableCompoundShapeSettings) -> JPH_MutableCompoundShape ---

	@(link_name="JPH_MutableCompoundShape_AddShape")
	jph_mutable_compound_shape_add_shape :: proc "c" (shape: JPH_MutableCompoundShape, position: ^JPH_Vec3, rotation: ^JPH_Quat, child: JPH_Shape, userData: u32, index: u32) -> u32 ---

	@(link_name="JPH_MutableCompoundShape_RemoveShape")
	jph_mutable_compound_shape_remove_shape :: proc "c" (shape: JPH_MutableCompoundShape, index: u32) ---

	@(link_name="JPH_MutableCompoundShape_ModifyShape")
	jph_mutable_compound_shape_modify_shape :: proc "c" (shape: JPH_MutableCompoundShape, index: u32, position: ^JPH_Vec3, rotation: ^JPH_Quat) ---

	@(link_name="JPH_MutableCompoundShape_ModifyShape2")
	jph_mutable_compound_shape_modify_shape2 :: proc "c" (shape: JPH_MutableCompoundShape, index: u32, position: ^JPH_Vec3, rotation: ^JPH_Quat, newShape: JPH_Shape) ---

	@(link_name="JPH_MutableCompoundShape_AdjustCenterOfMass")
	jph_mutable_compound_shape_adjust_center_of_mass :: proc "c" (shape: JPH_MutableCompoundShape) ---

	// --- DecoratedShape ---

	@(link_name="JPH_DecoratedShape_GetInnerShape")
	jph_decorated_shape_get_inner_shape :: proc "c" (shape: JPH_DecoratedShape) -> JPH_Shape ---

	// --- RotatedTranslatedShape ---

	@(link_name="JPH_RotatedTranslatedShapeSettings_Create")
	jph_rotated_translated_shape_settings_create :: proc "c" (position: ^JPH_Vec3, rotation: ^JPH_Quat, shapeSettings: JPH_ShapeSettings) -> JPH_RotatedTranslatedShapeSettings ---

	@(link_name="JPH_RotatedTranslatedShapeSettings_Create2")
	jph_rotated_translated_shape_settings_create2 :: proc "c" (position: ^JPH_Vec3, rotation: ^JPH_Quat, shape: JPH_Shape) -> JPH_RotatedTranslatedShapeSettings ---

	@(link_name="JPH_RotatedTranslatedShapeSettings_CreateShape")
	jph_rotated_translated_shape_settings_create_shape :: proc "c" (settings: JPH_RotatedTranslatedShapeSettings) -> JPH_RotatedTranslatedShape ---

	@(link_name="JPH_RotatedTranslatedShape_Create")
	jph_rotated_translated_shape_create :: proc "c" (position: ^JPH_Vec3, rotation: ^JPH_Quat, shape: JPH_Shape) -> JPH_RotatedTranslatedShape ---

	@(link_name="JPH_RotatedTranslatedShape_GetPosition")
	jph_rotated_translated_shape_get_position :: proc "c" (shape: JPH_RotatedTranslatedShape, position: ^JPH_Vec3) ---

	@(link_name="JPH_RotatedTranslatedShape_GetRotation")
	jph_rotated_translated_shape_get_rotation :: proc "c" (shape: JPH_RotatedTranslatedShape, rotation: ^JPH_Quat) ---

	// --- ScaledShape ---

	@(link_name="JPH_ScaledShapeSettings_Create")
	jph_scaled_shape_settings_create :: proc "c" (shapeSettings: JPH_ShapeSettings, scale: ^JPH_Vec3) -> JPH_ScaledShapeSettings ---

	@(link_name="JPH_ScaledShapeSettings_Create2")
	jph_scaled_shape_settings_create2 :: proc "c" (shape: JPH_Shape, scale: ^JPH_Vec3) -> JPH_ScaledShapeSettings ---

	@(link_name="JPH_ScaledShapeSettings_CreateShape")
	jph_scaled_shape_settings_create_shape :: proc "c" (settings: JPH_ScaledShapeSettings) -> JPH_ScaledShape ---

	@(link_name="JPH_ScaledShape_Create")
	jph_scaled_shape_create :: proc "c" (shape: JPH_Shape, scale: ^JPH_Vec3) -> JPH_ScaledShape ---

	@(link_name="JPH_ScaledShape_GetScale")
	jph_scaled_shape_get_scale :: proc "c" (shape: JPH_ScaledShape, result: ^JPH_Vec3) ---

	// --- OffsetCenterOfMassShape ---

	@(link_name="JPH_OffsetCenterOfMassShapeSettings_Create")
	jph_offset_center_of_mass_shape_settings_create :: proc "c" (offset: ^JPH_Vec3, shapeSettings: JPH_ShapeSettings) -> JPH_OffsetCenterOfMassShapeSettings ---

	@(link_name="JPH_OffsetCenterOfMassShapeSettings_Create2")
	jph_offset_center_of_mass_shape_settings_create2 :: proc "c" (offset: ^JPH_Vec3, shape: JPH_Shape) -> JPH_OffsetCenterOfMassShapeSettings ---

	@(link_name="JPH_OffsetCenterOfMassShapeSettings_CreateShape")
	jph_offset_center_of_mass_shape_settings_create_shape :: proc "c" (settings: JPH_OffsetCenterOfMassShapeSettings) -> JPH_OffsetCenterOfMassShape ---

	@(link_name="JPH_OffsetCenterOfMassShape_Create")
	jph_offset_center_of_mass_shape_create :: proc "c" (offset: ^JPH_Vec3, shape: JPH_Shape) -> JPH_OffsetCenterOfMassShape ---

	@(link_name="JPH_OffsetCenterOfMassShape_GetOffset")
	jph_offset_center_of_mass_shape_get_offset :: proc "c" (shape: JPH_OffsetCenterOfMassShape, result: ^JPH_Vec3) ---

	// --- EmptyShape ---

	@(link_name="JPH_EmptyShapeSettings_Create")
	jph_empty_shape_settings_create :: proc "c" (centerOfMass: ^JPH_Vec3) -> JPH_EmptyShapeSettings ---

	@(link_name="JPH_EmptyShapeSettings_CreateShape")
	jph_empty_shape_settings_create_shape :: proc "c" (settings: JPH_EmptyShapeSettings) -> JPH_EmptyShape ---


	// --- BodyCreationSettings ---

	@(link_name="JPH_BodyCreationSettings_Create")
	jph_body_creation_settings_create :: proc "c" () -> JPH_BodyCreationSettings ---

	@(link_name="JPH_BodyCreationSettings_Create2")
	jph_body_creation_settings_create2 :: proc "c" (settings: JPH_ShapeSettings, position: ^JPH_RVec3, rotation: ^JPH_Quat, motionType: JPH_MotionType, objectLayer: JPH_ObjectLayer) -> JPH_BodyCreationSettings ---

	@(link_name="JPH_BodyCreationSettings_Create3")
	jph_body_creation_settings_create3 :: proc "c" (shape: JPH_Shape, position: ^JPH_RVec3, rotation: ^JPH_Quat, motionType: JPH_MotionType, objectLayer: JPH_ObjectLayer) -> JPH_BodyCreationSettings ---

	@(link_name="JPH_BodyCreationSettings_Destroy")
	jph_body_creation_settings_destroy :: proc "c" (settings: JPH_BodyCreationSettings) ---

	@(link_name="JPH_BodyCreationSettings_GetPosition")
	jph_body_creation_settings_get_position :: proc "c" (settings: JPH_BodyCreationSettings, result: ^JPH_RVec3) ---

	@(link_name="JPH_BodyCreationSettings_SetPosition")
	jph_body_creation_settings_set_position :: proc "c" (settings: JPH_BodyCreationSettings, value: ^JPH_RVec3) ---

	@(link_name="JPH_BodyCreationSettings_GetRotation")
	jph_body_creation_settings_get_rotation :: proc "c" (settings: JPH_BodyCreationSettings, result: ^JPH_Quat) ---

	@(link_name="JPH_BodyCreationSettings_SetRotation")
	jph_body_creation_settings_set_rotation :: proc "c" (settings: JPH_BodyCreationSettings, value: ^JPH_Quat) ---

	@(link_name="JPH_BodyCreationSettings_GetLinearVelocity")
	jph_body_creation_settings_get_linear_velocity :: proc "c" (settings: JPH_BodyCreationSettings, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyCreationSettings_SetLinearVelocity")
	jph_body_creation_settings_set_linear_velocity :: proc "c" (settings: JPH_BodyCreationSettings, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyCreationSettings_GetAngularVelocity")
	jph_body_creation_settings_get_angular_velocity :: proc "c" (settings: JPH_BodyCreationSettings, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyCreationSettings_SetAngularVelocity")
	jph_body_creation_settings_set_angular_velocity :: proc "c" (settings: JPH_BodyCreationSettings, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyCreationSettings_GetUserData")
	jph_body_creation_settings_get_user_data :: proc "c" (settings: JPH_BodyCreationSettings) -> u64 ---

	@(link_name="JPH_BodyCreationSettings_SetUserData")
	jph_body_creation_settings_set_user_data :: proc "c" (settings: JPH_BodyCreationSettings, value: u64) ---

	@(link_name="JPH_BodyCreationSettings_GetObjectLayer")
	jph_body_creation_settings_get_object_layer :: proc "c" (settings: JPH_BodyCreationSettings) -> JPH_ObjectLayer ---

	@(link_name="JPH_BodyCreationSettings_SetObjectLayer")
	jph_body_creation_settings_set_object_layer :: proc "c" (settings: JPH_BodyCreationSettings, value: JPH_ObjectLayer) ---

	@(link_name="JPH_BodyCreationSettings_GetCollisionGroup")
	jph_body_creation_settings_get_collision_group :: proc "c" (settings: JPH_BodyCreationSettings, result: ^JPH_CollisionGroup) ---

	@(link_name="JPH_BodyCreationSettings_SetCollisionGroup")
	jph_body_creation_settings_set_collision_group :: proc "c" (settings: JPH_BodyCreationSettings, value: ^JPH_CollisionGroup) ---

	@(link_name="JPH_BodyCreationSettings_GetMotionType")
	jph_body_creation_settings_get_motion_type :: proc "c" (settings: JPH_BodyCreationSettings) -> JPH_MotionType ---

	@(link_name="JPH_BodyCreationSettings_SetMotionType")
	jph_body_creation_settings_set_motion_type :: proc "c" (settings: JPH_BodyCreationSettings, value: JPH_MotionType) ---

	@(link_name="JPH_BodyCreationSettings_GetAllowedDOFs")
	jph_body_creation_settings_get_allowed_do_fs :: proc "c" (settings: JPH_BodyCreationSettings) -> JPH_AllowedDOFs ---

	@(link_name="JPH_BodyCreationSettings_SetAllowedDOFs")
	jph_body_creation_settings_set_allowed_do_fs :: proc "c" (settings: JPH_BodyCreationSettings, value: JPH_AllowedDOFs) ---

	@(link_name="JPH_BodyCreationSettings_GetAllowDynamicOrKinematic")
	jph_body_creation_settings_get_allow_dynamic_or_kinematic :: proc "c" (settings: JPH_BodyCreationSettings) -> bool ---

	@(link_name="JPH_BodyCreationSettings_SetAllowDynamicOrKinematic")
	jph_body_creation_settings_set_allow_dynamic_or_kinematic :: proc "c" (settings: JPH_BodyCreationSettings, value: bool) ---

	@(link_name="JPH_BodyCreationSettings_GetIsSensor")
	jph_body_creation_settings_get_is_sensor :: proc "c" (settings: JPH_BodyCreationSettings) -> bool ---

	@(link_name="JPH_BodyCreationSettings_SetIsSensor")
	jph_body_creation_settings_set_is_sensor :: proc "c" (settings: JPH_BodyCreationSettings, value: bool) ---

	@(link_name="JPH_BodyCreationSettings_GetCollideKinematicVsNonDynamic")
	jph_body_creation_settings_get_collide_kinematic_vs_non_dynamic :: proc "c" (settings: JPH_BodyCreationSettings) -> bool ---

	@(link_name="JPH_BodyCreationSettings_SetCollideKinematicVsNonDynamic")
	jph_body_creation_settings_set_collide_kinematic_vs_non_dynamic :: proc "c" (settings: JPH_BodyCreationSettings, value: bool) ---

	@(link_name="JPH_BodyCreationSettings_GetUseManifoldReduction")
	jph_body_creation_settings_get_use_manifold_reduction :: proc "c" (settings: JPH_BodyCreationSettings) -> bool ---

	@(link_name="JPH_BodyCreationSettings_SetUseManifoldReduction")
	jph_body_creation_settings_set_use_manifold_reduction :: proc "c" (settings: JPH_BodyCreationSettings, value: bool) ---

	@(link_name="JPH_BodyCreationSettings_GetApplyGyroscopicForce")
	jph_body_creation_settings_get_apply_gyroscopic_force :: proc "c" (settings: JPH_BodyCreationSettings) -> bool ---

	@(link_name="JPH_BodyCreationSettings_SetApplyGyroscopicForce")
	jph_body_creation_settings_set_apply_gyroscopic_force :: proc "c" (settings: JPH_BodyCreationSettings, value: bool) ---

	@(link_name="JPH_BodyCreationSettings_GetMotionQuality")
	jph_body_creation_settings_get_motion_quality :: proc "c" (settings: JPH_BodyCreationSettings) -> JPH_MotionQuality ---

	@(link_name="JPH_BodyCreationSettings_SetMotionQuality")
	jph_body_creation_settings_set_motion_quality :: proc "c" (settings: JPH_BodyCreationSettings, value: JPH_MotionQuality) ---

	@(link_name="JPH_BodyCreationSettings_GetEnhancedInternalEdgeRemoval")
	jph_body_creation_settings_get_enhanced_internal_edge_removal :: proc "c" (settings: JPH_BodyCreationSettings) -> bool ---

	@(link_name="JPH_BodyCreationSettings_SetEnhancedInternalEdgeRemoval")
	jph_body_creation_settings_set_enhanced_internal_edge_removal :: proc "c" (settings: JPH_BodyCreationSettings, value: bool) ---

	@(link_name="JPH_BodyCreationSettings_GetAllowSleeping")
	jph_body_creation_settings_get_allow_sleeping :: proc "c" (settings: JPH_BodyCreationSettings) -> bool ---

	@(link_name="JPH_BodyCreationSettings_SetAllowSleeping")
	jph_body_creation_settings_set_allow_sleeping :: proc "c" (settings: JPH_BodyCreationSettings, value: bool) ---

	@(link_name="JPH_BodyCreationSettings_GetFriction")
	jph_body_creation_settings_get_friction :: proc "c" (settings: JPH_BodyCreationSettings) -> f32 ---

	@(link_name="JPH_BodyCreationSettings_SetFriction")
	jph_body_creation_settings_set_friction :: proc "c" (settings: JPH_BodyCreationSettings, value: f32) ---

	@(link_name="JPH_BodyCreationSettings_GetRestitution")
	jph_body_creation_settings_get_restitution :: proc "c" (settings: JPH_BodyCreationSettings) -> f32 ---

	@(link_name="JPH_BodyCreationSettings_SetRestitution")
	jph_body_creation_settings_set_restitution :: proc "c" (settings: JPH_BodyCreationSettings, value: f32) ---

	@(link_name="JPH_BodyCreationSettings_GetLinearDamping")
	jph_body_creation_settings_get_linear_damping :: proc "c" (settings: JPH_BodyCreationSettings) -> f32 ---

	@(link_name="JPH_BodyCreationSettings_SetLinearDamping")
	jph_body_creation_settings_set_linear_damping :: proc "c" (settings: JPH_BodyCreationSettings, value: f32) ---

	@(link_name="JPH_BodyCreationSettings_GetAngularDamping")
	jph_body_creation_settings_get_angular_damping :: proc "c" (settings: JPH_BodyCreationSettings) -> f32 ---

	@(link_name="JPH_BodyCreationSettings_SetAngularDamping")
	jph_body_creation_settings_set_angular_damping :: proc "c" (settings: JPH_BodyCreationSettings, value: f32) ---

	@(link_name="JPH_BodyCreationSettings_GetMaxLinearVelocity")
	jph_body_creation_settings_get_max_linear_velocity :: proc "c" (settings: JPH_BodyCreationSettings) -> f32 ---

	@(link_name="JPH_BodyCreationSettings_SetMaxLinearVelocity")
	jph_body_creation_settings_set_max_linear_velocity :: proc "c" (settings: JPH_BodyCreationSettings, value: f32) ---

	@(link_name="JPH_BodyCreationSettings_GetMaxAngularVelocity")
	jph_body_creation_settings_get_max_angular_velocity :: proc "c" (settings: JPH_BodyCreationSettings) -> f32 ---

	@(link_name="JPH_BodyCreationSettings_SetMaxAngularVelocity")
	jph_body_creation_settings_set_max_angular_velocity :: proc "c" (settings: JPH_BodyCreationSettings, value: f32) ---

	@(link_name="JPH_BodyCreationSettings_GetGravityFactor")
	jph_body_creation_settings_get_gravity_factor :: proc "c" (settings: JPH_BodyCreationSettings) -> f32 ---

	@(link_name="JPH_BodyCreationSettings_SetGravityFactor")
	jph_body_creation_settings_set_gravity_factor :: proc "c" (settings: JPH_BodyCreationSettings, value: f32) ---

	@(link_name="JPH_BodyCreationSettings_GetNumVelocityStepsOverride")
	jph_body_creation_settings_get_num_velocity_steps_override :: proc "c" (settings: JPH_BodyCreationSettings) -> u32 ---

	@(link_name="JPH_BodyCreationSettings_SetNumVelocityStepsOverride")
	jph_body_creation_settings_set_num_velocity_steps_override :: proc "c" (settings: JPH_BodyCreationSettings, value: u32) ---

	@(link_name="JPH_BodyCreationSettings_GetNumPositionStepsOverride")
	jph_body_creation_settings_get_num_position_steps_override :: proc "c" (settings: JPH_BodyCreationSettings) -> u32 ---

	@(link_name="JPH_BodyCreationSettings_SetNumPositionStepsOverride")
	jph_body_creation_settings_set_num_position_steps_override :: proc "c" (settings: JPH_BodyCreationSettings, value: u32) ---

	@(link_name="JPH_BodyCreationSettings_GetOverrideMassProperties")
	jph_body_creation_settings_get_override_mass_properties :: proc "c" (settings: JPH_BodyCreationSettings) -> JPH_OverrideMassProperties ---

	@(link_name="JPH_BodyCreationSettings_SetOverrideMassProperties")
	jph_body_creation_settings_set_override_mass_properties :: proc "c" (settings: JPH_BodyCreationSettings, value: JPH_OverrideMassProperties) ---

	@(link_name="JPH_BodyCreationSettings_GetInertiaMultiplier")
	jph_body_creation_settings_get_inertia_multiplier :: proc "c" (settings: JPH_BodyCreationSettings) -> f32 ---

	@(link_name="JPH_BodyCreationSettings_SetInertiaMultiplier")
	jph_body_creation_settings_set_inertia_multiplier :: proc "c" (settings: JPH_BodyCreationSettings, value: f32) ---

	@(link_name="JPH_BodyCreationSettings_GetMassPropertiesOverride")
	jph_body_creation_settings_get_mass_properties_override :: proc "c" (settings: JPH_BodyCreationSettings, result: ^JPH_MassProperties) ---

	@(link_name="JPH_BodyCreationSettings_SetMassPropertiesOverride")
	jph_body_creation_settings_set_mass_properties_override :: proc "c" (settings: JPH_BodyCreationSettings, massProperties: ^JPH_MassProperties) ---

	// --- SoftBodySharedSettings ---

	@(link_name="JPH_SoftBodySharedSettings_Create")
	jph_soft_body_shared_settings_create :: proc "c" () -> JPH_SoftBodySharedSettings ---

	@(link_name="JPH_SoftBodySharedSettings_Destroy")
	jph_soft_body_shared_settings_destroy :: proc "c" (settings: JPH_SoftBodySharedSettings) ---

	@(link_name="JPH_SoftBodySharedSettings_AddVertex")
	jph_soft_body_shared_settings_add_vertex :: proc "c" (settings: JPH_SoftBodySharedSettings, vertex: ^JPH_SoftVertex) ---

	@(link_name="JPH_SoftBodySharedSettings_AddVertices")
	jph_soft_body_shared_settings_add_vertices :: proc "c" (settings: JPH_SoftBodySharedSettings, vertices: ^JPH_SoftVertex, count: u32) ---

	@(link_name="JPH_SoftBodySharedSettings_RemoveVertex")
	jph_soft_body_shared_settings_remove_vertex :: proc "c" (settings: JPH_SoftBodySharedSettings, index: u32) -> bool ---

	@(link_name="JPH_SoftBodySharedSettings_GetVertexCount")
	jph_soft_body_shared_settings_get_vertex_count :: proc "c" (settings: JPH_SoftBodySharedSettings) -> u32 ---

	@(link_name="JPH_SoftBodySharedSettings_GetVertex")
	jph_soft_body_shared_settings_get_vertex :: proc "c" (settings: JPH_SoftBodySharedSettings, index: u32, outVertex: ^JPH_SoftVertex) -> bool ---

	@(link_name="JPH_SoftBodySharedSettings_AddFace")
	jph_soft_body_shared_settings_add_face :: proc "c" (settings: JPH_SoftBodySharedSettings, face: ^JPH_SoftFace) ---

	@(link_name="JPH_SoftBodySharedSettings_AddFaces")
	jph_soft_body_shared_settings_add_faces :: proc "c" (settings: JPH_SoftBodySharedSettings, faces: ^JPH_SoftFace, count: u32) ---

	@(link_name="JPH_SoftBodySharedSettings_RemoveFace")
	jph_soft_body_shared_settings_remove_face :: proc "c" (settings: JPH_SoftBodySharedSettings, index: u32) -> bool ---

	@(link_name="JPH_SoftBodySharedSettings_GetFaceCount")
	jph_soft_body_shared_settings_get_face_count :: proc "c" (settings: JPH_SoftBodySharedSettings) -> u32 ---

	@(link_name="JPH_SoftBodySharedSettings_GetFace")
	jph_soft_body_shared_settings_get_face :: proc "c" (settings: JPH_SoftBodySharedSettings, index: u32, outFace: ^JPH_SoftFace) -> bool ---

	@(link_name="JPH_SoftBodySharedSettings_CreateConstraints")
	jph_soft_body_shared_settings_create_constraints :: proc "c" (settings: JPH_SoftBodySharedSettings, compliance: f32, bendType: JPH_SoftBodyBendType) ---

	@(link_name="JPH_SoftBodySharedSettings_Optimize")
	jph_soft_body_shared_settings_optimize :: proc "c" (settings: JPH_SoftBodySharedSettings) ---

	// --- SoftBodyCreationSettings ---

	@(link_name="JPH_SoftBodyCreationSettings_Create")
	jph_soft_body_creation_settings_create :: proc "c" () -> JPH_SoftBodyCreationSettings ---

	@(link_name="JPH_SoftBodyCreationSettings_Create2")
	jph_soft_body_creation_settings_create2 :: proc "c" (settings: JPH_SoftBodySharedSettings, position: ^JPH_RVec3, rotation: ^JPH_Quat, objectLayer: JPH_ObjectLayer) -> JPH_SoftBodyCreationSettings ---

	@(link_name="JPH_SoftBodyCreationSettings_Destroy")
	jph_soft_body_creation_settings_destroy :: proc "c" (settings: JPH_SoftBodyCreationSettings) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetSettings")
	jph_soft_body_creation_settings_get_settings :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> JPH_SoftBodySharedSettings ---

	@(link_name="JPH_SoftBodyCreationSettings_SetSettings")
	jph_soft_body_creation_settings_set_settings :: proc "c" (settings: JPH_SoftBodyCreationSettings, sharedSettings: JPH_SoftBodySharedSettings) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetPosition")
	jph_soft_body_creation_settings_get_position :: proc "c" (settings: JPH_SoftBodyCreationSettings, result: ^JPH_RVec3) ---

	@(link_name="JPH_SoftBodyCreationSettings_SetPosition")
	jph_soft_body_creation_settings_set_position :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: ^JPH_RVec3) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetRotation")
	jph_soft_body_creation_settings_get_rotation :: proc "c" (settings: JPH_SoftBodyCreationSettings, result: ^JPH_Quat) ---

	@(link_name="JPH_SoftBodyCreationSettings_SetRotation")
	jph_soft_body_creation_settings_set_rotation :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: ^JPH_Quat) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetUserData")
	jph_soft_body_creation_settings_get_user_data :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> u64 ---

	@(link_name="JPH_SoftBodyCreationSettings_SetUserData")
	jph_soft_body_creation_settings_set_user_data :: proc "c" (settings: JPH_SoftBodyCreationSettings, userData: u64) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetObjectLayer")
	jph_soft_body_creation_settings_get_object_layer :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> JPH_ObjectLayer ---

	@(link_name="JPH_SoftBodyCreationSettings_SetObjectLayer")
	jph_soft_body_creation_settings_set_object_layer :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: JPH_ObjectLayer) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetCollisionGroup")
	jph_soft_body_creation_settings_get_collision_group :: proc "c" (settings: JPH_SoftBodyCreationSettings, result: ^JPH_CollisionGroup) ---

	@(link_name="JPH_SoftBodyCreationSettings_SetCollisionGroup")
	jph_soft_body_creation_settings_set_collision_group :: proc "c" (settings: JPH_SoftBodyCreationSettings, group: ^JPH_CollisionGroup) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetNumIterations")
	jph_soft_body_creation_settings_get_num_iterations :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> u32 ---

	@(link_name="JPH_SoftBodyCreationSettings_SetNumIterations")
	jph_soft_body_creation_settings_set_num_iterations :: proc "c" (settings: JPH_SoftBodyCreationSettings, iterations: u32) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetLinearDamping")
	jph_soft_body_creation_settings_get_linear_damping :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> f32 ---

	@(link_name="JPH_SoftBodyCreationSettings_SetLinearDamping")
	jph_soft_body_creation_settings_set_linear_damping :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: f32) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetMaxLinearVelocity")
	jph_soft_body_creation_settings_get_max_linear_velocity :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> f32 ---

	@(link_name="JPH_SoftBodyCreationSettings_SetMaxLinearVelocity")
	jph_soft_body_creation_settings_set_max_linear_velocity :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: f32) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetRestitution")
	jph_soft_body_creation_settings_get_restitution :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> f32 ---

	@(link_name="JPH_SoftBodyCreationSettings_SetRestitution")
	jph_soft_body_creation_settings_set_restitution :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: f32) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetFriction")
	jph_soft_body_creation_settings_get_friction :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> f32 ---

	@(link_name="JPH_SoftBodyCreationSettings_SetFriction")
	jph_soft_body_creation_settings_set_friction :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: f32) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetPressure")
	jph_soft_body_creation_settings_get_pressure :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> f32 ---

	@(link_name="JPH_SoftBodyCreationSettings_SetPressure")
	jph_soft_body_creation_settings_set_pressure :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: f32) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetGravityFactor")
	jph_soft_body_creation_settings_get_gravity_factor :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> f32 ---

	@(link_name="JPH_SoftBodyCreationSettings_SetGravityFactor")
	jph_soft_body_creation_settings_set_gravity_factor :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: f32) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetVertexRadius")
	jph_soft_body_creation_settings_get_vertex_radius :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> f32 ---

	@(link_name="JPH_SoftBodyCreationSettings_SetVertexRadius")
	jph_soft_body_creation_settings_set_vertex_radius :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: f32) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetUpdatePosition")
	jph_soft_body_creation_settings_get_update_position :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> bool ---

	@(link_name="JPH_SoftBodyCreationSettings_SetUpdatePosition")
	jph_soft_body_creation_settings_set_update_position :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: bool) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetMakeRotationIdentity")
	jph_soft_body_creation_settings_get_make_rotation_identity :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> bool ---

	@(link_name="JPH_SoftBodyCreationSettings_SetMakeRotationIdentity")
	jph_soft_body_creation_settings_set_make_rotation_identity :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: bool) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetAllowSleeping")
	jph_soft_body_creation_settings_get_allow_sleeping :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> bool ---

	@(link_name="JPH_SoftBodyCreationSettings_SetAllowSleeping")
	jph_soft_body_creation_settings_set_allow_sleeping :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: bool) ---

	@(link_name="JPH_SoftBodyCreationSettings_GetFacesDoubleSided")
	jph_soft_body_creation_settings_get_faces_double_sided :: proc "c" (settings: JPH_SoftBodyCreationSettings) -> bool ---

	@(link_name="JPH_SoftBodyCreationSettings_SetFacesDoubleSided")
	jph_soft_body_creation_settings_set_faces_double_sided :: proc "c" (settings: JPH_SoftBodyCreationSettings, value: bool) ---


	// --- Constraint (base) ---

	@(link_name="JPH_Constraint_Destroy")
	jph_constraint_destroy :: proc "c" (constraint: JPH_Constraint) ---

	@(link_name="JPH_Constraint_GetType")
	jph_constraint_get_type :: proc "c" (constraint: JPH_Constraint) -> JPH_ConstraintType ---

	@(link_name="JPH_Constraint_GetSubType")
	jph_constraint_get_sub_type :: proc "c" (constraint: JPH_Constraint) -> JPH_ConstraintSubType ---

	@(link_name="JPH_Constraint_GetConstraintPriority")
	jph_constraint_get_constraint_priority :: proc "c" (constraint: JPH_Constraint) -> u32 ---

	@(link_name="JPH_Constraint_SetConstraintPriority")
	jph_constraint_set_constraint_priority :: proc "c" (constraint: JPH_Constraint, priority: u32) ---

	@(link_name="JPH_Constraint_GetNumVelocityStepsOverride")
	jph_constraint_get_num_velocity_steps_override :: proc "c" (constraint: JPH_Constraint) -> u32 ---

	@(link_name="JPH_Constraint_SetNumVelocityStepsOverride")
	jph_constraint_set_num_velocity_steps_override :: proc "c" (constraint: JPH_Constraint, value: u32) ---

	@(link_name="JPH_Constraint_GetNumPositionStepsOverride")
	jph_constraint_get_num_position_steps_override :: proc "c" (constraint: JPH_Constraint) -> u32 ---

	@(link_name="JPH_Constraint_SetNumPositionStepsOverride")
	jph_constraint_set_num_position_steps_override :: proc "c" (constraint: JPH_Constraint, value: u32) ---

	@(link_name="JPH_Constraint_GetEnabled")
	jph_constraint_get_enabled :: proc "c" (constraint: JPH_Constraint) -> bool ---

	@(link_name="JPH_Constraint_SetEnabled")
	jph_constraint_set_enabled :: proc "c" (constraint: JPH_Constraint, enabled: bool) ---

	@(link_name="JPH_Constraint_GetUserData")
	jph_constraint_get_user_data :: proc "c" (constraint: JPH_Constraint) -> u64 ---

	@(link_name="JPH_Constraint_SetUserData")
	jph_constraint_set_user_data :: proc "c" (constraint: JPH_Constraint, userData: u64) ---

	@(link_name="JPH_Constraint_NotifyShapeChanged")
	jph_constraint_notify_shape_changed :: proc "c" (constraint: JPH_Constraint, bodyID: JPH_BodyID, deltaCOM: ^JPH_Vec3) ---

	@(link_name="JPH_Constraint_ResetWarmStart")
	jph_constraint_reset_warm_start :: proc "c" (constraint: JPH_Constraint) ---

	@(link_name="JPH_Constraint_IsActive")
	jph_constraint_is_active :: proc "c" (constraint: JPH_Constraint) -> bool ---

	@(link_name="JPH_Constraint_SetupVelocityConstraint")
	jph_constraint_setup_velocity_constraint :: proc "c" (constraint: JPH_Constraint, deltaTime: f32) ---

	@(link_name="JPH_Constraint_WarmStartVelocityConstraint")
	jph_constraint_warm_start_velocity_constraint :: proc "c" (constraint: JPH_Constraint, warmStartImpulseRatio: f32) ---

	@(link_name="JPH_Constraint_SolveVelocityConstraint")
	jph_constraint_solve_velocity_constraint :: proc "c" (constraint: JPH_Constraint, deltaTime: f32) -> bool ---

	@(link_name="JPH_Constraint_SolvePositionConstraint")
	jph_constraint_solve_position_constraint :: proc "c" (constraint: JPH_Constraint, deltaTime: f32, baumgarte: f32) -> bool ---

	// --- TwoBodyConstraint ---

	@(link_name="JPH_TwoBodyConstraint_GetBody1")
	jph_two_body_constraint_get_body1 :: proc "c" (constraint: JPH_TwoBodyConstraint) -> JPH_Body ---

	@(link_name="JPH_TwoBodyConstraint_GetBody2")
	jph_two_body_constraint_get_body2 :: proc "c" (constraint: JPH_TwoBodyConstraint) -> JPH_Body ---

	@(link_name="JPH_TwoBodyConstraint_GetConstraintToBody1Matrix")
	jph_two_body_constraint_get_constraint_to_body1_matrix :: proc "c" (constraint: JPH_TwoBodyConstraint, result: ^JPH_Mat4) ---

	@(link_name="JPH_TwoBodyConstraint_GetConstraintToBody2Matrix")
	jph_two_body_constraint_get_constraint_to_body2_matrix :: proc "c" (constraint: JPH_TwoBodyConstraint, result: ^JPH_Mat4) ---

	// --- FixedConstraint ---

	@(link_name="JPH_FixedConstraintSettings_Init")
	jph_fixed_constraint_settings_init :: proc "c" (settings: ^JPH_FixedConstraintSettings) ---

	@(link_name="JPH_FixedConstraint_Create")
	jph_fixed_constraint_create :: proc "c" (settings: ^JPH_FixedConstraintSettings, body1: JPH_Body, body2: JPH_Body) -> JPH_FixedConstraint ---

	@(link_name="JPH_FixedConstraint_GetSettings")
	jph_fixed_constraint_get_settings :: proc "c" (constraint: JPH_FixedConstraint, settings: ^JPH_FixedConstraintSettings) ---

	@(link_name="JPH_FixedConstraint_GetTotalLambdaPosition")
	jph_fixed_constraint_get_total_lambda_position :: proc "c" (constraint: JPH_FixedConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_FixedConstraint_GetTotalLambdaRotation")
	jph_fixed_constraint_get_total_lambda_rotation :: proc "c" (constraint: JPH_FixedConstraint, result: ^JPH_Vec3) ---

	// --- DistanceConstraint ---

	@(link_name="JPH_DistanceConstraintSettings_Init")
	jph_distance_constraint_settings_init :: proc "c" (settings: ^JPH_DistanceConstraintSettings) ---

	@(link_name="JPH_DistanceConstraint_Create")
	jph_distance_constraint_create :: proc "c" (settings: ^JPH_DistanceConstraintSettings, body1: JPH_Body, body2: JPH_Body) -> JPH_DistanceConstraint ---

	@(link_name="JPH_DistanceConstraint_GetSettings")
	jph_distance_constraint_get_settings :: proc "c" (constraint: JPH_DistanceConstraint, settings: ^JPH_DistanceConstraintSettings) ---

	@(link_name="JPH_DistanceConstraint_SetDistance")
	jph_distance_constraint_set_distance :: proc "c" (constraint: JPH_DistanceConstraint, minDistance: f32, maxDistance: f32) ---

	@(link_name="JPH_DistanceConstraint_GetMinDistance")
	jph_distance_constraint_get_min_distance :: proc "c" (constraint: JPH_DistanceConstraint) -> f32 ---

	@(link_name="JPH_DistanceConstraint_GetMaxDistance")
	jph_distance_constraint_get_max_distance :: proc "c" (constraint: JPH_DistanceConstraint) -> f32 ---

	@(link_name="JPH_DistanceConstraint_GetLimitsSpringSettings")
	jph_distance_constraint_get_limits_spring_settings :: proc "c" (constraint: JPH_DistanceConstraint, result: ^JPH_SpringSettings) ---

	@(link_name="JPH_DistanceConstraint_SetLimitsSpringSettings")
	jph_distance_constraint_set_limits_spring_settings :: proc "c" (constraint: JPH_DistanceConstraint, settings: ^JPH_SpringSettings) ---

	@(link_name="JPH_DistanceConstraint_GetTotalLambdaPosition")
	jph_distance_constraint_get_total_lambda_position :: proc "c" (constraint: JPH_DistanceConstraint) -> f32 ---

	// --- PointConstraint ---

	@(link_name="JPH_PointConstraintSettings_Init")
	jph_point_constraint_settings_init :: proc "c" (settings: ^JPH_PointConstraintSettings) ---

	@(link_name="JPH_PointConstraint_Create")
	jph_point_constraint_create :: proc "c" (settings: ^JPH_PointConstraintSettings, body1: JPH_Body, body2: JPH_Body) -> JPH_PointConstraint ---

	@(link_name="JPH_PointConstraint_GetSettings")
	jph_point_constraint_get_settings :: proc "c" (constraint: JPH_PointConstraint, settings: ^JPH_PointConstraintSettings) ---

	@(link_name="JPH_PointConstraint_SetPoint1")
	jph_point_constraint_set_point1 :: proc "c" (constraint: JPH_PointConstraint, space: JPH_ConstraintSpace, value: ^JPH_RVec3) ---

	@(link_name="JPH_PointConstraint_SetPoint2")
	jph_point_constraint_set_point2 :: proc "c" (constraint: JPH_PointConstraint, space: JPH_ConstraintSpace, value: ^JPH_RVec3) ---

	@(link_name="JPH_PointConstraint_GetLocalSpacePoint1")
	jph_point_constraint_get_local_space_point1 :: proc "c" (constraint: JPH_PointConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_PointConstraint_GetLocalSpacePoint2")
	jph_point_constraint_get_local_space_point2 :: proc "c" (constraint: JPH_PointConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_PointConstraint_GetTotalLambdaPosition")
	jph_point_constraint_get_total_lambda_position :: proc "c" (constraint: JPH_PointConstraint, result: ^JPH_Vec3) ---

	// --- HingeConstraint ---

	@(link_name="JPH_HingeConstraintSettings_Init")
	jph_hinge_constraint_settings_init :: proc "c" (settings: ^JPH_HingeConstraintSettings) ---

	@(link_name="JPH_HingeConstraint_Create")
	jph_hinge_constraint_create :: proc "c" (settings: ^JPH_HingeConstraintSettings, body1: JPH_Body, body2: JPH_Body) -> JPH_HingeConstraint ---

	@(link_name="JPH_HingeConstraint_GetSettings")
	jph_hinge_constraint_get_settings :: proc "c" (constraint: JPH_HingeConstraint, settings: ^JPH_HingeConstraintSettings) ---

	@(link_name="JPH_HingeConstraint_GetLocalSpacePoint1")
	jph_hinge_constraint_get_local_space_point1 :: proc "c" (constraint: JPH_HingeConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_HingeConstraint_GetLocalSpacePoint2")
	jph_hinge_constraint_get_local_space_point2 :: proc "c" (constraint: JPH_HingeConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_HingeConstraint_GetLocalSpaceHingeAxis1")
	jph_hinge_constraint_get_local_space_hinge_axis1 :: proc "c" (constraint: JPH_HingeConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_HingeConstraint_GetLocalSpaceHingeAxis2")
	jph_hinge_constraint_get_local_space_hinge_axis2 :: proc "c" (constraint: JPH_HingeConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_HingeConstraint_GetLocalSpaceNormalAxis1")
	jph_hinge_constraint_get_local_space_normal_axis1 :: proc "c" (constraint: JPH_HingeConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_HingeConstraint_GetLocalSpaceNormalAxis2")
	jph_hinge_constraint_get_local_space_normal_axis2 :: proc "c" (constraint: JPH_HingeConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_HingeConstraint_GetCurrentAngle")
	jph_hinge_constraint_get_current_angle :: proc "c" (constraint: JPH_HingeConstraint) -> f32 ---

	@(link_name="JPH_HingeConstraint_SetMaxFrictionTorque")
	jph_hinge_constraint_set_max_friction_torque :: proc "c" (constraint: JPH_HingeConstraint, frictionTorque: f32) ---

	@(link_name="JPH_HingeConstraint_GetMaxFrictionTorque")
	jph_hinge_constraint_get_max_friction_torque :: proc "c" (constraint: JPH_HingeConstraint) -> f32 ---

	@(link_name="JPH_HingeConstraint_SetMotorSettings")
	jph_hinge_constraint_set_motor_settings :: proc "c" (constraint: JPH_HingeConstraint, settings: ^JPH_MotorSettings) ---

	@(link_name="JPH_HingeConstraint_GetMotorSettings")
	jph_hinge_constraint_get_motor_settings :: proc "c" (constraint: JPH_HingeConstraint, result: ^JPH_MotorSettings) ---

	@(link_name="JPH_HingeConstraint_SetMotorState")
	jph_hinge_constraint_set_motor_state :: proc "c" (constraint: JPH_HingeConstraint, state: JPH_MotorState) ---

	@(link_name="JPH_HingeConstraint_GetMotorState")
	jph_hinge_constraint_get_motor_state :: proc "c" (constraint: JPH_HingeConstraint) -> JPH_MotorState ---

	@(link_name="JPH_HingeConstraint_SetTargetAngularVelocity")
	jph_hinge_constraint_set_target_angular_velocity :: proc "c" (constraint: JPH_HingeConstraint, angularVelocity: f32) ---

	@(link_name="JPH_HingeConstraint_GetTargetAngularVelocity")
	jph_hinge_constraint_get_target_angular_velocity :: proc "c" (constraint: JPH_HingeConstraint) -> f32 ---

	@(link_name="JPH_HingeConstraint_SetTargetAngle")
	jph_hinge_constraint_set_target_angle :: proc "c" (constraint: JPH_HingeConstraint, angle: f32) ---

	@(link_name="JPH_HingeConstraint_GetTargetAngle")
	jph_hinge_constraint_get_target_angle :: proc "c" (constraint: JPH_HingeConstraint) -> f32 ---

	@(link_name="JPH_HingeConstraint_SetLimits")
	jph_hinge_constraint_set_limits :: proc "c" (constraint: JPH_HingeConstraint, inLimitsMin: f32, inLimitsMax: f32) ---

	@(link_name="JPH_HingeConstraint_GetLimitsMin")
	jph_hinge_constraint_get_limits_min :: proc "c" (constraint: JPH_HingeConstraint) -> f32 ---

	@(link_name="JPH_HingeConstraint_GetLimitsMax")
	jph_hinge_constraint_get_limits_max :: proc "c" (constraint: JPH_HingeConstraint) -> f32 ---

	@(link_name="JPH_HingeConstraint_HasLimits")
	jph_hinge_constraint_has_limits :: proc "c" (constraint: JPH_HingeConstraint) -> bool ---

	@(link_name="JPH_HingeConstraint_GetLimitsSpringSettings")
	jph_hinge_constraint_get_limits_spring_settings :: proc "c" (constraint: JPH_HingeConstraint, result: ^JPH_SpringSettings) ---

	@(link_name="JPH_HingeConstraint_SetLimitsSpringSettings")
	jph_hinge_constraint_set_limits_spring_settings :: proc "c" (constraint: JPH_HingeConstraint, settings: ^JPH_SpringSettings) ---

	@(link_name="JPH_HingeConstraint_GetTotalLambdaPosition")
	jph_hinge_constraint_get_total_lambda_position :: proc "c" (constraint: JPH_HingeConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_HingeConstraint_GetTotalLambdaRotation")
	jph_hinge_constraint_get_total_lambda_rotation :: proc "c" (constraint: JPH_HingeConstraint, rotation: ^f32) ---

	@(link_name="JPH_HingeConstraint_GetTotalLambdaRotationLimits")
	jph_hinge_constraint_get_total_lambda_rotation_limits :: proc "c" (constraint: JPH_HingeConstraint) -> f32 ---

	@(link_name="JPH_HingeConstraint_GetTotalLambdaMotor")
	jph_hinge_constraint_get_total_lambda_motor :: proc "c" (constraint: JPH_HingeConstraint) -> f32 ---


	// --- SliderConstraint ---

	@(link_name="JPH_SliderConstraintSettings_Init")
	jph_slider_constraint_settings_init :: proc "c" (settings: ^JPH_SliderConstraintSettings) ---

	@(link_name="JPH_SliderConstraintSettings_SetSliderAxis")
	jph_slider_constraint_settings_set_slider_axis :: proc "c" (settings: ^JPH_SliderConstraintSettings, axis: ^JPH_Vec3) ---

	@(link_name="JPH_SliderConstraint_Create")
	jph_slider_constraint_create :: proc "c" (settings: ^JPH_SliderConstraintSettings, body1: JPH_Body, body2: JPH_Body) -> JPH_SliderConstraint ---

	@(link_name="JPH_SliderConstraint_GetSettings")
	jph_slider_constraint_get_settings :: proc "c" (constraint: JPH_SliderConstraint, settings: ^JPH_SliderConstraintSettings) ---

	@(link_name="JPH_SliderConstraint_GetCurrentPosition")
	jph_slider_constraint_get_current_position :: proc "c" (constraint: JPH_SliderConstraint) -> f32 ---

	@(link_name="JPH_SliderConstraint_SetMaxFrictionForce")
	jph_slider_constraint_set_max_friction_force :: proc "c" (constraint: JPH_SliderConstraint, frictionForce: f32) ---

	@(link_name="JPH_SliderConstraint_GetMaxFrictionForce")
	jph_slider_constraint_get_max_friction_force :: proc "c" (constraint: JPH_SliderConstraint) -> f32 ---

	@(link_name="JPH_SliderConstraint_SetMotorSettings")
	jph_slider_constraint_set_motor_settings :: proc "c" (constraint: JPH_SliderConstraint, settings: ^JPH_MotorSettings) ---

	@(link_name="JPH_SliderConstraint_GetMotorSettings")
	jph_slider_constraint_get_motor_settings :: proc "c" (constraint: JPH_SliderConstraint, result: ^JPH_MotorSettings) ---

	@(link_name="JPH_SliderConstraint_SetMotorState")
	jph_slider_constraint_set_motor_state :: proc "c" (constraint: JPH_SliderConstraint, state: JPH_MotorState) ---

	@(link_name="JPH_SliderConstraint_GetMotorState")
	jph_slider_constraint_get_motor_state :: proc "c" (constraint: JPH_SliderConstraint) -> JPH_MotorState ---

	@(link_name="JPH_SliderConstraint_SetTargetVelocity")
	jph_slider_constraint_set_target_velocity :: proc "c" (constraint: JPH_SliderConstraint, velocity: f32) ---

	@(link_name="JPH_SliderConstraint_GetTargetVelocity")
	jph_slider_constraint_get_target_velocity :: proc "c" (constraint: JPH_SliderConstraint) -> f32 ---

	@(link_name="JPH_SliderConstraint_SetTargetPosition")
	jph_slider_constraint_set_target_position :: proc "c" (constraint: JPH_SliderConstraint, position: f32) ---

	@(link_name="JPH_SliderConstraint_GetTargetPosition")
	jph_slider_constraint_get_target_position :: proc "c" (constraint: JPH_SliderConstraint) -> f32 ---

	@(link_name="JPH_SliderConstraint_SetLimits")
	jph_slider_constraint_set_limits :: proc "c" (constraint: JPH_SliderConstraint, inLimitsMin: f32, inLimitsMax: f32) ---

	@(link_name="JPH_SliderConstraint_GetLimitsMin")
	jph_slider_constraint_get_limits_min :: proc "c" (constraint: JPH_SliderConstraint) -> f32 ---

	@(link_name="JPH_SliderConstraint_GetLimitsMax")
	jph_slider_constraint_get_limits_max :: proc "c" (constraint: JPH_SliderConstraint) -> f32 ---

	@(link_name="JPH_SliderConstraint_HasLimits")
	jph_slider_constraint_has_limits :: proc "c" (constraint: JPH_SliderConstraint) -> bool ---

	@(link_name="JPH_SliderConstraint_GetLimitsSpringSettings")
	jph_slider_constraint_get_limits_spring_settings :: proc "c" (constraint: JPH_SliderConstraint, result: ^JPH_SpringSettings) ---

	@(link_name="JPH_SliderConstraint_SetLimitsSpringSettings")
	jph_slider_constraint_set_limits_spring_settings :: proc "c" (constraint: JPH_SliderConstraint, settings: ^JPH_SpringSettings) ---

	@(link_name="JPH_SliderConstraint_GetTotalLambdaPosition")
	jph_slider_constraint_get_total_lambda_position :: proc "c" (constraint: JPH_SliderConstraint, position: ^f32) ---

	@(link_name="JPH_SliderConstraint_GetTotalLambdaPositionLimits")
	jph_slider_constraint_get_total_lambda_position_limits :: proc "c" (constraint: JPH_SliderConstraint) -> f32 ---

	@(link_name="JPH_SliderConstraint_GetTotalLambdaRotation")
	jph_slider_constraint_get_total_lambda_rotation :: proc "c" (constraint: JPH_SliderConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SliderConstraint_GetTotalLambdaMotor")
	jph_slider_constraint_get_total_lambda_motor :: proc "c" (constraint: JPH_SliderConstraint) -> f32 ---

	// --- ConeConstraint ---

	@(link_name="JPH_ConeConstraintSettings_Init")
	jph_cone_constraint_settings_init :: proc "c" (settings: ^JPH_ConeConstraintSettings) ---

	@(link_name="JPH_ConeConstraint_Create")
	jph_cone_constraint_create :: proc "c" (settings: ^JPH_ConeConstraintSettings, body1: JPH_Body, body2: JPH_Body) -> JPH_ConeConstraint ---

	@(link_name="JPH_ConeConstraint_GetSettings")
	jph_cone_constraint_get_settings :: proc "c" (constraint: JPH_ConeConstraint, settings: ^JPH_ConeConstraintSettings) ---

	@(link_name="JPH_ConeConstraint_SetHalfConeAngle")
	jph_cone_constraint_set_half_cone_angle :: proc "c" (constraint: JPH_ConeConstraint, halfConeAngle: f32) ---

	@(link_name="JPH_ConeConstraint_GetCosHalfConeAngle")
	jph_cone_constraint_get_cos_half_cone_angle :: proc "c" (constraint: JPH_ConeConstraint) -> f32 ---

	@(link_name="JPH_ConeConstraint_GetTotalLambdaPosition")
	jph_cone_constraint_get_total_lambda_position :: proc "c" (constraint: JPH_ConeConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_ConeConstraint_GetTotalLambdaRotation")
	jph_cone_constraint_get_total_lambda_rotation :: proc "c" (constraint: JPH_ConeConstraint) -> f32 ---

	// --- SwingTwistConstraint ---

	@(link_name="JPH_SwingTwistConstraintSettings_Init")
	jph_swing_twist_constraint_settings_init :: proc "c" (settings: ^JPH_SwingTwistConstraintSettings) ---

	@(link_name="JPH_SwingTwistConstraint_Create")
	jph_swing_twist_constraint_create :: proc "c" (settings: ^JPH_SwingTwistConstraintSettings, body1: JPH_Body, body2: JPH_Body) -> JPH_SwingTwistConstraint ---

	@(link_name="JPH_SwingTwistConstraint_GetSettings")
	jph_swing_twist_constraint_get_settings :: proc "c" (constraint: JPH_SwingTwistConstraint, settings: ^JPH_SwingTwistConstraintSettings) ---

	@(link_name="JPH_SwingTwistConstraint_GetNormalHalfConeAngle")
	jph_swing_twist_constraint_get_normal_half_cone_angle :: proc "c" (constraint: JPH_SwingTwistConstraint) -> f32 ---

	@(link_name="JPH_SwingTwistConstraint_GetTotalLambdaPosition")
	jph_swing_twist_constraint_get_total_lambda_position :: proc "c" (constraint: JPH_SwingTwistConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SwingTwistConstraint_GetTotalLambdaTwist")
	jph_swing_twist_constraint_get_total_lambda_twist :: proc "c" (constraint: JPH_SwingTwistConstraint) -> f32 ---

	@(link_name="JPH_SwingTwistConstraint_GetTotalLambdaSwingY")
	jph_swing_twist_constraint_get_total_lambda_swing_y :: proc "c" (constraint: JPH_SwingTwistConstraint) -> f32 ---

	@(link_name="JPH_SwingTwistConstraint_GetTotalLambdaSwingZ")
	jph_swing_twist_constraint_get_total_lambda_swing_z :: proc "c" (constraint: JPH_SwingTwistConstraint) -> f32 ---

	@(link_name="JPH_SwingTwistConstraint_GetTotalLambdaMotor")
	jph_swing_twist_constraint_get_total_lambda_motor :: proc "c" (constraint: JPH_SwingTwistConstraint, result: ^JPH_Vec3) ---

	// --- SixDOFConstraint ---

	@(link_name="JPH_SixDOFConstraintSettings_Init")
	jph_six_dof_constraint_settings_init :: proc "c" (settings: ^JPH_SixDOFConstraintSettings) ---

	@(link_name="JPH_SixDOFConstraintSettings_MakeFreeAxis")
	jph_six_dof_constraint_settings_make_free_axis :: proc "c" (settings: ^JPH_SixDOFConstraintSettings, axis: JPH_SixDOFConstraintAxis) ---

	@(link_name="JPH_SixDOFConstraintSettings_IsFreeAxis")
	jph_six_dof_constraint_settings_is_free_axis :: proc "c" (settings: JPH_SixDOFConstraintSettings, axis: JPH_SixDOFConstraintAxis) -> bool ---

	@(link_name="JPH_SixDOFConstraintSettings_MakeFixedAxis")
	jph_six_dof_constraint_settings_make_fixed_axis :: proc "c" (settings: ^JPH_SixDOFConstraintSettings, axis: JPH_SixDOFConstraintAxis) ---

	@(link_name="JPH_SixDOFConstraintSettings_IsFixedAxis")
	jph_six_dof_constraint_settings_is_fixed_axis :: proc "c" (settings: JPH_SixDOFConstraintSettings, axis: JPH_SixDOFConstraintAxis) -> bool ---

	@(link_name="JPH_SixDOFConstraintSettings_SetLimitedAxis")
	jph_six_dof_constraint_settings_set_limited_axis :: proc "c" (settings: ^JPH_SixDOFConstraintSettings, axis: JPH_SixDOFConstraintAxis, min: f32, max: f32) ---

	@(link_name="JPH_SixDOFConstraint_Create")
	jph_six_dof_constraint_create :: proc "c" (settings: ^JPH_SixDOFConstraintSettings, body1: JPH_Body, body2: JPH_Body) -> JPH_SixDOFConstraint ---

	@(link_name="JPH_SixDOFConstraint_GetSettings")
	jph_six_dof_constraint_get_settings :: proc "c" (constraint: JPH_SixDOFConstraint, settings: ^JPH_SixDOFConstraintSettings) ---

	@(link_name="JPH_SixDOFConstraint_GetLimitsMin")
	jph_six_dof_constraint_get_limits_min :: proc "c" (constraint: JPH_SixDOFConstraint, axis: JPH_SixDOFConstraintAxis) -> f32 ---

	@(link_name="JPH_SixDOFConstraint_GetLimitsMax")
	jph_six_dof_constraint_get_limits_max :: proc "c" (constraint: JPH_SixDOFConstraint, axis: JPH_SixDOFConstraintAxis) -> f32 ---

	@(link_name="JPH_SixDOFConstraint_GetTotalLambdaPosition")
	jph_six_dof_constraint_get_total_lambda_position :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetTotalLambdaRotation")
	jph_six_dof_constraint_get_total_lambda_rotation :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetTotalLambdaMotorTranslation")
	jph_six_dof_constraint_get_total_lambda_motor_translation :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetTotalLambdaMotorRotation")
	jph_six_dof_constraint_get_total_lambda_motor_rotation :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetTranslationLimitsMin")
	jph_six_dof_constraint_get_translation_limits_min :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetTranslationLimitsMax")
	jph_six_dof_constraint_get_translation_limits_max :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetRotationLimitsMin")
	jph_six_dof_constraint_get_rotation_limits_min :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetRotationLimitsMax")
	jph_six_dof_constraint_get_rotation_limits_max :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_IsFixedAxis")
	jph_six_dof_constraint_is_fixed_axis :: proc "c" (constraint: JPH_SixDOFConstraint, axis: JPH_SixDOFConstraintAxis) -> bool ---

	@(link_name="JPH_SixDOFConstraint_IsFreeAxis")
	jph_six_dof_constraint_is_free_axis :: proc "c" (constraint: JPH_SixDOFConstraint, axis: JPH_SixDOFConstraintAxis) -> bool ---

	@(link_name="JPH_SixDOFConstraint_GetLimitsSpringSettings")
	jph_six_dof_constraint_get_limits_spring_settings :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_SpringSettings, axis: JPH_SixDOFConstraintAxis) ---

	@(link_name="JPH_SixDOFConstraint_SetLimitsSpringSettings")
	jph_six_dof_constraint_set_limits_spring_settings :: proc "c" (constraint: JPH_SixDOFConstraint, settings: ^JPH_SpringSettings, axis: JPH_SixDOFConstraintAxis) ---

	@(link_name="JPH_SixDOFConstraint_SetMaxFriction")
	jph_six_dof_constraint_set_max_friction :: proc "c" (constraint: JPH_SixDOFConstraint, axis: JPH_SixDOFConstraintAxis, inFriction: f32) ---

	@(link_name="JPH_SixDOFConstraint_GetMaxFriction")
	jph_six_dof_constraint_get_max_friction :: proc "c" (constraint: JPH_SixDOFConstraint, axis: JPH_SixDOFConstraintAxis) -> f32 ---

	@(link_name="JPH_SixDOFConstraint_GetRotationInConstraintSpace")
	jph_six_dof_constraint_get_rotation_in_constraint_space :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Quat) ---

	@(link_name="JPH_SixDOFConstraint_GetMotorSettings")
	jph_six_dof_constraint_get_motor_settings :: proc "c" (constraint: JPH_SixDOFConstraint, axis: JPH_SixDOFConstraintAxis, settings: ^JPH_MotorSettings) ---

	@(link_name="JPH_SixDOFConstraint_SetMotorState")
	jph_six_dof_constraint_set_motor_state :: proc "c" (constraint: JPH_SixDOFConstraint, axis: JPH_SixDOFConstraintAxis, state: JPH_MotorState) ---

	@(link_name="JPH_SixDOFConstraint_GetMotorState")
	jph_six_dof_constraint_get_motor_state :: proc "c" (constraint: JPH_SixDOFConstraint, axis: JPH_SixDOFConstraintAxis) -> JPH_MotorState ---

	@(link_name="JPH_SixDOFConstraint_SetTargetVelocityCS")
	jph_six_dof_constraint_set_target_velocity_cs :: proc "c" (constraint: JPH_SixDOFConstraint, inVelocity: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetTargetVelocityCS")
	jph_six_dof_constraint_get_target_velocity_cs :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_SetTargetAngularVelocityCS")
	jph_six_dof_constraint_set_target_angular_velocity_cs :: proc "c" (constraint: JPH_SixDOFConstraint, inAngularVelocity: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetTargetAngularVelocityCS")
	jph_six_dof_constraint_get_target_angular_velocity_cs :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_SetTargetPositionCS")
	jph_six_dof_constraint_set_target_position_cs :: proc "c" (constraint: JPH_SixDOFConstraint, inPosition: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_GetTargetPositionCS")
	jph_six_dof_constraint_get_target_position_cs :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_SixDOFConstraint_SetTargetOrientationCS")
	jph_six_dof_constraint_set_target_orientation_cs :: proc "c" (constraint: JPH_SixDOFConstraint, inOrientation: ^JPH_Quat) ---

	@(link_name="JPH_SixDOFConstraint_GetTargetOrientationCS")
	jph_six_dof_constraint_get_target_orientation_cs :: proc "c" (constraint: JPH_SixDOFConstraint, result: ^JPH_Quat) ---

	@(link_name="JPH_SixDOFConstraint_SetTargetOrientationBS")
	jph_six_dof_constraint_set_target_orientation_bs :: proc "c" (constraint: JPH_SixDOFConstraint, inOrientation: ^JPH_Quat) ---

	// --- GearConstraint ---

	@(link_name="JPH_GearConstraintSettings_Init")
	jph_gear_constraint_settings_init :: proc "c" (settings: ^JPH_GearConstraintSettings) ---

	@(link_name="JPH_GearConstraint_Create")
	jph_gear_constraint_create :: proc "c" (settings: ^JPH_GearConstraintSettings, body1: JPH_Body, body2: JPH_Body) -> JPH_GearConstraint ---

	@(link_name="JPH_GearConstraint_GetSettings")
	jph_gear_constraint_get_settings :: proc "c" (constraint: JPH_GearConstraint, settings: ^JPH_GearConstraintSettings) ---

	@(link_name="JPH_GearConstraint_SetConstraints")
	jph_gear_constraint_set_constraints :: proc "c" (constraint: JPH_GearConstraint, gear1: JPH_Constraint, gear2: JPH_Constraint) ---

	@(link_name="JPH_GearConstraint_GetTotalLambda")
	jph_gear_constraint_get_total_lambda :: proc "c" (constraint: JPH_GearConstraint) -> f32 ---


	// --- BodyInterface ---

	@(link_name="JPH_BodyInterface_DestroyBody")
	jph_body_interface_destroy_body :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) ---

	@(link_name="JPH_BodyInterface_CreateAndAddBody")
	jph_body_interface_create_and_add_body :: proc "c" (bodyInterface: JPH_BodyInterface, settings: JPH_BodyCreationSettings, activationMode: JPH_Activation) -> JPH_BodyID ---

	@(link_name="JPH_BodyInterface_CreateBody")
	jph_body_interface_create_body :: proc "c" (bodyInterface: JPH_BodyInterface, settings: JPH_BodyCreationSettings) -> JPH_Body ---

	@(link_name="JPH_BodyInterface_CreateBodyWithID")
	jph_body_interface_create_body_with_id :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID, settings: JPH_BodyCreationSettings) -> JPH_Body ---

	@(link_name="JPH_BodyInterface_CreateBodyWithoutID")
	jph_body_interface_create_body_without_id :: proc "c" (bodyInterface: JPH_BodyInterface, settings: JPH_BodyCreationSettings) -> JPH_Body ---

	@(link_name="JPH_BodyInterface_DestroyBodyWithoutID")
	jph_body_interface_destroy_body_without_id :: proc "c" (bodyInterface: JPH_BodyInterface, body: JPH_Body) ---

	@(link_name="JPH_BodyInterface_AssignBodyID")
	jph_body_interface_assign_body_id :: proc "c" (bodyInterface: JPH_BodyInterface, body: JPH_Body) -> bool ---

	@(link_name="JPH_BodyInterface_AssignBodyID2")
	jph_body_interface_assign_body_id2 :: proc "c" (bodyInterface: JPH_BodyInterface, body: JPH_Body, bodyID: JPH_BodyID) -> bool ---

	@(link_name="JPH_BodyInterface_UnassignBodyID")
	jph_body_interface_unassign_body_id :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) -> JPH_Body ---

	@(link_name="JPH_BodyInterface_CreateSoftBody")
	jph_body_interface_create_soft_body :: proc "c" (bodyInterface: JPH_BodyInterface, settings: JPH_SoftBodyCreationSettings) -> JPH_Body ---

	@(link_name="JPH_BodyInterface_CreateSoftBodyWithID")
	jph_body_interface_create_soft_body_with_id :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID, settings: JPH_SoftBodyCreationSettings) -> JPH_Body ---

	@(link_name="JPH_BodyInterface_CreateSoftBodyWithoutID")
	jph_body_interface_create_soft_body_without_id :: proc "c" (bodyInterface: JPH_BodyInterface, settings: JPH_SoftBodyCreationSettings) -> JPH_Body ---

	@(link_name="JPH_BodyInterface_CreateAndAddSoftBody")
	jph_body_interface_create_and_add_soft_body :: proc "c" (bodyInterface: JPH_BodyInterface, settings: JPH_SoftBodyCreationSettings, activationMode: JPH_Activation) -> JPH_BodyID ---

	@(link_name="JPH_BodyInterface_AddBody")
	jph_body_interface_add_body :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID, activationMode: JPH_Activation) ---

	@(link_name="JPH_BodyInterface_RemoveBody")
	jph_body_interface_remove_body :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) ---

	@(link_name="JPH_BodyInterface_RemoveAndDestroyBody")
	jph_body_interface_remove_and_destroy_body :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) ---

	@(link_name="JPH_BodyInterface_IsAdded")
	jph_body_interface_is_added :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) -> bool ---

	@(link_name="JPH_BodyInterface_GetBodyType")
	jph_body_interface_get_body_type :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) -> JPH_BodyType ---

	@(link_name="JPH_BodyInterface_SetLinearVelocity")
	jph_body_interface_set_linear_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_GetLinearVelocity")
	jph_body_interface_get_linear_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_GetCenterOfMassPosition")
	jph_body_interface_get_center_of_mass_position :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID, position: ^JPH_RVec3) ---

	@(link_name="JPH_BodyInterface_GetMotionType")
	jph_body_interface_get_motion_type :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) -> JPH_MotionType ---

	@(link_name="JPH_BodyInterface_SetMotionType")
	jph_body_interface_set_motion_type :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID, motionType: JPH_MotionType, activationMode: JPH_Activation) ---

	@(link_name="JPH_BodyInterface_GetRestitution")
	jph_body_interface_get_restitution :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) -> f32 ---

	@(link_name="JPH_BodyInterface_SetRestitution")
	jph_body_interface_set_restitution :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID, restitution: f32) ---

	@(link_name="JPH_BodyInterface_GetFriction")
	jph_body_interface_get_friction :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) -> f32 ---

	@(link_name="JPH_BodyInterface_SetFriction")
	jph_body_interface_set_friction :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID, friction: f32) ---

	@(link_name="JPH_BodyInterface_SetPosition")
	jph_body_interface_set_position :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, position: ^JPH_RVec3, activationMode: JPH_Activation) ---

	@(link_name="JPH_BodyInterface_GetPosition")
	jph_body_interface_get_position :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, result: ^JPH_RVec3) ---

	@(link_name="JPH_BodyInterface_SetRotation")
	jph_body_interface_set_rotation :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, rotation: ^JPH_Quat, activationMode: JPH_Activation) ---

	@(link_name="JPH_BodyInterface_GetRotation")
	jph_body_interface_get_rotation :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, result: ^JPH_Quat) ---

	@(link_name="JPH_BodyInterface_SetPositionAndRotation")
	jph_body_interface_set_position_and_rotation :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, position: ^JPH_RVec3, rotation: ^JPH_Quat, activationMode: JPH_Activation) ---

	@(link_name="JPH_BodyInterface_SetPositionAndRotationWhenChanged")
	jph_body_interface_set_position_and_rotation_when_changed :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, position: ^JPH_RVec3, rotation: ^JPH_Quat, activationMode: JPH_Activation) ---

	@(link_name="JPH_BodyInterface_GetPositionAndRotation")
	jph_body_interface_get_position_and_rotation :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, position: ^JPH_RVec3, rotation: ^JPH_Quat) ---

	@(link_name="JPH_BodyInterface_SetPositionRotationAndVelocity")
	jph_body_interface_set_position_rotation_and_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, position: ^JPH_RVec3, rotation: ^JPH_Quat, linearVelocity: ^JPH_Vec3, angularVelocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_GetCollisionGroup")
	jph_body_interface_get_collision_group :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, result: ^JPH_CollisionGroup) ---

	@(link_name="JPH_BodyInterface_SetCollisionGroup")
	jph_body_interface_set_collision_group :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, group: ^JPH_CollisionGroup) ---

	@(link_name="JPH_BodyInterface_GetShape")
	jph_body_interface_get_shape :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) -> JPH_Shape ---

	@(link_name="JPH_BodyInterface_SetShape")
	jph_body_interface_set_shape :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, shape: JPH_Shape, updateMassProperties: bool, activationMode: JPH_Activation) ---

	@(link_name="JPH_BodyInterface_NotifyShapeChanged")
	jph_body_interface_notify_shape_changed :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, previousCenterOfMass: ^JPH_Vec3, updateMassProperties: bool, activationMode: JPH_Activation) ---

	@(link_name="JPH_BodyInterface_ActivateBody")
	jph_body_interface_activate_body :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) ---

	@(link_name="JPH_BodyInterface_DeactivateBody")
	jph_body_interface_deactivate_body :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) ---

	@(link_name="JPH_BodyInterface_IsActive")
	jph_body_interface_is_active :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) -> bool ---

	@(link_name="JPH_BodyInterface_ResetSleepTimer")
	jph_body_interface_reset_sleep_timer :: proc "c" (bodyInterface: JPH_BodyInterface, bodyID: JPH_BodyID) ---

	@(link_name="JPH_BodyInterface_GetObjectLayer")
	jph_body_interface_get_object_layer :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) -> JPH_ObjectLayer ---

	@(link_name="JPH_BodyInterface_SetObjectLayer")
	jph_body_interface_set_object_layer :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, layer: JPH_ObjectLayer) ---

	@(link_name="JPH_BodyInterface_GetWorldTransform")
	jph_body_interface_get_world_transform :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, result: ^JPH_RMat4) ---

	@(link_name="JPH_BodyInterface_GetCenterOfMassTransform")
	jph_body_interface_get_center_of_mass_transform :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, result: ^JPH_RMat4) ---

	@(link_name="JPH_BodyInterface_MoveKinematic")
	jph_body_interface_move_kinematic :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, targetPosition: ^JPH_RVec3, targetRotation: ^JPH_Quat, deltaTime: f32) ---

	@(link_name="JPH_BodyInterface_ApplyBuoyancyImpulse")
	jph_body_interface_apply_buoyancy_impulse :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, surfacePosition: ^JPH_RVec3, surfaceNormal: ^JPH_Vec3, buoyancy: f32, linearDrag: f32, angularDrag: f32, fluidVelocity: ^JPH_Vec3, gravity: ^JPH_Vec3, deltaTime: f32) -> bool ---

	@(link_name="JPH_BodyInterface_SetLinearAndAngularVelocity")
	jph_body_interface_set_linear_and_angular_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, linearVelocity: ^JPH_Vec3, angularVelocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_GetLinearAndAngularVelocity")
	jph_body_interface_get_linear_and_angular_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, linearVelocity: ^JPH_Vec3, angularVelocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_AddLinearVelocity")
	jph_body_interface_add_linear_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, linearVelocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_AddLinearAndAngularVelocity")
	jph_body_interface_add_linear_and_angular_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, linearVelocity: ^JPH_Vec3, angularVelocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_SetAngularVelocity")
	jph_body_interface_set_angular_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, angularVelocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_GetAngularVelocity")
	jph_body_interface_get_angular_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, angularVelocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_GetPointVelocity")
	jph_body_interface_get_point_velocity :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, point: ^JPH_RVec3, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_AddForce")
	jph_body_interface_add_force :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, force: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_AddForce2")
	jph_body_interface_add_force2 :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, force: ^JPH_Vec3, point: ^JPH_RVec3) ---

	@(link_name="JPH_BodyInterface_AddTorque")
	jph_body_interface_add_torque :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, torque: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_AddForceAndTorque")
	jph_body_interface_add_force_and_torque :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, force: ^JPH_Vec3, torque: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_AddImpulse")
	jph_body_interface_add_impulse :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, impulse: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_AddImpulse2")
	jph_body_interface_add_impulse2 :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, impulse: ^JPH_Vec3, point: ^JPH_RVec3) ---

	@(link_name="JPH_BodyInterface_AddAngularImpulse")
	jph_body_interface_add_angular_impulse :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, angularImpulse: ^JPH_Vec3) ---

	@(link_name="JPH_BodyInterface_SetMotionQuality")
	jph_body_interface_set_motion_quality :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, quality: JPH_MotionQuality) ---

	@(link_name="JPH_BodyInterface_GetMotionQuality")
	jph_body_interface_get_motion_quality :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) -> JPH_MotionQuality ---

	@(link_name="JPH_BodyInterface_GetInverseInertia")
	jph_body_interface_get_inverse_inertia :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, result: ^JPH_Mat4) ---

	@(link_name="JPH_BodyInterface_SetGravityFactor")
	jph_body_interface_set_gravity_factor :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, value: f32) ---

	@(link_name="JPH_BodyInterface_GetGravityFactor")
	jph_body_interface_get_gravity_factor :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) -> f32 ---

	@(link_name="JPH_BodyInterface_SetUseManifoldReduction")
	jph_body_interface_set_use_manifold_reduction :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, value: bool) ---

	@(link_name="JPH_BodyInterface_GetUseManifoldReduction")
	jph_body_interface_get_use_manifold_reduction :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) -> bool ---

	@(link_name="JPH_BodyInterface_SetUserData")
	jph_body_interface_set_user_data :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, inUserData: u64) ---

	@(link_name="JPH_BodyInterface_GetUserData")
	jph_body_interface_get_user_data :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) -> u64 ---

	@(link_name="JPH_BodyInterface_SetIsSensor")
	jph_body_interface_set_is_sensor :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, value: bool) ---

	@(link_name="JPH_BodyInterface_IsSensor")
	jph_body_interface_is_sensor :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) -> bool ---

	@(link_name="JPH_BodyInterface_GetMaterial")
	jph_body_interface_get_material :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID, subShapeID: JPH_SubShapeID) -> JPH_PhysicsMaterial ---

	@(link_name="JPH_BodyInterface_InvalidateContactCache")
	jph_body_interface_invalidate_contact_cache :: proc "c" (bodyInterface: JPH_BodyInterface, bodyId: JPH_BodyID) ---

	@(link_name="JPH_BodyInterface_ActivateBodies")
	jph_body_interface_activate_bodies :: proc "c" (bodyInterface: JPH_BodyInterface, bodyIDs: ^JPH_BodyID, count: u32) ---

	@(link_name="JPH_BodyInterface_DeactivateBodies")
	jph_body_interface_deactivate_bodies :: proc "c" (bodyInterface: JPH_BodyInterface, bodyIDs: ^JPH_BodyID, count: u32) ---

	@(link_name="JPH_BodyInterface_ActivateBodiesInAABox")
	jph_body_interface_activate_bodies_in_aa_box :: proc "c" (bodyInterface: JPH_BodyInterface, box: ^JPH_AABox, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter) ---


	// --- BodyLockInterface ---

	@(link_name="JPH_BodyLockInterface_LockRead")
	jph_body_lock_interface_lock_read :: proc "c" (lockInterface: JPH_BodyLockInterface, bodyID: JPH_BodyID, outLock: ^JPH_BodyLockRead) ---

	@(link_name="JPH_BodyLockInterface_UnlockRead")
	jph_body_lock_interface_unlock_read :: proc "c" (lockInterface: JPH_BodyLockInterface, ioLock: ^JPH_BodyLockRead) ---

	@(link_name="JPH_BodyLockInterface_LockWrite")
	jph_body_lock_interface_lock_write :: proc "c" (lockInterface: JPH_BodyLockInterface, bodyID: JPH_BodyID, outLock: ^JPH_BodyLockWrite) ---

	@(link_name="JPH_BodyLockInterface_UnlockWrite")
	jph_body_lock_interface_unlock_write :: proc "c" (lockInterface: JPH_BodyLockInterface, ioLock: ^JPH_BodyLockWrite) ---

	@(link_name="JPH_BodyLockInterface_LockMultiRead")
	jph_body_lock_interface_lock_multi_read :: proc "c" (lockInterface: JPH_BodyLockInterface, bodyIDs: ^JPH_BodyID, count: u32) -> JPH_BodyLockMultiRead ---

	@(link_name="JPH_BodyLockMultiRead_Destroy")
	jph_body_lock_multi_read_destroy :: proc "c" (ioLock: JPH_BodyLockMultiRead) ---

	@(link_name="JPH_BodyLockMultiRead_GetBody")
	jph_body_lock_multi_read_get_body :: proc "c" (ioLock: JPH_BodyLockMultiRead, bodyIndex: u32) -> ^JPH_Body ---

	@(link_name="JPH_BodyLockInterface_LockMultiWrite")
	jph_body_lock_interface_lock_multi_write :: proc "c" (lockInterface: JPH_BodyLockInterface, bodyIDs: ^JPH_BodyID, count: u32) -> JPH_BodyLockMultiWrite ---

	@(link_name="JPH_BodyLockMultiWrite_Destroy")
	jph_body_lock_multi_write_destroy :: proc "c" (ioLock: JPH_BodyLockMultiWrite) ---

	@(link_name="JPH_BodyLockMultiWrite_GetBody")
	jph_body_lock_multi_write_get_body :: proc "c" (ioLock: JPH_BodyLockMultiWrite, bodyIndex: u32) -> JPH_Body ---

	// --- MotionProperties ---

	@(link_name="JPH_MotionProperties_GetAllowedDOFs")
	jph_motion_properties_get_allowed_do_fs :: proc "c" (properties: JPH_MotionProperties) -> JPH_AllowedDOFs ---

	@(link_name="JPH_MotionProperties_SetLinearDamping")
	jph_motion_properties_set_linear_damping :: proc "c" (properties: JPH_MotionProperties, damping: f32) ---

	@(link_name="JPH_MotionProperties_GetLinearDamping")
	jph_motion_properties_get_linear_damping :: proc "c" (properties: JPH_MotionProperties) -> f32 ---

	@(link_name="JPH_MotionProperties_SetAngularDamping")
	jph_motion_properties_set_angular_damping :: proc "c" (properties: JPH_MotionProperties, damping: f32) ---

	@(link_name="JPH_MotionProperties_GetAngularDamping")
	jph_motion_properties_get_angular_damping :: proc "c" (properties: JPH_MotionProperties) -> f32 ---

	@(link_name="JPH_MotionProperties_SetMassProperties")
	jph_motion_properties_set_mass_properties :: proc "c" (properties: JPH_MotionProperties, allowedDOFs: JPH_AllowedDOFs, massProperties: ^JPH_MassProperties) ---

	@(link_name="JPH_MotionProperties_GetInverseMassUnchecked")
	jph_motion_properties_get_inverse_mass_unchecked :: proc "c" (properties: JPH_MotionProperties) -> f32 ---

	@(link_name="JPH_MotionProperties_SetInverseMass")
	jph_motion_properties_set_inverse_mass :: proc "c" (properties: JPH_MotionProperties, inverseMass: f32) ---

	@(link_name="JPH_MotionProperties_GetInverseInertiaDiagonal")
	jph_motion_properties_get_inverse_inertia_diagonal :: proc "c" (properties: JPH_MotionProperties, result: ^JPH_Vec3) ---

	@(link_name="JPH_MotionProperties_GetInertiaRotation")
	jph_motion_properties_get_inertia_rotation :: proc "c" (properties: JPH_MotionProperties, result: ^JPH_Quat) ---

	@(link_name="JPH_MotionProperties_SetInverseInertia")
	jph_motion_properties_set_inverse_inertia :: proc "c" (properties: JPH_MotionProperties, diagonal: ^JPH_Vec3, rot: ^JPH_Quat) ---

	@(link_name="JPH_MotionProperties_ScaleToMass")
	jph_motion_properties_scale_to_mass :: proc "c" (properties: JPH_MotionProperties, mass: f32) ---

	// --- RayCast ---

	@(link_name="JPH_RayCast_GetPointOnRay")
	jph_ray_cast_get_point_on_ray :: proc "c" (origin: ^JPH_Vec3, direction: ^JPH_Vec3, fraction: f32, result: ^JPH_Vec3) ---

	@(link_name="JPH_RRayCast_GetPointOnRay")
	jph_rray_cast_get_point_on_ray :: proc "c" (origin: ^JPH_RVec3, direction: ^JPH_Vec3, fraction: f32, result: ^JPH_RVec3) ---

	// --- MassProperties ---

	@(link_name="JPH_MassProperties_DecomposePrincipalMomentsOfInertia")
	jph_mass_properties_decompose_principal_moments_of_inertia :: proc "c" (properties: ^JPH_MassProperties, rotation: ^JPH_Mat4, diagonal: ^JPH_Vec3) ---

	@(link_name="JPH_MassProperties_ScaleToMass")
	jph_mass_properties_scale_to_mass :: proc "c" (properties: ^JPH_MassProperties, mass: f32) ---

	@(link_name="JPH_MassProperties_GetEquivalentSolidBoxSize")
	jph_mass_properties_get_equivalent_solid_box_size :: proc "c" (mass: f32, inertiaDiagonal: ^JPH_Vec3, result: ^JPH_Vec3) ---

	// --- CollideShapeSettings / ShapeCastSettings init ---

	@(link_name="JPH_CollideShapeSettings_Init")
	jph_collide_shape_settings_init :: proc "c" (settings: ^JPH_CollideShapeSettings) ---

	@(link_name="JPH_ShapeCastSettings_Init")
	jph_shape_cast_settings_init :: proc "c" (settings: ^JPH_ShapeCastSettings) ---

	// --- BroadPhaseQuery ---

	@(link_name="JPH_BroadPhaseQuery_CastRay")
	jph_broad_phase_query_cast_ray :: proc "c" (query: JPH_BroadPhaseQuery, origin: ^JPH_Vec3, direction: ^JPH_Vec3, callback: JPH_RayCastBodyCollectorCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter) -> bool ---

	@(link_name="JPH_BroadPhaseQuery_CastRay2")
	jph_broad_phase_query_cast_ray2 :: proc "c" (query: JPH_BroadPhaseQuery, origin: ^JPH_Vec3, direction: ^JPH_Vec3, collectorType: JPH_CollisionCollectorType, callback: JPH_RayCastBodyResultCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter) -> bool ---

	@(link_name="JPH_BroadPhaseQuery_CollideAABox")
	jph_broad_phase_query_collide_aa_box :: proc "c" (query: JPH_BroadPhaseQuery, box: ^JPH_AABox, callback: JPH_CollideShapeBodyCollectorCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter) -> bool ---

	@(link_name="JPH_BroadPhaseQuery_CollideSphere")
	jph_broad_phase_query_collide_sphere :: proc "c" (query: JPH_BroadPhaseQuery, center: ^JPH_Vec3, radius: f32, callback: JPH_CollideShapeBodyCollectorCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter) -> bool ---

	@(link_name="JPH_BroadPhaseQuery_CollidePoint")
	jph_broad_phase_query_collide_point :: proc "c" (query: JPH_BroadPhaseQuery, point: ^JPH_Vec3, callback: JPH_CollideShapeBodyCollectorCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter) -> bool ---

	// --- NarrowPhaseQuery ---

	@(link_name="JPH_NarrowPhaseQuery_CastRay")
	jph_narrow_phase_query_cast_ray :: proc "c" (query: JPH_NarrowPhaseQuery, origin: ^JPH_RVec3, direction: ^JPH_Vec3, hit: ^JPH_RayCastResult, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter, bodyFilter: JPH_BodyFilter) -> bool ---

	@(link_name="JPH_NarrowPhaseQuery_CastRay2")
	jph_narrow_phase_query_cast_ray2 :: proc "c" (query: JPH_NarrowPhaseQuery, origin: ^JPH_RVec3, direction: ^JPH_Vec3, rayCastSettings: ^JPH_RayCastSettings, callback: JPH_CastRayCollectorCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_NarrowPhaseQuery_CastRay3")
	jph_narrow_phase_query_cast_ray3 :: proc "c" (query: JPH_NarrowPhaseQuery, origin: ^JPH_RVec3, direction: ^JPH_Vec3, rayCastSettings: ^JPH_RayCastSettings, collectorType: JPH_CollisionCollectorType, callback: JPH_CastRayResultCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_NarrowPhaseQuery_CollidePoint")
	jph_narrow_phase_query_collide_point :: proc "c" (query: JPH_NarrowPhaseQuery, point: ^JPH_RVec3, callback: JPH_CollidePointCollectorCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_NarrowPhaseQuery_CollidePoint2")
	jph_narrow_phase_query_collide_point2 :: proc "c" (query: JPH_NarrowPhaseQuery, point: ^JPH_RVec3, collectorType: JPH_CollisionCollectorType, callback: JPH_CollidePointResultCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_NarrowPhaseQuery_CollideShape")
	jph_narrow_phase_query_collide_shape :: proc "c" (query: JPH_NarrowPhaseQuery, shape: JPH_Shape, scale: ^JPH_Vec3, centerOfMassTransform: ^JPH_RMat4, settings: ^JPH_CollideShapeSettings, baseOffset: ^JPH_RVec3, callback: JPH_CollideShapeCollectorCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_NarrowPhaseQuery_CollideShape2")
	jph_narrow_phase_query_collide_shape2 :: proc "c" (query: JPH_NarrowPhaseQuery, shape: JPH_Shape, scale: ^JPH_Vec3, centerOfMassTransform: ^JPH_RMat4, settings: ^JPH_CollideShapeSettings, baseOffset: ^JPH_RVec3, collectorType: JPH_CollisionCollectorType, callback: JPH_CollideShapeResultCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_NarrowPhaseQuery_CastShape")
	jph_narrow_phase_query_cast_shape :: proc "c" (query: JPH_NarrowPhaseQuery, shape: JPH_Shape, worldTransform: ^JPH_RMat4, direction: ^JPH_Vec3, settings: ^JPH_ShapeCastSettings, baseOffset: ^JPH_RVec3, callback: JPH_CastShapeCollectorCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_NarrowPhaseQuery_CastShape2")
	jph_narrow_phase_query_cast_shape2 :: proc "c" (query: JPH_NarrowPhaseQuery, shape: JPH_Shape, worldTransform: ^JPH_RMat4, direction: ^JPH_Vec3, settings: ^JPH_ShapeCastSettings, baseOffset: ^JPH_RVec3, collectorType: JPH_CollisionCollectorType, callback: JPH_CastShapeResultCallback, userData: rawptr, broadPhaseLayerFilter: JPH_BroadPhaseLayerFilter, objectLayerFilter: JPH_ObjectLayerFilter, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---


	// --- Body ---

	@(link_name="JPH_Body_GetID")
	jph_body_get_id :: proc "c" (body: JPH_Body) -> JPH_BodyID ---

	@(link_name="JPH_Body_GetBodyType")
	jph_body_get_body_type :: proc "c" (body: JPH_Body) -> JPH_BodyType ---

	@(link_name="JPH_Body_IsRigidBody")
	jph_body_is_rigid_body :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_IsSoftBody")
	jph_body_is_soft_body :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_IsActive")
	jph_body_is_active :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_IsStatic")
	jph_body_is_static :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_IsKinematic")
	jph_body_is_kinematic :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_IsDynamic")
	jph_body_is_dynamic :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_CanBeKinematicOrDynamic")
	jph_body_can_be_kinematic_or_dynamic :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_SetIsSensor")
	jph_body_set_is_sensor :: proc "c" (body: JPH_Body, value: bool) ---

	@(link_name="JPH_Body_IsSensor")
	jph_body_is_sensor :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_SetCollideKinematicVsNonDynamic")
	jph_body_set_collide_kinematic_vs_non_dynamic :: proc "c" (body: JPH_Body, value: bool) ---

	@(link_name="JPH_Body_GetCollideKinematicVsNonDynamic")
	jph_body_get_collide_kinematic_vs_non_dynamic :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_SetUseManifoldReduction")
	jph_body_set_use_manifold_reduction :: proc "c" (body: JPH_Body, value: bool) ---

	@(link_name="JPH_Body_GetUseManifoldReduction")
	jph_body_get_use_manifold_reduction :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_GetUseManifoldReductionWithBody")
	jph_body_get_use_manifold_reduction_with_body :: proc "c" (body: JPH_Body, other: JPH_Body) -> bool ---

	@(link_name="JPH_Body_SetApplyGyroscopicForce")
	jph_body_set_apply_gyroscopic_force :: proc "c" (body: JPH_Body, value: bool) ---

	@(link_name="JPH_Body_GetApplyGyroscopicForce")
	jph_body_get_apply_gyroscopic_force :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_SetEnhancedInternalEdgeRemoval")
	jph_body_set_enhanced_internal_edge_removal :: proc "c" (body: JPH_Body, value: bool) ---

	@(link_name="JPH_Body_GetEnhancedInternalEdgeRemoval")
	jph_body_get_enhanced_internal_edge_removal :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_GetEnhancedInternalEdgeRemovalWithBody")
	jph_body_get_enhanced_internal_edge_removal_with_body :: proc "c" (body: JPH_Body, other: JPH_Body) -> bool ---

	@(link_name="JPH_Body_GetMotionType")
	jph_body_get_motion_type :: proc "c" (body: JPH_Body) -> JPH_MotionType ---

	@(link_name="JPH_Body_SetMotionType")
	jph_body_set_motion_type :: proc "c" (body: JPH_Body, motionType: JPH_MotionType) ---

	@(link_name="JPH_Body_GetBroadPhaseLayer")
	jph_body_get_broad_phase_layer :: proc "c" (body: JPH_Body) -> JPH_BroadPhaseLayer ---

	@(link_name="JPH_Body_GetObjectLayer")
	jph_body_get_object_layer :: proc "c" (body: JPH_Body) -> JPH_ObjectLayer ---

	@(link_name="JPH_Body_GetCollisionGroup")
	jph_body_get_collision_group :: proc "c" (body: JPH_Body, result: ^JPH_CollisionGroup) ---

	@(link_name="JPH_Body_SetCollisionGroup")
	jph_body_set_collision_group :: proc "c" (body: JPH_Body, value: ^JPH_CollisionGroup) ---

	@(link_name="JPH_Body_GetAllowSleeping")
	jph_body_get_allow_sleeping :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_SetAllowSleeping")
	jph_body_set_allow_sleeping :: proc "c" (body: JPH_Body, allowSleeping: bool) ---

	@(link_name="JPH_Body_ResetSleepTimer")
	jph_body_reset_sleep_timer :: proc "c" (body: JPH_Body) ---

	@(link_name="JPH_Body_GetFriction")
	jph_body_get_friction :: proc "c" (body: JPH_Body) -> f32 ---

	@(link_name="JPH_Body_SetFriction")
	jph_body_set_friction :: proc "c" (body: JPH_Body, friction: f32) ---

	@(link_name="JPH_Body_GetRestitution")
	jph_body_get_restitution :: proc "c" (body: JPH_Body) -> f32 ---

	@(link_name="JPH_Body_SetRestitution")
	jph_body_set_restitution :: proc "c" (body: JPH_Body, restitution: f32) ---

	@(link_name="JPH_Body_GetLinearVelocity")
	jph_body_get_linear_velocity :: proc "c" (body: JPH_Body, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_Body_SetLinearVelocity")
	jph_body_set_linear_velocity :: proc "c" (body: JPH_Body, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_Body_SetLinearVelocityClamped")
	jph_body_set_linear_velocity_clamped :: proc "c" (body: JPH_Body, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_Body_GetAngularVelocity")
	jph_body_get_angular_velocity :: proc "c" (body: JPH_Body, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_Body_SetAngularVelocity")
	jph_body_set_angular_velocity :: proc "c" (body: JPH_Body, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_Body_SetAngularVelocityClamped")
	jph_body_set_angular_velocity_clamped :: proc "c" (body: JPH_Body, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_Body_GetPointVelocityCOM")
	jph_body_get_point_velocity_com :: proc "c" (body: JPH_Body, pointRelativeToCOM: ^JPH_Vec3, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_Body_GetPointVelocity")
	jph_body_get_point_velocity :: proc "c" (body: JPH_Body, point: ^JPH_RVec3, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_Body_AddForce")
	jph_body_add_force :: proc "c" (body: JPH_Body, force: ^JPH_Vec3) ---

	@(link_name="JPH_Body_AddForceAtPosition")
	jph_body_add_force_at_position :: proc "c" (body: JPH_Body, force: ^JPH_Vec3, position: ^JPH_RVec3) ---

	@(link_name="JPH_Body_AddTorque")
	jph_body_add_torque :: proc "c" (body: JPH_Body, force: ^JPH_Vec3) ---

	@(link_name="JPH_Body_GetAccumulatedForce")
	jph_body_get_accumulated_force :: proc "c" (body: JPH_Body, force: ^JPH_Vec3) ---

	@(link_name="JPH_Body_GetAccumulatedTorque")
	jph_body_get_accumulated_torque :: proc "c" (body: JPH_Body, force: ^JPH_Vec3) ---

	@(link_name="JPH_Body_ResetForce")
	jph_body_reset_force :: proc "c" (body: JPH_Body) ---

	@(link_name="JPH_Body_ResetTorque")
	jph_body_reset_torque :: proc "c" (body: JPH_Body) ---

	@(link_name="JPH_Body_ResetMotion")
	jph_body_reset_motion :: proc "c" (body: JPH_Body) ---

	@(link_name="JPH_Body_GetInverseInertia")
	jph_body_get_inverse_inertia :: proc "c" (body: JPH_Body, result: ^JPH_Mat4) ---

	@(link_name="JPH_Body_AddImpulse")
	jph_body_add_impulse :: proc "c" (body: JPH_Body, impulse: ^JPH_Vec3) ---

	@(link_name="JPH_Body_AddImpulseAtPosition")
	jph_body_add_impulse_at_position :: proc "c" (body: JPH_Body, impulse: ^JPH_Vec3, position: ^JPH_RVec3) ---

	@(link_name="JPH_Body_AddAngularImpulse")
	jph_body_add_angular_impulse :: proc "c" (body: JPH_Body, angularImpulse: ^JPH_Vec3) ---

	@(link_name="JPH_Body_MoveKinematic")
	jph_body_move_kinematic :: proc "c" (body: JPH_Body, targetPosition: ^JPH_RVec3, targetRotation: ^JPH_Quat, deltaTime: f32) ---

	@(link_name="JPH_Body_ApplyBuoyancyImpulse")
	jph_body_apply_buoyancy_impulse :: proc "c" (body: JPH_Body, surfacePosition: ^JPH_RVec3, surfaceNormal: ^JPH_Vec3, buoyancy: f32, linearDrag: f32, angularDrag: f32, fluidVelocity: ^JPH_Vec3, gravity: ^JPH_Vec3, deltaTime: f32) -> bool ---

	@(link_name="JPH_Body_IsInBroadPhase")
	jph_body_is_in_broad_phase :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_IsCollisionCacheInvalid")
	jph_body_is_collision_cache_invalid :: proc "c" (body: JPH_Body) -> bool ---

	@(link_name="JPH_Body_GetShape")
	jph_body_get_shape :: proc "c" (body: JPH_Body) -> JPH_Shape ---

	@(link_name="JPH_Body_GetPosition")
	jph_body_get_position :: proc "c" (body: JPH_Body, result: ^JPH_RVec3) ---

	@(link_name="JPH_Body_GetRotation")
	jph_body_get_rotation :: proc "c" (body: JPH_Body, result: ^JPH_Quat) ---

	@(link_name="JPH_Body_GetWorldTransform")
	jph_body_get_world_transform :: proc "c" (body: JPH_Body, result: ^JPH_RMat4) ---

	@(link_name="JPH_Body_GetCenterOfMassPosition")
	jph_body_get_center_of_mass_position :: proc "c" (body: JPH_Body, result: ^JPH_RVec3) ---

	@(link_name="JPH_Body_GetCenterOfMassTransform")
	jph_body_get_center_of_mass_transform :: proc "c" (body: JPH_Body, result: ^JPH_RMat4) ---

	@(link_name="JPH_Body_GetInverseCenterOfMassTransform")
	jph_body_get_inverse_center_of_mass_transform :: proc "c" (body: JPH_Body, result: ^JPH_RMat4) ---

	@(link_name="JPH_Body_GetWorldSpaceBounds")
	jph_body_get_world_space_bounds :: proc "c" (body: JPH_Body, result: ^JPH_AABox) ---

	@(link_name="JPH_Body_GetWorldSpaceSurfaceNormal")
	jph_body_get_world_space_surface_normal :: proc "c" (body: JPH_Body, subShapeID: JPH_SubShapeID, position: ^JPH_RVec3, normal: ^JPH_Vec3) ---

	@(link_name="JPH_Body_GetMotionProperties")
	jph_body_get_motion_properties :: proc "c" (body: JPH_Body) -> JPH_MotionProperties ---

	@(link_name="JPH_Body_GetMotionPropertiesUnchecked")
	jph_body_get_motion_properties_unchecked :: proc "c" (body: JPH_Body) -> JPH_MotionProperties ---

	@(link_name="JPH_Body_SetUserData")
	jph_body_set_user_data :: proc "c" (body: JPH_Body, userData: u64) ---

	@(link_name="JPH_Body_GetUserData")
	jph_body_get_user_data :: proc "c" (body: JPH_Body) -> u64 ---

	@(link_name="JPH_Body_GetFixedToWorldBody")
	jph_body_get_fixed_to_world_body :: proc "c" () -> JPH_Body ---

	@(link_name="JPH_Body_GetSoftBodyVertexCount")
	jph_body_get_soft_body_vertex_count :: proc "c" (body: JPH_Body) -> u32 ---

	@(link_name="JPH_Body_GetSoftBodyVertexPosition")
	jph_body_get_soft_body_vertex_position :: proc "c" (body: JPH_Body, index: u32, outPos: ^JPH_Vec3) ---

	@(link_name="JPH_Body_GetSoftBodyVertexPositions")
	jph_body_get_soft_body_vertex_positions :: proc "c" (body: JPH_Body, outPositions: ^JPH_Vec3, capacity: u32, outCount: ^u32) ---


	// --- BroadPhaseLayerFilter ---

	@(link_name="JPH_BroadPhaseLayerFilter_SetProcs")
	jph_broad_phase_layer_filter_set_procs :: proc "c" (procs: ^JPH_BroadPhaseLayerFilter_Procs) ---

	@(link_name="JPH_BroadPhaseLayerFilter_Create")
	jph_broad_phase_layer_filter_create :: proc "c" (userData: rawptr) -> JPH_BroadPhaseLayerFilter ---

	@(link_name="JPH_BroadPhaseLayerFilter_Destroy")
	jph_broad_phase_layer_filter_destroy :: proc "c" (filter: JPH_BroadPhaseLayerFilter) ---

	// --- ObjectLayerFilter ---

	@(link_name="JPH_ObjectLayerFilter_SetProcs")
	jph_object_layer_filter_set_procs :: proc "c" (procs: ^JPH_ObjectLayerFilter_Procs) ---

	@(link_name="JPH_ObjectLayerFilter_Create")
	jph_object_layer_filter_create :: proc "c" (userData: rawptr) -> JPH_ObjectLayerFilter ---

	@(link_name="JPH_ObjectLayerFilter_Destroy")
	jph_object_layer_filter_destroy :: proc "c" (filter: JPH_ObjectLayerFilter) ---

	// --- BodyFilter ---

	@(link_name="JPH_BodyFilter_SetProcs")
	jph_body_filter_set_procs :: proc "c" (procs: ^JPH_BodyFilter_Procs) ---

	@(link_name="JPH_BodyFilter_Create")
	jph_body_filter_create :: proc "c" (userData: rawptr) -> JPH_BodyFilter ---

	@(link_name="JPH_BodyFilter_Destroy")
	jph_body_filter_destroy :: proc "c" (filter: JPH_BodyFilter) ---

	// --- ShapeFilter ---

	@(link_name="JPH_ShapeFilter_SetProcs")
	jph_shape_filter_set_procs :: proc "c" (procs: ^JPH_ShapeFilter_Procs) ---

	@(link_name="JPH_ShapeFilter_Create")
	jph_shape_filter_create :: proc "c" (userData: rawptr) -> JPH_ShapeFilter ---

	@(link_name="JPH_ShapeFilter_Destroy")
	jph_shape_filter_destroy :: proc "c" (filter: JPH_ShapeFilter) ---

	@(link_name="JPH_ShapeFilter_GetBodyID2")
	jph_shape_filter_get_body_id2 :: proc "c" (filter: JPH_ShapeFilter) -> JPH_BodyID ---

	@(link_name="JPH_ShapeFilter_SetBodyID2")
	jph_shape_filter_set_body_id2 :: proc "c" (filter: JPH_ShapeFilter, id: JPH_BodyID) ---

	// --- SimShapeFilter ---

	@(link_name="JPH_SimShapeFilter_SetProcs")
	jph_sim_shape_filter_set_procs :: proc "c" (procs: ^JPH_SimShapeFilter_Procs) ---

	@(link_name="JPH_SimShapeFilter_Create")
	jph_sim_shape_filter_create :: proc "c" (userData: rawptr) -> JPH_SimShapeFilter ---

	@(link_name="JPH_SimShapeFilter_Destroy")
	jph_sim_shape_filter_destroy :: proc "c" (filter: JPH_SimShapeFilter) ---

	// --- ContactListener ---

	@(link_name="JPH_ContactListener_SetProcs")
	jph_contact_listener_set_procs :: proc "c" (procs: ^JPH_ContactListener_Procs) ---

	@(link_name="JPH_ContactListener_Create")
	jph_contact_listener_create :: proc "c" (userData: rawptr) -> JPH_ContactListener ---

	@(link_name="JPH_ContactListener_Destroy")
	jph_contact_listener_destroy :: proc "c" (listener: JPH_ContactListener) ---

	// --- BodyActivationListener ---

	@(link_name="JPH_BodyActivationListener_SetProcs")
	jph_body_activation_listener_set_procs :: proc "c" (procs: ^JPH_BodyActivationListener_Procs) ---

	@(link_name="JPH_BodyActivationListener_Create")
	jph_body_activation_listener_create :: proc "c" (userData: rawptr) -> JPH_BodyActivationListener ---

	@(link_name="JPH_BodyActivationListener_Destroy")
	jph_body_activation_listener_destroy :: proc "c" (listener: JPH_BodyActivationListener) ---

	// --- BodyDrawFilter ---

	@(link_name="JPH_BodyDrawFilter_SetProcs")
	jph_body_draw_filter_set_procs :: proc "c" (procs: ^JPH_BodyDrawFilter_Procs) ---

	@(link_name="JPH_BodyDrawFilter_Create")
	jph_body_draw_filter_create :: proc "c" (userData: rawptr) -> JPH_BodyDrawFilter ---

	@(link_name="JPH_BodyDrawFilter_Destroy")
	jph_body_draw_filter_destroy :: proc "c" (filter: JPH_BodyDrawFilter) ---

	// --- ContactManifold ---

	@(link_name="JPH_ContactManifold_GetWorldSpaceNormal")
	jph_contact_manifold_get_world_space_normal :: proc "c" (manifold: JPH_ContactManifold, result: ^JPH_Vec3) ---

	@(link_name="JPH_ContactManifold_GetPenetrationDepth")
	jph_contact_manifold_get_penetration_depth :: proc "c" (manifold: JPH_ContactManifold) -> f32 ---

	@(link_name="JPH_ContactManifold_GetSubShapeID1")
	jph_contact_manifold_get_sub_shape_id1 :: proc "c" (manifold: JPH_ContactManifold) -> JPH_SubShapeID ---

	@(link_name="JPH_ContactManifold_GetSubShapeID2")
	jph_contact_manifold_get_sub_shape_id2 :: proc "c" (manifold: JPH_ContactManifold) -> JPH_SubShapeID ---

	@(link_name="JPH_ContactManifold_GetPointCount")
	jph_contact_manifold_get_point_count :: proc "c" (manifold: JPH_ContactManifold) -> u32 ---

	@(link_name="JPH_ContactManifold_GetWorldSpaceContactPointOn1")
	jph_contact_manifold_get_world_space_contact_point_on1 :: proc "c" (manifold: JPH_ContactManifold, index: u32, result: ^JPH_RVec3) ---

	@(link_name="JPH_ContactManifold_GetWorldSpaceContactPointOn2")
	jph_contact_manifold_get_world_space_contact_point_on2 :: proc "c" (manifold: JPH_ContactManifold, index: u32, result: ^JPH_RVec3) ---


	// --- CharacterBase ---

	@(link_name="JPH_CharacterBase_Destroy")
	jph_character_base_destroy :: proc "c" (character: JPH_CharacterBase) ---

	@(link_name="JPH_CharacterBase_GetCosMaxSlopeAngle")
	jph_character_base_get_cos_max_slope_angle :: proc "c" (character: JPH_CharacterBase) -> f32 ---

	@(link_name="JPH_CharacterBase_SetMaxSlopeAngle")
	jph_character_base_set_max_slope_angle :: proc "c" (character: JPH_CharacterBase, maxSlopeAngle: f32) ---

	@(link_name="JPH_CharacterBase_GetUp")
	jph_character_base_get_up :: proc "c" (character: JPH_CharacterBase, result: ^JPH_Vec3) ---

	@(link_name="JPH_CharacterBase_SetUp")
	jph_character_base_set_up :: proc "c" (character: JPH_CharacterBase, value: ^JPH_Vec3) ---

	@(link_name="JPH_CharacterBase_IsSlopeTooSteep")
	jph_character_base_is_slope_too_steep :: proc "c" (character: JPH_CharacterBase, value: ^JPH_Vec3) -> bool ---

	@(link_name="JPH_CharacterBase_GetShape")
	jph_character_base_get_shape :: proc "c" (character: JPH_CharacterBase) -> JPH_Shape ---

	@(link_name="JPH_CharacterBase_GetGroundState")
	jph_character_base_get_ground_state :: proc "c" (character: JPH_CharacterBase) -> JPH_GroundState ---

	@(link_name="JPH_CharacterBase_IsSupported")
	jph_character_base_is_supported :: proc "c" (character: JPH_CharacterBase) -> bool ---

	@(link_name="JPH_CharacterBase_GetGroundPosition")
	jph_character_base_get_ground_position :: proc "c" (character: JPH_CharacterBase, position: ^JPH_RVec3) ---

	@(link_name="JPH_CharacterBase_GetGroundNormal")
	jph_character_base_get_ground_normal :: proc "c" (character: JPH_CharacterBase, normal: ^JPH_Vec3) ---

	@(link_name="JPH_CharacterBase_GetGroundVelocity")
	jph_character_base_get_ground_velocity :: proc "c" (character: JPH_CharacterBase, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_CharacterBase_GetGroundMaterial")
	jph_character_base_get_ground_material :: proc "c" (character: JPH_CharacterBase) -> JPH_PhysicsMaterial ---

	@(link_name="JPH_CharacterBase_GetGroundBodyId")
	jph_character_base_get_ground_body_id :: proc "c" (character: JPH_CharacterBase) -> JPH_BodyID ---

	@(link_name="JPH_CharacterBase_GetGroundSubShapeId")
	jph_character_base_get_ground_sub_shape_id :: proc "c" (character: JPH_CharacterBase) -> JPH_SubShapeID ---

	@(link_name="JPH_CharacterBase_GetGroundUserData")
	jph_character_base_get_ground_user_data :: proc "c" (character: JPH_CharacterBase) -> u64 ---

	// --- CharacterSettings ---

	@(link_name="JPH_CharacterSettings_Init")
	jph_character_settings_init :: proc "c" (settings: ^JPH_CharacterSettings) ---

	// --- Character ---

	@(link_name="JPH_Character_Create")
	jph_character_create :: proc "c" (settings: ^JPH_CharacterSettings, position: ^JPH_RVec3, rotation: ^JPH_Quat, userData: u64, system: JPH_PhysicsSystem) -> JPH_Character ---

	@(link_name="JPH_Character_AddToPhysicsSystem")
	jph_character_add_to_physics_system :: proc "c" (character: JPH_Character, activationMode: JPH_Activation, lockBodies: bool) ---

	@(link_name="JPH_Character_RemoveFromPhysicsSystem")
	jph_character_remove_from_physics_system :: proc "c" (character: JPH_Character, lockBodies: bool) ---

	@(link_name="JPH_Character_Activate")
	jph_character_activate :: proc "c" (character: JPH_Character, lockBodies: bool) ---

	@(link_name="JPH_Character_PostSimulation")
	jph_character_post_simulation :: proc "c" (character: JPH_Character, maxSeparationDistance: f32, lockBodies: bool) ---

	@(link_name="JPH_Character_SetLinearAndAngularVelocity")
	jph_character_set_linear_and_angular_velocity :: proc "c" (character: JPH_Character, linearVelocity: ^JPH_Vec3, angularVelocity: ^JPH_Vec3, lockBodies: bool) ---

	@(link_name="JPH_Character_GetLinearVelocity")
	jph_character_get_linear_velocity :: proc "c" (character: JPH_Character, result: ^JPH_Vec3) ---

	@(link_name="JPH_Character_SetLinearVelocity")
	jph_character_set_linear_velocity :: proc "c" (character: JPH_Character, value: ^JPH_Vec3, lockBodies: bool) ---

	@(link_name="JPH_Character_AddLinearVelocity")
	jph_character_add_linear_velocity :: proc "c" (character: JPH_Character, value: ^JPH_Vec3, lockBodies: bool) ---

	@(link_name="JPH_Character_AddImpulse")
	jph_character_add_impulse :: proc "c" (character: JPH_Character, value: ^JPH_Vec3, lockBodies: bool) ---

	@(link_name="JPH_Character_GetBodyID")
	jph_character_get_body_id :: proc "c" (character: JPH_Character) -> JPH_BodyID ---

	@(link_name="JPH_Character_GetPositionAndRotation")
	jph_character_get_position_and_rotation :: proc "c" (character: JPH_Character, position: ^JPH_RVec3, rotation: ^JPH_Quat, lockBodies: bool) ---

	@(link_name="JPH_Character_SetPositionAndRotation")
	jph_character_set_position_and_rotation :: proc "c" (character: JPH_Character, position: ^JPH_RVec3, rotation: ^JPH_Quat, activationMode: JPH_Activation, lockBodies: bool) ---

	@(link_name="JPH_Character_GetPosition")
	jph_character_get_position :: proc "c" (character: JPH_Character, position: ^JPH_RVec3, lockBodies: bool) ---

	@(link_name="JPH_Character_SetPosition")
	jph_character_set_position :: proc "c" (character: JPH_Character, position: ^JPH_RVec3, activationMode: JPH_Activation, lockBodies: bool) ---

	@(link_name="JPH_Character_GetRotation")
	jph_character_get_rotation :: proc "c" (character: JPH_Character, rotation: ^JPH_Quat, lockBodies: bool) ---

	@(link_name="JPH_Character_SetRotation")
	jph_character_set_rotation :: proc "c" (character: JPH_Character, rotation: ^JPH_Quat, activationMode: JPH_Activation, lockBodies: bool) ---

	@(link_name="JPH_Character_GetCenterOfMassPosition")
	jph_character_get_center_of_mass_position :: proc "c" (character: JPH_Character, result: ^JPH_RVec3, lockBodies: bool) ---

	@(link_name="JPH_Character_GetWorldTransform")
	jph_character_get_world_transform :: proc "c" (character: JPH_Character, result: ^JPH_RMat4, lockBodies: bool) ---

	@(link_name="JPH_Character_GetLayer")
	jph_character_get_layer :: proc "c" (character: JPH_Character) -> JPH_ObjectLayer ---

	@(link_name="JPH_Character_SetLayer")
	jph_character_set_layer :: proc "c" (character: JPH_Character, value: JPH_ObjectLayer, lockBodies: bool) ---

	@(link_name="JPH_Character_SetShape")
	jph_character_set_shape :: proc "c" (character: JPH_Character, shape: JPH_Shape, maxPenetrationDepth: f32, lockBodies: bool) ---

	// --- CharacterVirtualSettings ---

	@(link_name="JPH_CharacterVirtualSettings_Init")
	jph_character_virtual_settings_init :: proc "c" (settings: ^JPH_CharacterVirtualSettings) ---

	// --- CharacterVirtual ---

	@(link_name="JPH_CharacterVirtual_Create")
	jph_character_virtual_create :: proc "c" (settings: ^JPH_CharacterVirtualSettings, position: ^JPH_RVec3, rotation: ^JPH_Quat, userData: u64, system: JPH_PhysicsSystem) -> JPH_CharacterVirtual ---

	@(link_name="JPH_CharacterVirtual_GetID")
	jph_character_virtual_get_id :: proc "c" (character: JPH_CharacterVirtual) -> JPH_CharacterID ---

	@(link_name="JPH_CharacterVirtual_SetListener")
	jph_character_virtual_set_listener :: proc "c" (character: JPH_CharacterVirtual, listener: JPH_CharacterContactListener) ---

	@(link_name="JPH_CharacterVirtual_SetCharacterVsCharacterCollision")
	jph_character_virtual_set_character_vs_character_collision :: proc "c" (character: JPH_CharacterVirtual, characterVsCharacterCollision: JPH_CharacterVsCharacterCollision) ---

	@(link_name="JPH_CharacterVirtual_GetLinearVelocity")
	jph_character_virtual_get_linear_velocity :: proc "c" (character: JPH_CharacterVirtual, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_CharacterVirtual_SetLinearVelocity")
	jph_character_virtual_set_linear_velocity :: proc "c" (character: JPH_CharacterVirtual, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_CharacterVirtual_GetPosition")
	jph_character_virtual_get_position :: proc "c" (character: JPH_CharacterVirtual, position: ^JPH_RVec3) ---

	@(link_name="JPH_CharacterVirtual_SetPosition")
	jph_character_virtual_set_position :: proc "c" (character: JPH_CharacterVirtual, position: ^JPH_RVec3) ---

	@(link_name="JPH_CharacterVirtual_GetRotation")
	jph_character_virtual_get_rotation :: proc "c" (character: JPH_CharacterVirtual, rotation: ^JPH_Quat) ---

	@(link_name="JPH_CharacterVirtual_SetRotation")
	jph_character_virtual_set_rotation :: proc "c" (character: JPH_CharacterVirtual, rotation: ^JPH_Quat) ---

	@(link_name="JPH_CharacterVirtual_GetWorldTransform")
	jph_character_virtual_get_world_transform :: proc "c" (character: JPH_CharacterVirtual, result: ^JPH_RMat4) ---

	@(link_name="JPH_CharacterVirtual_GetCenterOfMassTransform")
	jph_character_virtual_get_center_of_mass_transform :: proc "c" (character: JPH_CharacterVirtual, result: ^JPH_RMat4) ---

	@(link_name="JPH_CharacterVirtual_GetMass")
	jph_character_virtual_get_mass :: proc "c" (character: JPH_CharacterVirtual) -> f32 ---

	@(link_name="JPH_CharacterVirtual_SetMass")
	jph_character_virtual_set_mass :: proc "c" (character: JPH_CharacterVirtual, value: f32) ---

	@(link_name="JPH_CharacterVirtual_GetMaxStrength")
	jph_character_virtual_get_max_strength :: proc "c" (character: JPH_CharacterVirtual) -> f32 ---

	@(link_name="JPH_CharacterVirtual_SetMaxStrength")
	jph_character_virtual_set_max_strength :: proc "c" (character: JPH_CharacterVirtual, value: f32) ---

	@(link_name="JPH_CharacterVirtual_GetPenetrationRecoverySpeed")
	jph_character_virtual_get_penetration_recovery_speed :: proc "c" (character: JPH_CharacterVirtual) -> f32 ---

	@(link_name="JPH_CharacterVirtual_SetPenetrationRecoverySpeed")
	jph_character_virtual_set_penetration_recovery_speed :: proc "c" (character: JPH_CharacterVirtual, value: f32) ---

	@(link_name="JPH_CharacterVirtual_GetEnhancedInternalEdgeRemoval")
	jph_character_virtual_get_enhanced_internal_edge_removal :: proc "c" (character: JPH_CharacterVirtual) -> bool ---

	@(link_name="JPH_CharacterVirtual_SetEnhancedInternalEdgeRemoval")
	jph_character_virtual_set_enhanced_internal_edge_removal :: proc "c" (character: JPH_CharacterVirtual, value: bool) ---

	@(link_name="JPH_CharacterVirtual_GetCharacterPadding")
	jph_character_virtual_get_character_padding :: proc "c" (character: JPH_CharacterVirtual) -> f32 ---

	@(link_name="JPH_CharacterVirtual_GetMaxNumHits")
	jph_character_virtual_get_max_num_hits :: proc "c" (character: JPH_CharacterVirtual) -> u32 ---

	@(link_name="JPH_CharacterVirtual_SetMaxNumHits")
	jph_character_virtual_set_max_num_hits :: proc "c" (character: JPH_CharacterVirtual, value: u32) ---

	@(link_name="JPH_CharacterVirtual_GetHitReductionCosMaxAngle")
	jph_character_virtual_get_hit_reduction_cos_max_angle :: proc "c" (character: JPH_CharacterVirtual) -> f32 ---

	@(link_name="JPH_CharacterVirtual_SetHitReductionCosMaxAngle")
	jph_character_virtual_set_hit_reduction_cos_max_angle :: proc "c" (character: JPH_CharacterVirtual, value: f32) ---

	@(link_name="JPH_CharacterVirtual_GetMaxHitsExceeded")
	jph_character_virtual_get_max_hits_exceeded :: proc "c" (character: JPH_CharacterVirtual) -> bool ---

	@(link_name="JPH_CharacterVirtual_GetShapeOffset")
	jph_character_virtual_get_shape_offset :: proc "c" (character: JPH_CharacterVirtual, result: ^JPH_Vec3) ---

	@(link_name="JPH_CharacterVirtual_SetShapeOffset")
	jph_character_virtual_set_shape_offset :: proc "c" (character: JPH_CharacterVirtual, value: ^JPH_Vec3) ---

	@(link_name="JPH_CharacterVirtual_GetUserData")
	jph_character_virtual_get_user_data :: proc "c" (character: JPH_CharacterVirtual) -> u64 ---

	@(link_name="JPH_CharacterVirtual_SetUserData")
	jph_character_virtual_set_user_data :: proc "c" (character: JPH_CharacterVirtual, value: u64) ---

	@(link_name="JPH_CharacterVirtual_GetInnerBodyID")
	jph_character_virtual_get_inner_body_id :: proc "c" (character: JPH_CharacterVirtual) -> JPH_BodyID ---

	@(link_name="JPH_CharacterVirtual_CancelVelocityTowardsSteepSlopes")
	jph_character_virtual_cancel_velocity_towards_steep_slopes :: proc "c" (character: JPH_CharacterVirtual, desiredVelocity: ^JPH_Vec3, velocity: ^JPH_Vec3) ---

	@(link_name="JPH_CharacterVirtual_StartTrackingContactChanges")
	jph_character_virtual_start_tracking_contact_changes :: proc "c" (character: JPH_CharacterVirtual) ---

	@(link_name="JPH_CharacterVirtual_FinishTrackingContactChanges")
	jph_character_virtual_finish_tracking_contact_changes :: proc "c" (character: JPH_CharacterVirtual) ---

	@(link_name="JPH_CharacterVirtual_Update")
	jph_character_virtual_update :: proc "c" (character: JPH_CharacterVirtual, deltaTime: f32, layer: JPH_ObjectLayer, system: JPH_PhysicsSystem, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) ---

	@(link_name="JPH_CharacterVirtual_ExtendedUpdate")
	jph_character_virtual_extended_update :: proc "c" (character: JPH_CharacterVirtual, deltaTime: f32, settings: ^JPH_ExtendedUpdateSettings, layer: JPH_ObjectLayer, system: JPH_PhysicsSystem, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) ---

	@(link_name="JPH_CharacterVirtual_RefreshContacts")
	jph_character_virtual_refresh_contacts :: proc "c" (character: JPH_CharacterVirtual, layer: JPH_ObjectLayer, system: JPH_PhysicsSystem, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) ---

	@(link_name="JPH_CharacterVirtual_CanWalkStairs")
	jph_character_virtual_can_walk_stairs :: proc "c" (character: JPH_CharacterVirtual, linearVelocity: ^JPH_Vec3) -> bool ---

	@(link_name="JPH_CharacterVirtual_WalkStairs")
	jph_character_virtual_walk_stairs :: proc "c" (character: JPH_CharacterVirtual, deltaTime: f32, stepUp: ^JPH_Vec3, stepForward: ^JPH_Vec3, stepForwardTest: ^JPH_Vec3, stepDownExtra: ^JPH_Vec3, layer: JPH_ObjectLayer, system: JPH_PhysicsSystem, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_CharacterVirtual_StickToFloor")
	jph_character_virtual_stick_to_floor :: proc "c" (character: JPH_CharacterVirtual, stepDown: ^JPH_Vec3, layer: JPH_ObjectLayer, system: JPH_PhysicsSystem, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_CharacterVirtual_UpdateGroundVelocity")
	jph_character_virtual_update_ground_velocity :: proc "c" (character: JPH_CharacterVirtual) ---

	@(link_name="JPH_CharacterVirtual_SetShape")
	jph_character_virtual_set_shape :: proc "c" (character: JPH_CharacterVirtual, shape: JPH_Shape, maxPenetrationDepth: f32, layer: JPH_ObjectLayer, system: JPH_PhysicsSystem, bodyFilter: JPH_BodyFilter, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_CharacterVirtual_SetInnerBodyShape")
	jph_character_virtual_set_inner_body_shape :: proc "c" (character: JPH_CharacterVirtual, shape: JPH_Shape) ---

	@(link_name="JPH_CharacterVirtual_GetNumActiveContacts")
	jph_character_virtual_get_num_active_contacts :: proc "c" (character: JPH_CharacterVirtual) -> u32 ---

	@(link_name="JPH_CharacterVirtual_GetActiveContact")
	jph_character_virtual_get_active_contact :: proc "c" (character: JPH_CharacterVirtual, index: u32, result: ^JPH_CharacterVirtualContact) ---

	@(link_name="JPH_CharacterVirtual_HasCollidedWithBody")
	jph_character_virtual_has_collided_with_body :: proc "c" (character: JPH_CharacterVirtual, body: JPH_BodyID) -> bool ---

	@(link_name="JPH_CharacterVirtual_HasCollidedWith")
	jph_character_virtual_has_collided_with :: proc "c" (character: JPH_CharacterVirtual, other: JPH_CharacterID) -> bool ---

	@(link_name="JPH_CharacterVirtual_HasCollidedWithCharacter")
	jph_character_virtual_has_collided_with_character :: proc "c" (character: JPH_CharacterVirtual, other: JPH_CharacterVirtual) -> bool ---

	// --- CharacterContactListener ---

	@(link_name="JPH_CharacterContactListener_SetProcs")
	jph_character_contact_listener_set_procs :: proc "c" (procs: ^JPH_CharacterContactListener_Procs) ---

	@(link_name="JPH_CharacterContactListener_Create")
	jph_character_contact_listener_create :: proc "c" (userData: rawptr) -> JPH_CharacterContactListener ---

	@(link_name="JPH_CharacterContactListener_Destroy")
	jph_character_contact_listener_destroy :: proc "c" (listener: JPH_CharacterContactListener) ---

	// --- CharacterVsCharacterCollision ---

	@(link_name="JPH_CharacterVsCharacterCollision_SetProcs")
	jph_character_vs_character_collision_set_procs :: proc "c" (procs: ^JPH_CharacterVsCharacterCollision_Procs) ---

	@(link_name="JPH_CharacterVsCharacterCollision_Create")
	jph_character_vs_character_collision_create :: proc "c" (userData: rawptr) -> JPH_CharacterVsCharacterCollision ---

	@(link_name="JPH_CharacterVsCharacterCollision_CreateSimple")
	jph_character_vs_character_collision_create_simple :: proc "c" () -> JPH_CharacterVsCharacterCollision ---

	@(link_name="JPH_CharacterVsCharacterCollisionSimple_AddCharacter")
	jph_character_vs_character_collision_simple_add_character :: proc "c" (characterVsCharacter: JPH_CharacterVsCharacterCollision, character: JPH_CharacterVirtual) ---

	@(link_name="JPH_CharacterVsCharacterCollisionSimple_RemoveCharacter")
	jph_character_vs_character_collision_simple_remove_character :: proc "c" (characterVsCharacter: JPH_CharacterVsCharacterCollision, character: JPH_CharacterVirtual) ---

	@(link_name="JPH_CharacterVsCharacterCollision_Destroy")
	jph_character_vs_character_collision_destroy :: proc "c" (listener: JPH_CharacterVsCharacterCollision) ---


	// --- Skeleton ---

	@(link_name="JPH_Skeleton_Create")
	jph_skeleton_create :: proc "c" () -> JPH_Skeleton ---

	@(link_name="JPH_Skeleton_Destroy")
	jph_skeleton_destroy :: proc "c" (skeleton: JPH_Skeleton) ---

	@(link_name="JPH_Skeleton_AddJoint")
	jph_skeleton_add_joint :: proc "c" (skeleton: JPH_Skeleton, name: cstring) -> u32 ---

	@(link_name="JPH_Skeleton_AddJoint2")
	jph_skeleton_add_joint2 :: proc "c" (skeleton: JPH_Skeleton, name: cstring, parentIndex: i32) -> u32 ---

	@(link_name="JPH_Skeleton_AddJoint3")
	jph_skeleton_add_joint3 :: proc "c" (skeleton: JPH_Skeleton, name: cstring, parentName: cstring) -> u32 ---

	@(link_name="JPH_Skeleton_GetJointCount")
	jph_skeleton_get_joint_count :: proc "c" (skeleton: JPH_Skeleton) -> i32 ---

	@(link_name="JPH_Skeleton_GetJoint")
	jph_skeleton_get_joint :: proc "c" (skeleton: JPH_Skeleton, index: i32, joint: ^JPH_SkeletonJoint) ---

	@(link_name="JPH_Skeleton_GetJointIndex")
	jph_skeleton_get_joint_index :: proc "c" (skeleton: JPH_Skeleton, name: cstring) -> i32 ---

	@(link_name="JPH_Skeleton_CalculateParentJointIndices")
	jph_skeleton_calculate_parent_joint_indices :: proc "c" (skeleton: JPH_Skeleton) ---

	@(link_name="JPH_Skeleton_AreJointsCorrectlyOrdered")
	jph_skeleton_are_joints_correctly_ordered :: proc "c" (skeleton: JPH_Skeleton) -> bool ---

	// --- SkeletonPose ---

	@(link_name="JPH_SkeletonPose_Create")
	jph_skeleton_pose_create :: proc "c" () -> JPH_SkeletonPose ---

	@(link_name="JPH_SkeletonPose_Destroy")
	jph_skeleton_pose_destroy :: proc "c" (pose: JPH_SkeletonPose) ---

	@(link_name="JPH_SkeletonPose_SetSkeleton")
	jph_skeleton_pose_set_skeleton :: proc "c" (pose: JPH_SkeletonPose, skeleton: JPH_Skeleton) ---

	@(link_name="JPH_SkeletonPose_GetSkeleton")
	jph_skeleton_pose_get_skeleton :: proc "c" (pose: JPH_SkeletonPose) -> JPH_Skeleton ---

	@(link_name="JPH_SkeletonPose_SetRootOffset")
	jph_skeleton_pose_set_root_offset :: proc "c" (pose: JPH_SkeletonPose, offset: ^JPH_RVec3) ---

	@(link_name="JPH_SkeletonPose_GetRootOffset")
	jph_skeleton_pose_get_root_offset :: proc "c" (pose: JPH_SkeletonPose, result: ^JPH_RVec3) ---

	@(link_name="JPH_SkeletonPose_GetJointCount")
	jph_skeleton_pose_get_joint_count :: proc "c" (pose: JPH_SkeletonPose) -> i32 ---

	@(link_name="JPH_SkeletonPose_GetJointState")
	jph_skeleton_pose_get_joint_state :: proc "c" (pose: JPH_SkeletonPose, index: i32, outTranslation: ^JPH_Vec3, outRotation: ^JPH_Quat) ---

	@(link_name="JPH_SkeletonPose_SetJointState")
	jph_skeleton_pose_set_joint_state :: proc "c" (pose: JPH_SkeletonPose, index: i32, translation: ^JPH_Vec3, rotation: ^JPH_Quat) ---

	@(link_name="JPH_SkeletonPose_GetJointMatrix")
	jph_skeleton_pose_get_joint_matrix :: proc "c" (pose: JPH_SkeletonPose, index: i32, result: ^JPH_Mat4) ---

	@(link_name="JPH_SkeletonPose_SetJointMatrix")
	jph_skeleton_pose_set_joint_matrix :: proc "c" (pose: JPH_SkeletonPose, index: i32, mtx: ^JPH_Mat4) ---

	@(link_name="JPH_SkeletonPose_GetJointMatrices")
	jph_skeleton_pose_get_joint_matrices :: proc "c" (pose: JPH_SkeletonPose, outMatrices: ^JPH_Mat4, count: i32) ---

	@(link_name="JPH_SkeletonPose_SetJointMatrices")
	jph_skeleton_pose_set_joint_matrices :: proc "c" (pose: JPH_SkeletonPose, matrices: ^JPH_Mat4, count: i32) ---

	@(link_name="JPH_SkeletonPose_CalculateJointMatrices")
	jph_skeleton_pose_calculate_joint_matrices :: proc "c" (pose: JPH_SkeletonPose) ---

	@(link_name="JPH_SkeletonPose_CalculateJointStates")
	jph_skeleton_pose_calculate_joint_states :: proc "c" (pose: JPH_SkeletonPose) ---

	@(link_name="JPH_SkeletonPose_CalculateLocalSpaceJointMatrices")
	jph_skeleton_pose_calculate_local_space_joint_matrices :: proc "c" (pose: JPH_SkeletonPose, outMatrices: ^JPH_Mat4) ---

	// --- SkeletalAnimation ---

	@(link_name="JPH_SkeletalAnimation_Create")
	jph_skeletal_animation_create :: proc "c" () -> JPH_SkeletalAnimation ---

	@(link_name="JPH_SkeletalAnimation_Destroy")
	jph_skeletal_animation_destroy :: proc "c" (animation: JPH_SkeletalAnimation) ---

	@(link_name="JPH_SkeletalAnimation_GetDuration")
	jph_skeletal_animation_get_duration :: proc "c" (animation: JPH_SkeletalAnimation) -> f32 ---

	@(link_name="JPH_SkeletalAnimation_IsLooping")
	jph_skeletal_animation_is_looping :: proc "c" (animation: JPH_SkeletalAnimation) -> bool ---

	@(link_name="JPH_SkeletalAnimation_SetIsLooping")
	jph_skeletal_animation_set_is_looping :: proc "c" (animation: JPH_SkeletalAnimation, looping: bool) ---

	@(link_name="JPH_SkeletalAnimation_ScaleJoints")
	jph_skeletal_animation_scale_joints :: proc "c" (animation: JPH_SkeletalAnimation, scale: f32) ---

	@(link_name="JPH_SkeletalAnimation_Sample")
	jph_skeletal_animation_sample :: proc "c" (animation: JPH_SkeletalAnimation, time: f32, pose: JPH_SkeletonPose) ---

	@(link_name="JPH_SkeletalAnimation_GetAnimatedJointCount")
	jph_skeletal_animation_get_animated_joint_count :: proc "c" (animation: JPH_SkeletalAnimation) -> i32 ---

	@(link_name="JPH_SkeletalAnimation_AddAnimatedJoint")
	jph_skeletal_animation_add_animated_joint :: proc "c" (animation: JPH_SkeletalAnimation, jointName: cstring) ---

	@(link_name="JPH_SkeletalAnimation_AddKeyframe")
	jph_skeletal_animation_add_keyframe :: proc "c" (animation: JPH_SkeletalAnimation, jointIndex: i32, time: f32, translation: ^JPH_Vec3, rotation: ^JPH_Quat) ---

	// --- SkeletonMapper ---

	@(link_name="JPH_SkeletonMapper_Create")
	jph_skeleton_mapper_create :: proc "c" () -> JPH_SkeletonMapper ---

	@(link_name="JPH_SkeletonMapper_Destroy")
	jph_skeleton_mapper_destroy :: proc "c" (mapper: JPH_SkeletonMapper) ---

	@(link_name="JPH_SkeletonMapper_Initialize")
	jph_skeleton_mapper_initialize :: proc "c" (mapper: JPH_SkeletonMapper, skeleton1: JPH_Skeleton, neutralPose1: ^JPH_Mat4, skeleton2: JPH_Skeleton, neutralPose2: ^JPH_Mat4) ---

	@(link_name="JPH_SkeletonMapper_LockAllTranslations")
	jph_skeleton_mapper_lock_all_translations :: proc "c" (mapper: JPH_SkeletonMapper, skeleton2: JPH_Skeleton, neutralPose2: ^JPH_Mat4) ---

	@(link_name="JPH_SkeletonMapper_LockTranslations")
	jph_skeleton_mapper_lock_translations :: proc "c" (mapper: JPH_SkeletonMapper, skeleton2: JPH_Skeleton, lockedTranslations: ^bool, neutralPose2: ^JPH_Mat4) ---

	@(link_name="JPH_SkeletonMapper_Map")
	jph_skeleton_mapper_map :: proc "c" (mapper: JPH_SkeletonMapper, pose1ModelSpace: ^JPH_Mat4, pose2LocalSpace: ^JPH_Mat4, outPose2ModelSpace: ^JPH_Mat4) ---

	@(link_name="JPH_SkeletonMapper_MapReverse")
	jph_skeleton_mapper_map_reverse :: proc "c" (mapper: JPH_SkeletonMapper, pose2ModelSpace: ^JPH_Mat4, outPose1ModelSpace: ^JPH_Mat4) ---

	@(link_name="JPH_SkeletonMapper_GetMappedJointIndex")
	jph_skeleton_mapper_get_mapped_joint_index :: proc "c" (mapper: JPH_SkeletonMapper, joint1Index: i32) -> i32 ---

	@(link_name="JPH_SkeletonMapper_IsJointTranslationLocked")
	jph_skeleton_mapper_is_joint_translation_locked :: proc "c" (mapper: JPH_SkeletonMapper, joint2Index: i32) -> bool ---

	// --- RagdollSettings ---

	@(link_name="JPH_RagdollSettings_Create")
	jph_ragdoll_settings_create :: proc "c" () -> JPH_RagdollSettings ---

	@(link_name="JPH_RagdollSettings_Destroy")
	jph_ragdoll_settings_destroy :: proc "c" (settings: JPH_RagdollSettings) ---

	@(link_name="JPH_RagdollSettings_GetSkeleton")
	jph_ragdoll_settings_get_skeleton :: proc "c" (character: JPH_RagdollSettings) -> JPH_Skeleton ---

	@(link_name="JPH_RagdollSettings_SetSkeleton")
	jph_ragdoll_settings_set_skeleton :: proc "c" (character: JPH_RagdollSettings, skeleton: JPH_Skeleton) ---

	@(link_name="JPH_RagdollSettings_Stabilize")
	jph_ragdoll_settings_stabilize :: proc "c" (settings: JPH_RagdollSettings) -> bool ---

	@(link_name="JPH_RagdollSettings_DisableParentChildCollisions")
	jph_ragdoll_settings_disable_parent_child_collisions :: proc "c" (settings: JPH_RagdollSettings, jointMatrices: ^JPH_Mat4, minSeparationDistance: f32) ---

	@(link_name="JPH_RagdollSettings_CalculateBodyIndexToConstraintIndex")
	jph_ragdoll_settings_calculate_body_index_to_constraint_index :: proc "c" (settings: JPH_RagdollSettings) ---

	@(link_name="JPH_RagdollSettings_GetConstraintIndexForBodyIndex")
	jph_ragdoll_settings_get_constraint_index_for_body_index :: proc "c" (settings: JPH_RagdollSettings, bodyIndex: i32) -> i32 ---

	@(link_name="JPH_RagdollSettings_CalculateConstraintIndexToBodyIdxPair")
	jph_ragdoll_settings_calculate_constraint_index_to_body_idx_pair :: proc "c" (settings: JPH_RagdollSettings) ---

	@(link_name="JPH_RagdollSettings_ResizeParts")
	jph_ragdoll_settings_resize_parts :: proc "c" (settings: JPH_RagdollSettings, count: i32) ---

	@(link_name="JPH_RagdollSettings_GetPartCount")
	jph_ragdoll_settings_get_part_count :: proc "c" (settings: JPH_RagdollSettings) -> i32 ---

	@(link_name="JPH_RagdollSettings_SetPartShape")
	jph_ragdoll_settings_set_part_shape :: proc "c" (settings: JPH_RagdollSettings, partIndex: i32, shape: JPH_Shape) ---

	@(link_name="JPH_RagdollSettings_SetPartPosition")
	jph_ragdoll_settings_set_part_position :: proc "c" (settings: JPH_RagdollSettings, partIndex: i32, position: ^JPH_RVec3) ---

	@(link_name="JPH_RagdollSettings_SetPartRotation")
	jph_ragdoll_settings_set_part_rotation :: proc "c" (settings: JPH_RagdollSettings, partIndex: i32, rotation: ^JPH_Quat) ---

	@(link_name="JPH_RagdollSettings_SetPartMotionType")
	jph_ragdoll_settings_set_part_motion_type :: proc "c" (settings: JPH_RagdollSettings, partIndex: i32, motionType: JPH_MotionType) ---

	@(link_name="JPH_RagdollSettings_SetPartObjectLayer")
	jph_ragdoll_settings_set_part_object_layer :: proc "c" (settings: JPH_RagdollSettings, partIndex: i32, layer: JPH_ObjectLayer) ---

	@(link_name="JPH_RagdollSettings_SetPartMassProperties")
	jph_ragdoll_settings_set_part_mass_properties :: proc "c" (settings: JPH_RagdollSettings, partIndex: i32, mass: f32) ---

	@(link_name="JPH_RagdollSettings_SetPartToParent")
	jph_ragdoll_settings_set_part_to_parent :: proc "c" (settings: JPH_RagdollSettings, partIndex: i32, constraintSettings: ^JPH_SwingTwistConstraintSettings) ---

	@(link_name="JPH_RagdollSettings_CreateRagdoll")
	jph_ragdoll_settings_create_ragdoll :: proc "c" (settings: JPH_RagdollSettings, system: JPH_PhysicsSystem, collisionGroup: JPH_CollisionGroupID, userData: u64) -> JPH_Ragdoll ---

	// --- Ragdoll ---

	@(link_name="JPH_Ragdoll_Destroy")
	jph_ragdoll_destroy :: proc "c" (ragdoll: JPH_Ragdoll) ---

	@(link_name="JPH_Ragdoll_AddToPhysicsSystem")
	jph_ragdoll_add_to_physics_system :: proc "c" (ragdoll: JPH_Ragdoll, activationMode: JPH_Activation, lockBodies: bool) ---

	@(link_name="JPH_Ragdoll_RemoveFromPhysicsSystem")
	jph_ragdoll_remove_from_physics_system :: proc "c" (ragdoll: JPH_Ragdoll, lockBodies: bool) ---

	@(link_name="JPH_Ragdoll_Activate")
	jph_ragdoll_activate :: proc "c" (ragdoll: JPH_Ragdoll, lockBodies: bool) ---

	@(link_name="JPH_Ragdoll_IsActive")
	jph_ragdoll_is_active :: proc "c" (ragdoll: JPH_Ragdoll, lockBodies: bool) -> bool ---

	@(link_name="JPH_Ragdoll_ResetWarmStart")
	jph_ragdoll_reset_warm_start :: proc "c" (ragdoll: JPH_Ragdoll) ---

	@(link_name="JPH_Ragdoll_SetPose")
	jph_ragdoll_set_pose :: proc "c" (ragdoll: JPH_Ragdoll, pose: JPH_SkeletonPose, lockBodies: bool) ---

	@(link_name="JPH_Ragdoll_SetPose2")
	jph_ragdoll_set_pose2 :: proc "c" (ragdoll: JPH_Ragdoll, rootOffset: ^JPH_RVec3, jointMatrices: ^JPH_Mat4, lockBodies: bool) ---

	@(link_name="JPH_Ragdoll_GetPose")
	jph_ragdoll_get_pose :: proc "c" (ragdoll: JPH_Ragdoll, outPose: JPH_SkeletonPose, lockBodies: bool) ---

	@(link_name="JPH_Ragdoll_GetPose2")
	jph_ragdoll_get_pose2 :: proc "c" (ragdoll: JPH_Ragdoll, outRootOffset: ^JPH_RVec3, outJointMatrices: ^JPH_Mat4, lockBodies: bool) ---

	@(link_name="JPH_Ragdoll_DriveToPoseUsingMotors")
	jph_ragdoll_drive_to_pose_using_motors :: proc "c" (ragdoll: JPH_Ragdoll, pose: JPH_SkeletonPose) ---

	@(link_name="JPH_Ragdoll_DriveToPoseUsingKinematics")
	jph_ragdoll_drive_to_pose_using_kinematics :: proc "c" (ragdoll: JPH_Ragdoll, pose: JPH_SkeletonPose, deltaTime: f32, lockBodies: bool) ---

	@(link_name="JPH_Ragdoll_GetBodyCount")
	jph_ragdoll_get_body_count :: proc "c" (ragdoll: JPH_Ragdoll) -> i32 ---

	@(link_name="JPH_Ragdoll_GetBodyID")
	jph_ragdoll_get_body_id :: proc "c" (ragdoll: JPH_Ragdoll, bodyIndex: i32) -> JPH_BodyID ---

	@(link_name="JPH_Ragdoll_GetConstraintCount")
	jph_ragdoll_get_constraint_count :: proc "c" (ragdoll: JPH_Ragdoll) -> i32 ---

	@(link_name="JPH_Ragdoll_GetConstraint")
	jph_ragdoll_get_constraint :: proc "c" (ragdoll: JPH_Ragdoll, constraintIndex: i32) -> JPH_TwoBodyConstraint ---

	@(link_name="JPH_Ragdoll_GetRootTransform")
	jph_ragdoll_get_root_transform :: proc "c" (ragdoll: JPH_Ragdoll, outPosition: ^JPH_RVec3, outRotation: ^JPH_Quat, lockBodies: bool) ---

	@(link_name="JPH_Ragdoll_GetRagdollSettings")
	jph_ragdoll_get_ragdoll_settings :: proc "c" (ragdoll: JPH_Ragdoll) -> JPH_RagdollSettings ---


	// --- CollisionDispatch ---

	@(link_name="JPH_CollisionDispatch_CollideShapeVsShape")
	jph_collision_dispatch_collide_shape_vs_shape :: proc "c" (shape1: JPH_Shape, shape2: JPH_Shape, scale1: ^JPH_Vec3, scale2: ^JPH_Vec3, centerOfMassTransform1: ^JPH_Mat4, centerOfMassTransform2: ^JPH_Mat4, collideShapeSettings: ^JPH_CollideShapeSettings, callback: JPH_CollideShapeCollectorCallback, userData: rawptr, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_CollisionDispatch_CastShapeVsShapeLocalSpace")
	jph_collision_dispatch_cast_shape_vs_shape_local_space :: proc "c" (direction: ^JPH_Vec3, shape1: JPH_Shape, shape2: JPH_Shape, scale1InShape2LocalSpace: ^JPH_Vec3, scale2: ^JPH_Vec3, centerOfMassTransform1InShape2LocalSpace: ^JPH_Mat4, centerOfMassWorldTransform2: ^JPH_Mat4, shapeCastSettings: ^JPH_ShapeCastSettings, callback: JPH_CastShapeCollectorCallback, userData: rawptr, shapeFilter: JPH_ShapeFilter) -> bool ---

	@(link_name="JPH_CollisionDispatch_CastShapeVsShapeWorldSpace")
	jph_collision_dispatch_cast_shape_vs_shape_world_space :: proc "c" (direction: ^JPH_Vec3, shape1: JPH_Shape, shape2: JPH_Shape, scale1: ^JPH_Vec3, inScale2: ^JPH_Vec3, centerOfMassWorldTransform1: ^JPH_Mat4, centerOfMassWorldTransform2: ^JPH_Mat4, shapeCastSettings: ^JPH_ShapeCastSettings, callback: JPH_CastShapeCollectorCallback, userData: rawptr, shapeFilter: JPH_ShapeFilter) -> bool ---

	// --- EstimateCollisionResponse ---

	@(link_name="JPH_EstimateCollisionResponse")
	jph_estimate_collision_response :: proc "c" (body1: JPH_Body, body2: JPH_Body, manifold: JPH_ContactManifold, combinedFriction: f32, combinedRestitution: f32, minVelocityForRestitution: f32, numIterations: u32, result: ^JPH_CollisionEstimationResult) ---

	// --- DebugRenderer ---

	@(link_name="JPH_DebugRenderer_SetProcs")
	jph_debug_renderer_set_procs :: proc "c" (procs: ^JPH_DebugRenderer_Procs) ---

	@(link_name="JPH_DebugRenderer_Create")
	jph_debug_renderer_create :: proc "c" (userData: rawptr) -> JPH_DebugRenderer ---

	@(link_name="JPH_DebugRenderer_Destroy")
	jph_debug_renderer_destroy :: proc "c" (renderer: JPH_DebugRenderer) ---

	@(link_name="JPH_DebugRenderer_NextFrame")
	jph_debug_renderer_next_frame :: proc "c" (renderer: JPH_DebugRenderer) ---

	@(link_name="JPH_DebugRenderer_SetCameraPos")
	jph_debug_renderer_set_camera_pos :: proc "c" (renderer: JPH_DebugRenderer, position: ^JPH_RVec3) ---

	@(link_name="JPH_DebugRenderer_DrawLine")
	jph_debug_renderer_draw_line :: proc "c" (renderer: JPH_DebugRenderer, from: ^JPH_RVec3, to: ^JPH_RVec3, color: JPH_Color) ---

	@(link_name="JPH_DebugRenderer_DrawWireBox")
	jph_debug_renderer_draw_wire_box :: proc "c" (renderer: JPH_DebugRenderer, box: ^JPH_AABox, color: JPH_Color) ---

	@(link_name="JPH_DebugRenderer_DrawWireBox2")
	jph_debug_renderer_draw_wire_box2 :: proc "c" (renderer: JPH_DebugRenderer, mtx: ^JPH_RMat4, box: ^JPH_AABox, color: JPH_Color) ---

	@(link_name="JPH_DebugRenderer_DrawMarker")
	jph_debug_renderer_draw_marker :: proc "c" (renderer: JPH_DebugRenderer, position: ^JPH_RVec3, color: JPH_Color, size: f32) ---

	@(link_name="JPH_DebugRenderer_DrawArrow")
	jph_debug_renderer_draw_arrow :: proc "c" (renderer: JPH_DebugRenderer, from: ^JPH_RVec3, to: ^JPH_RVec3, color: JPH_Color, size: f32) ---

	@(link_name="JPH_DebugRenderer_DrawCoordinateSystem")
	jph_debug_renderer_draw_coordinate_system :: proc "c" (renderer: JPH_DebugRenderer, mtx: ^JPH_RMat4, size: f32) ---

	@(link_name="JPH_DebugRenderer_DrawPlane")
	jph_debug_renderer_draw_plane :: proc "c" (renderer: JPH_DebugRenderer, point: ^JPH_RVec3, normal: ^JPH_Vec3, color: JPH_Color, size: f32) ---

	@(link_name="JPH_DebugRenderer_DrawWireTriangle")
	jph_debug_renderer_draw_wire_triangle :: proc "c" (renderer: JPH_DebugRenderer, v1: ^JPH_RVec3, v2: ^JPH_RVec3, v3: ^JPH_RVec3, color: JPH_Color) ---

	@(link_name="JPH_DebugRenderer_DrawWireSphere")
	jph_debug_renderer_draw_wire_sphere :: proc "c" (renderer: JPH_DebugRenderer, center: ^JPH_RVec3, radius: f32, color: JPH_Color, level: i32) ---

	@(link_name="JPH_DebugRenderer_DrawWireUnitSphere")
	jph_debug_renderer_draw_wire_unit_sphere :: proc "c" (renderer: JPH_DebugRenderer, mtx: ^JPH_RMat4, color: JPH_Color, level: i32) ---

	@(link_name="JPH_DebugRenderer_DrawTriangle")
	jph_debug_renderer_draw_triangle :: proc "c" (renderer: JPH_DebugRenderer, v1: ^JPH_RVec3, v2: ^JPH_RVec3, v3: ^JPH_RVec3, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow) ---

	@(link_name="JPH_DebugRenderer_DrawBox")
	jph_debug_renderer_draw_box :: proc "c" (renderer: JPH_DebugRenderer, box: ^JPH_AABox, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawBox2")
	jph_debug_renderer_draw_box2 :: proc "c" (renderer: JPH_DebugRenderer, mtx: ^JPH_RMat4, box: ^JPH_AABox, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawSphere")
	jph_debug_renderer_draw_sphere :: proc "c" (renderer: JPH_DebugRenderer, center: ^JPH_RVec3, radius: f32, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawUnitSphere")
	jph_debug_renderer_draw_unit_sphere :: proc "c" (renderer: JPH_DebugRenderer, mtx: ^JPH_RMat4, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawCapsule")
	jph_debug_renderer_draw_capsule :: proc "c" (renderer: JPH_DebugRenderer, mtx: ^JPH_RMat4, halfHeightOfCylinder: f32, radius: f32, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawCylinder")
	jph_debug_renderer_draw_cylinder :: proc "c" (renderer: JPH_DebugRenderer, mtx: ^JPH_RMat4, halfHeight: f32, radius: f32, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawOpenCone")
	jph_debug_renderer_draw_open_cone :: proc "c" (renderer: JPH_DebugRenderer, top: ^JPH_RVec3, axis: ^JPH_Vec3, perpendicular: ^JPH_Vec3, halfAngle: f32, length: f32, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawSwingConeLimits")
	jph_debug_renderer_draw_swing_cone_limits :: proc "c" (renderer: JPH_DebugRenderer, mtx: ^JPH_RMat4, swingYHalfAngle: f32, swingZHalfAngle: f32, edgeLength: f32, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawSwingPyramidLimits")
	jph_debug_renderer_draw_swing_pyramid_limits :: proc "c" (renderer: JPH_DebugRenderer, mtx: ^JPH_RMat4, minSwingYAngle: f32, maxSwingYAngle: f32, minSwingZAngle: f32, maxSwingZAngle: f32, edgeLength: f32, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawPie")
	jph_debug_renderer_draw_pie :: proc "c" (renderer: JPH_DebugRenderer, center: ^JPH_RVec3, radius: f32, normal: ^JPH_Vec3, axis: ^JPH_Vec3, minAngle: f32, maxAngle: f32, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---

	@(link_name="JPH_DebugRenderer_DrawTaperedCylinder")
	jph_debug_renderer_draw_tapered_cylinder :: proc "c" (renderer: JPH_DebugRenderer, inMatrix: ^JPH_RMat4, top: f32, bottom: f32, topRadius: f32, bottomRadius: f32, color: JPH_Color, castShadow: JPH_DebugRenderer_CastShadow, drawMode: JPH_DebugRenderer_DrawMode) ---


	// --- VehicleConstraint ---

	@(link_name="JPH_VehicleConstraintSettings_Init")
	jph_vehicle_constraint_settings_init :: proc "c" (settings: ^JPH_VehicleConstraintSettings) ---

	@(link_name="JPH_VehicleConstraint_Create")
	jph_vehicle_constraint_create :: proc "c" (body: JPH_Body, settings: ^JPH_VehicleConstraintSettings) -> JPH_VehicleConstraint ---

	@(link_name="JPH_VehicleConstraint_AsPhysicsStepListener")
	jph_vehicle_constraint_as_physics_step_listener :: proc "c" (constraint: JPH_VehicleConstraint) -> JPH_PhysicsStepListener ---

	@(link_name="JPH_VehicleConstraint_SetMaxPitchRollAngle")
	jph_vehicle_constraint_set_max_pitch_roll_angle :: proc "c" (constraint: JPH_VehicleConstraint, maxPitchRollAngle: f32) ---

	@(link_name="JPH_VehicleConstraint_SetVehicleCollisionTester")
	jph_vehicle_constraint_set_vehicle_collision_tester :: proc "c" (constraint: JPH_VehicleConstraint, tester: JPH_VehicleCollisionTester) ---

	@(link_name="JPH_VehicleConstraint_OverrideGravity")
	jph_vehicle_constraint_override_gravity :: proc "c" (constraint: JPH_VehicleConstraint, value: ^JPH_Vec3) ---

	@(link_name="JPH_VehicleConstraint_IsGravityOverridden")
	jph_vehicle_constraint_is_gravity_overridden :: proc "c" (constraint: JPH_VehicleConstraint) -> bool ---

	@(link_name="JPH_VehicleConstraint_GetGravityOverride")
	jph_vehicle_constraint_get_gravity_override :: proc "c" (constraint: JPH_VehicleConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_VehicleConstraint_ResetGravityOverride")
	jph_vehicle_constraint_reset_gravity_override :: proc "c" (constraint: JPH_VehicleConstraint) ---

	@(link_name="JPH_VehicleConstraint_GetLocalForward")
	jph_vehicle_constraint_get_local_forward :: proc "c" (constraint: JPH_VehicleConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_VehicleConstraint_GetLocalUp")
	jph_vehicle_constraint_get_local_up :: proc "c" (constraint: JPH_VehicleConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_VehicleConstraint_GetWorldUp")
	jph_vehicle_constraint_get_world_up :: proc "c" (constraint: JPH_VehicleConstraint, result: ^JPH_Vec3) ---

	@(link_name="JPH_VehicleConstraint_GetVehicleBody")
	jph_vehicle_constraint_get_vehicle_body :: proc "c" (constraint: JPH_VehicleConstraint) -> JPH_Body ---

	@(link_name="JPH_VehicleConstraint_GetController")
	jph_vehicle_constraint_get_controller :: proc "c" (constraint: JPH_VehicleConstraint) -> JPH_VehicleController ---

	@(link_name="JPH_VehicleConstraint_GetWheelsCount")
	jph_vehicle_constraint_get_wheels_count :: proc "c" (constraint: JPH_VehicleConstraint) -> u32 ---

	@(link_name="JPH_VehicleConstraint_GetWheel")
	jph_vehicle_constraint_get_wheel :: proc "c" (constraint: JPH_VehicleConstraint, index: u32) -> JPH_Wheel ---

	@(link_name="JPH_VehicleConstraint_GetWheelLocalBasis")
	jph_vehicle_constraint_get_wheel_local_basis :: proc "c" (constraint: JPH_VehicleConstraint, wheel: JPH_Wheel, outForward: ^JPH_Vec3, outUp: ^JPH_Vec3, outRight: ^JPH_Vec3) ---

	@(link_name="JPH_VehicleConstraint_GetWheelLocalTransform")
	jph_vehicle_constraint_get_wheel_local_transform :: proc "c" (constraint: JPH_VehicleConstraint, wheelIndex: u32, wheelRight: ^JPH_Vec3, wheelUp: ^JPH_Vec3, result: ^JPH_Mat4) ---

	@(link_name="JPH_VehicleConstraint_GetWheelWorldTransform")
	jph_vehicle_constraint_get_wheel_world_transform :: proc "c" (constraint: JPH_VehicleConstraint, wheelIndex: u32, wheelRight: ^JPH_Vec3, wheelUp: ^JPH_Vec3, result: ^JPH_RMat4) ---

	// --- WheelSettings / Wheel ---

	@(link_name="JPH_WheelSettings_Create")
	jph_wheel_settings_create :: proc "c" () -> JPH_WheelSettings ---

	@(link_name="JPH_WheelSettings_Destroy")
	jph_wheel_settings_destroy :: proc "c" (settings: JPH_WheelSettings) ---

	@(link_name="JPH_WheelSettings_GetPosition")
	jph_wheel_settings_get_position :: proc "c" (settings: JPH_WheelSettings, result: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_SetPosition")
	jph_wheel_settings_set_position :: proc "c" (settings: JPH_WheelSettings, value: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_GetSuspensionForcePoint")
	jph_wheel_settings_get_suspension_force_point :: proc "c" (settings: JPH_WheelSettings, result: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_SetSuspensionForcePoint")
	jph_wheel_settings_set_suspension_force_point :: proc "c" (settings: JPH_WheelSettings, value: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_GetSuspensionDirection")
	jph_wheel_settings_get_suspension_direction :: proc "c" (settings: JPH_WheelSettings, result: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_SetSuspensionDirection")
	jph_wheel_settings_set_suspension_direction :: proc "c" (settings: JPH_WheelSettings, value: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_GetSteeringAxis")
	jph_wheel_settings_get_steering_axis :: proc "c" (settings: JPH_WheelSettings, result: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_SetSteeringAxis")
	jph_wheel_settings_set_steering_axis :: proc "c" (settings: JPH_WheelSettings, value: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_GetWheelUp")
	jph_wheel_settings_get_wheel_up :: proc "c" (settings: JPH_WheelSettings, result: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_SetWheelUp")
	jph_wheel_settings_set_wheel_up :: proc "c" (settings: JPH_WheelSettings, value: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_GetWheelForward")
	jph_wheel_settings_get_wheel_forward :: proc "c" (settings: JPH_WheelSettings, result: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_SetWheelForward")
	jph_wheel_settings_set_wheel_forward :: proc "c" (settings: JPH_WheelSettings, value: ^JPH_Vec3) ---

	@(link_name="JPH_WheelSettings_GetSuspensionMinLength")
	jph_wheel_settings_get_suspension_min_length :: proc "c" (settings: JPH_WheelSettings) -> f32 ---

	@(link_name="JPH_WheelSettings_SetSuspensionMinLength")
	jph_wheel_settings_set_suspension_min_length :: proc "c" (settings: JPH_WheelSettings, value: f32) ---

	@(link_name="JPH_WheelSettings_GetSuspensionMaxLength")
	jph_wheel_settings_get_suspension_max_length :: proc "c" (settings: JPH_WheelSettings) -> f32 ---

	@(link_name="JPH_WheelSettings_SetSuspensionMaxLength")
	jph_wheel_settings_set_suspension_max_length :: proc "c" (settings: JPH_WheelSettings, value: f32) ---

	@(link_name="JPH_WheelSettings_GetSuspensionPreloadLength")
	jph_wheel_settings_get_suspension_preload_length :: proc "c" (settings: JPH_WheelSettings) -> f32 ---

	@(link_name="JPH_WheelSettings_SetSuspensionPreloadLength")
	jph_wheel_settings_set_suspension_preload_length :: proc "c" (settings: JPH_WheelSettings, value: f32) ---

	@(link_name="JPH_WheelSettings_GetSuspensionSpring")
	jph_wheel_settings_get_suspension_spring :: proc "c" (settings: JPH_WheelSettings, result: ^JPH_SpringSettings) ---

	@(link_name="JPH_WheelSettings_SetSuspensionSpring")
	jph_wheel_settings_set_suspension_spring :: proc "c" (settings: JPH_WheelSettings, springSettings: ^JPH_SpringSettings) ---

	@(link_name="JPH_WheelSettings_GetRadius")
	jph_wheel_settings_get_radius :: proc "c" (settings: JPH_WheelSettings) -> f32 ---

	@(link_name="JPH_WheelSettings_SetRadius")
	jph_wheel_settings_set_radius :: proc "c" (settings: JPH_WheelSettings, value: f32) ---

	@(link_name="JPH_WheelSettings_GetWidth")
	jph_wheel_settings_get_width :: proc "c" (settings: JPH_WheelSettings) -> f32 ---

	@(link_name="JPH_WheelSettings_SetWidth")
	jph_wheel_settings_set_width :: proc "c" (settings: JPH_WheelSettings, value: f32) ---

	@(link_name="JPH_WheelSettings_GetEnableSuspensionForcePoint")
	jph_wheel_settings_get_enable_suspension_force_point :: proc "c" (settings: JPH_WheelSettings) -> bool ---

	@(link_name="JPH_WheelSettings_SetEnableSuspensionForcePoint")
	jph_wheel_settings_set_enable_suspension_force_point :: proc "c" (settings: JPH_WheelSettings, value: bool) ---

	@(link_name="JPH_Wheel_Create")
	jph_wheel_create :: proc "c" (settings: JPH_WheelSettings) -> JPH_Wheel ---

	@(link_name="JPH_Wheel_Destroy")
	jph_wheel_destroy :: proc "c" (wheel: JPH_Wheel) ---

	@(link_name="JPH_Wheel_GetSettings")
	jph_wheel_get_settings :: proc "c" (wheel: JPH_Wheel) -> JPH_WheelSettings ---

	@(link_name="JPH_Wheel_GetAngularVelocity")
	jph_wheel_get_angular_velocity :: proc "c" (wheel: JPH_Wheel) -> f32 ---

	@(link_name="JPH_Wheel_SetAngularVelocity")
	jph_wheel_set_angular_velocity :: proc "c" (wheel: JPH_Wheel, value: f32) ---

	@(link_name="JPH_Wheel_GetRotationAngle")
	jph_wheel_get_rotation_angle :: proc "c" (wheel: JPH_Wheel) -> f32 ---

	@(link_name="JPH_Wheel_SetRotationAngle")
	jph_wheel_set_rotation_angle :: proc "c" (wheel: JPH_Wheel, value: f32) ---

	@(link_name="JPH_Wheel_GetSteerAngle")
	jph_wheel_get_steer_angle :: proc "c" (wheel: JPH_Wheel) -> f32 ---

	@(link_name="JPH_Wheel_SetSteerAngle")
	jph_wheel_set_steer_angle :: proc "c" (wheel: JPH_Wheel, value: f32) ---

	@(link_name="JPH_Wheel_HasContact")
	jph_wheel_has_contact :: proc "c" (wheel: JPH_Wheel) -> bool ---

	@(link_name="JPH_Wheel_GetContactBodyID")
	jph_wheel_get_contact_body_id :: proc "c" (wheel: JPH_Wheel) -> JPH_BodyID ---

	@(link_name="JPH_Wheel_GetContactSubShapeID")
	jph_wheel_get_contact_sub_shape_id :: proc "c" (wheel: JPH_Wheel) -> JPH_SubShapeID ---

	@(link_name="JPH_Wheel_GetContactPosition")
	jph_wheel_get_contact_position :: proc "c" (wheel: JPH_Wheel, result: ^JPH_RVec3) ---

	@(link_name="JPH_Wheel_GetContactPointVelocity")
	jph_wheel_get_contact_point_velocity :: proc "c" (wheel: JPH_Wheel, result: ^JPH_Vec3) ---

	@(link_name="JPH_Wheel_GetContactNormal")
	jph_wheel_get_contact_normal :: proc "c" (wheel: JPH_Wheel, result: ^JPH_Vec3) ---

	@(link_name="JPH_Wheel_GetContactLongitudinal")
	jph_wheel_get_contact_longitudinal :: proc "c" (wheel: JPH_Wheel, result: ^JPH_Vec3) ---

	@(link_name="JPH_Wheel_GetContactLateral")
	jph_wheel_get_contact_lateral :: proc "c" (wheel: JPH_Wheel, result: ^JPH_Vec3) ---

	@(link_name="JPH_Wheel_GetSuspensionLength")
	jph_wheel_get_suspension_length :: proc "c" (wheel: JPH_Wheel) -> f32 ---

	@(link_name="JPH_Wheel_GetSuspensionLambda")
	jph_wheel_get_suspension_lambda :: proc "c" (wheel: JPH_Wheel) -> f32 ---

	@(link_name="JPH_Wheel_GetLongitudinalLambda")
	jph_wheel_get_longitudinal_lambda :: proc "c" (wheel: JPH_Wheel) -> f32 ---

	@(link_name="JPH_Wheel_GetLateralLambda")
	jph_wheel_get_lateral_lambda :: proc "c" (wheel: JPH_Wheel) -> f32 ---

	@(link_name="JPH_Wheel_HasHitHardPoint")
	jph_wheel_has_hit_hard_point :: proc "c" (wheel: JPH_Wheel) -> bool ---

	// --- VehicleAntiRollBar ---

	@(link_name="JPH_VehicleAntiRollBar_Init")
	jph_vehicle_anti_roll_bar_init :: proc "c" (antiRollBar: ^JPH_VehicleAntiRollBar) ---

	// --- VehicleEngineSettings ---

	@(link_name="JPH_VehicleEngineSettings_Init")
	jph_vehicle_engine_settings_init :: proc "c" (settings: ^JPH_VehicleEngineSettings) ---

	// --- VehicleEngine ---

	@(link_name="JPH_VehicleEngine_ClampRPM")
	jph_vehicle_engine_clamp_rpm :: proc "c" (engine: JPH_VehicleEngine) ---

	@(link_name="JPH_VehicleEngine_GetCurrentRPM")
	jph_vehicle_engine_get_current_rpm :: proc "c" (engine: JPH_VehicleEngine) -> f32 ---

	@(link_name="JPH_VehicleEngine_SetCurrentRPM")
	jph_vehicle_engine_set_current_rpm :: proc "c" (engine: JPH_VehicleEngine, rpm: f32) ---

	@(link_name="JPH_VehicleEngine_GetAngularVelocity")
	jph_vehicle_engine_get_angular_velocity :: proc "c" (engine: JPH_VehicleEngine) -> f32 ---

	@(link_name="JPH_VehicleEngine_GetTorque")
	jph_vehicle_engine_get_torque :: proc "c" (engine: JPH_VehicleEngine, acceleration: f32) -> f32 ---

	@(link_name="JPH_VehicleEngine_ApplyTorque")
	jph_vehicle_engine_apply_torque :: proc "c" (engine: JPH_VehicleEngine, torque: f32, deltaTime: f32) ---

	@(link_name="JPH_VehicleEngine_ApplyDamping")
	jph_vehicle_engine_apply_damping :: proc "c" (engine: JPH_VehicleEngine, deltaTime: f32) ---

	@(link_name="JPH_VehicleEngine_AllowSleep")
	jph_vehicle_engine_allow_sleep :: proc "c" (engine: JPH_VehicleEngine) -> bool ---

	// --- VehicleDifferentialSettings ---

	@(link_name="JPH_VehicleDifferentialSettings_Init")
	jph_vehicle_differential_settings_init :: proc "c" (settings: ^JPH_VehicleDifferentialSettings) ---

	// --- VehicleTransmissionSettings ---

	@(link_name="JPH_VehicleTransmissionSettings_Create")
	jph_vehicle_transmission_settings_create :: proc "c" () -> JPH_VehicleTransmissionSettings ---

	@(link_name="JPH_VehicleTransmissionSettings_Destroy")
	jph_vehicle_transmission_settings_destroy :: proc "c" (settings: JPH_VehicleTransmissionSettings) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetMode")
	jph_vehicle_transmission_settings_get_mode :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> JPH_TransmissionMode ---

	@(link_name="JPH_VehicleTransmissionSettings_SetMode")
	jph_vehicle_transmission_settings_set_mode :: proc "c" (settings: JPH_VehicleTransmissionSettings, value: JPH_TransmissionMode) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetGearRatioCount")
	jph_vehicle_transmission_settings_get_gear_ratio_count :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> u32 ---

	@(link_name="JPH_VehicleTransmissionSettings_GetGearRatio")
	jph_vehicle_transmission_settings_get_gear_ratio :: proc "c" (settings: JPH_VehicleTransmissionSettings, index: u32) -> f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetGearRatio")
	jph_vehicle_transmission_settings_set_gear_ratio :: proc "c" (settings: JPH_VehicleTransmissionSettings, index: u32, value: f32) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetGearRatios")
	jph_vehicle_transmission_settings_get_gear_ratios :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> ^f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetGearRatios")
	jph_vehicle_transmission_settings_set_gear_ratios :: proc "c" (settings: JPH_VehicleTransmissionSettings, values: ^f32, count: u32) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetReverseGearRatioCount")
	jph_vehicle_transmission_settings_get_reverse_gear_ratio_count :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> u32 ---

	@(link_name="JPH_VehicleTransmissionSettings_GetReverseGearRatio")
	jph_vehicle_transmission_settings_get_reverse_gear_ratio :: proc "c" (settings: JPH_VehicleTransmissionSettings, index: u32) -> f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetReverseGearRatio")
	jph_vehicle_transmission_settings_set_reverse_gear_ratio :: proc "c" (settings: JPH_VehicleTransmissionSettings, index: u32, value: f32) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetReverseGearRatios")
	jph_vehicle_transmission_settings_get_reverse_gear_ratios :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> ^f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetReverseGearRatios")
	jph_vehicle_transmission_settings_set_reverse_gear_ratios :: proc "c" (settings: JPH_VehicleTransmissionSettings, values: ^f32, count: u32) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetSwitchTime")
	jph_vehicle_transmission_settings_get_switch_time :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetSwitchTime")
	jph_vehicle_transmission_settings_set_switch_time :: proc "c" (settings: JPH_VehicleTransmissionSettings, value: f32) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetClutchReleaseTime")
	jph_vehicle_transmission_settings_get_clutch_release_time :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetClutchReleaseTime")
	jph_vehicle_transmission_settings_set_clutch_release_time :: proc "c" (settings: JPH_VehicleTransmissionSettings, value: f32) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetSwitchLatency")
	jph_vehicle_transmission_settings_get_switch_latency :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetSwitchLatency")
	jph_vehicle_transmission_settings_set_switch_latency :: proc "c" (settings: JPH_VehicleTransmissionSettings, value: f32) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetShiftUpRPM")
	jph_vehicle_transmission_settings_get_shift_up_rpm :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetShiftUpRPM")
	jph_vehicle_transmission_settings_set_shift_up_rpm :: proc "c" (settings: JPH_VehicleTransmissionSettings, value: f32) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetShiftDownRPM")
	jph_vehicle_transmission_settings_get_shift_down_rpm :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetShiftDownRPM")
	jph_vehicle_transmission_settings_set_shift_down_rpm :: proc "c" (settings: JPH_VehicleTransmissionSettings, value: f32) ---

	@(link_name="JPH_VehicleTransmissionSettings_GetClutchStrength")
	jph_vehicle_transmission_settings_get_clutch_strength :: proc "c" (settings: JPH_VehicleTransmissionSettings) -> f32 ---

	@(link_name="JPH_VehicleTransmissionSettings_SetClutchStrength")
	jph_vehicle_transmission_settings_set_clutch_strength :: proc "c" (settings: JPH_VehicleTransmissionSettings, value: f32) ---

	// --- VehicleTransmission ---

	@(link_name="JPH_VehicleTransmission_SetMode")
	jph_vehicle_transmission_set_mode :: proc "c" (transmission: JPH_VehicleTransmission, mode: JPH_TransmissionMode) ---

	@(link_name="JPH_VehicleTransmission_Set")
	jph_vehicle_transmission_set :: proc "c" (transmission: JPH_VehicleTransmission, currentGear: i32, clutchFriction: f32) ---

	@(link_name="JPH_VehicleTransmission_Update")
	jph_vehicle_transmission_update :: proc "c" (transmission: JPH_VehicleTransmission, deltaTime: f32, currentRPM: f32, forwardInput: f32, canShiftUp: bool) ---

	@(link_name="JPH_VehicleTransmission_GetCurrentGear")
	jph_vehicle_transmission_get_current_gear :: proc "c" (transmission: JPH_VehicleTransmission) -> i32 ---

	@(link_name="JPH_VehicleTransmission_GetClutchFriction")
	jph_vehicle_transmission_get_clutch_friction :: proc "c" (transmission: JPH_VehicleTransmission) -> f32 ---

	@(link_name="JPH_VehicleTransmission_IsSwitchingGear")
	jph_vehicle_transmission_is_switching_gear :: proc "c" (transmission: JPH_VehicleTransmission) -> bool ---

	@(link_name="JPH_VehicleTransmission_GetCurrentRatio")
	jph_vehicle_transmission_get_current_ratio :: proc "c" (transmission: JPH_VehicleTransmission) -> f32 ---

	@(link_name="JPH_VehicleTransmission_AllowSleep")
	jph_vehicle_transmission_allow_sleep :: proc "c" (transmission: JPH_VehicleTransmission) -> bool ---


	// --- VehicleCollisionTester ---

	@(link_name="JPH_VehicleCollisionTester_Destroy")
	jph_vehicle_collision_tester_destroy :: proc "c" (tester: JPH_VehicleCollisionTester) ---

	@(link_name="JPH_VehicleCollisionTester_GetObjectLayer")
	jph_vehicle_collision_tester_get_object_layer :: proc "c" (tester: JPH_VehicleCollisionTester) -> JPH_ObjectLayer ---

	@(link_name="JPH_VehicleCollisionTester_SetObjectLayer")
	jph_vehicle_collision_tester_set_object_layer :: proc "c" (tester: JPH_VehicleCollisionTester, value: JPH_ObjectLayer) ---

	@(link_name="JPH_VehicleCollisionTesterRay_Create")
	jph_vehicle_collision_tester_ray_create :: proc "c" (layer: JPH_ObjectLayer, up: ^JPH_Vec3, maxSlopeAngle: f32) -> JPH_VehicleCollisionTesterRay ---

	@(link_name="JPH_VehicleCollisionTesterCastSphere_Create")
	jph_vehicle_collision_tester_cast_sphere_create :: proc "c" (layer: JPH_ObjectLayer, radius: f32, up: ^JPH_Vec3, maxSlopeAngle: f32) -> JPH_VehicleCollisionTesterCastSphere ---

	@(link_name="JPH_VehicleCollisionTesterCastCylinder_Create")
	jph_vehicle_collision_tester_cast_cylinder_create :: proc "c" (layer: JPH_ObjectLayer, convexRadiusFraction: f32) -> JPH_VehicleCollisionTesterCastCylinder ---

	// --- VehicleControllerSettings / VehicleController ---

	@(link_name="JPH_VehicleControllerSettings_Destroy")
	jph_vehicle_controller_settings_destroy :: proc "c" (settings: JPH_VehicleControllerSettings) ---

	@(link_name="JPH_VehicleController_GetConstraint")
	jph_vehicle_controller_get_constraint :: proc "c" (controller: JPH_VehicleController) -> JPH_VehicleConstraint ---

	// --- WheelSettingsWV / WheelWV / WheeledVehicleController ---

	@(link_name="JPH_WheelSettingsWV_Create")
	jph_wheel_settings_wv_create :: proc "c" () -> JPH_WheelSettingsWV ---

	@(link_name="JPH_WheelSettingsWV_GetInertia")
	jph_wheel_settings_wv_get_inertia :: proc "c" (settings: JPH_WheelSettingsWV) -> f32 ---

	@(link_name="JPH_WheelSettingsWV_SetInertia")
	jph_wheel_settings_wv_set_inertia :: proc "c" (settings: JPH_WheelSettingsWV, value: f32) ---

	@(link_name="JPH_WheelSettingsWV_GetAngularDamping")
	jph_wheel_settings_wv_get_angular_damping :: proc "c" (settings: JPH_WheelSettingsWV) -> f32 ---

	@(link_name="JPH_WheelSettingsWV_SetAngularDamping")
	jph_wheel_settings_wv_set_angular_damping :: proc "c" (settings: JPH_WheelSettingsWV, value: f32) ---

	@(link_name="JPH_WheelSettingsWV_GetMaxSteerAngle")
	jph_wheel_settings_wv_get_max_steer_angle :: proc "c" (settings: JPH_WheelSettingsWV) -> f32 ---

	@(link_name="JPH_WheelSettingsWV_SetMaxSteerAngle")
	jph_wheel_settings_wv_set_max_steer_angle :: proc "c" (settings: JPH_WheelSettingsWV, value: f32) ---

	@(link_name="JPH_WheelSettingsWV_GetLongitudinalFriction")
	jph_wheel_settings_wv_get_longitudinal_friction :: proc "c" (settings: JPH_WheelSettingsWV) -> JPH_LinearCurve ---

	@(link_name="JPH_WheelSettingsWV_SetLongitudinalFriction")
	jph_wheel_settings_wv_set_longitudinal_friction :: proc "c" (settings: JPH_WheelSettingsWV, value: JPH_LinearCurve) ---

	@(link_name="JPH_WheelSettingsWV_GetLateralFriction")
	jph_wheel_settings_wv_get_lateral_friction :: proc "c" (settings: JPH_WheelSettingsWV) -> JPH_LinearCurve ---

	@(link_name="JPH_WheelSettingsWV_SetLateralFriction")
	jph_wheel_settings_wv_set_lateral_friction :: proc "c" (settings: JPH_WheelSettingsWV, value: JPH_LinearCurve) ---

	@(link_name="JPH_WheelSettingsWV_GetMaxBrakeTorque")
	jph_wheel_settings_wv_get_max_brake_torque :: proc "c" (settings: JPH_WheelSettingsWV) -> f32 ---

	@(link_name="JPH_WheelSettingsWV_SetMaxBrakeTorque")
	jph_wheel_settings_wv_set_max_brake_torque :: proc "c" (settings: JPH_WheelSettingsWV, value: f32) ---

	@(link_name="JPH_WheelSettingsWV_GetMaxHandBrakeTorque")
	jph_wheel_settings_wv_get_max_hand_brake_torque :: proc "c" (settings: JPH_WheelSettingsWV) -> f32 ---

	@(link_name="JPH_WheelSettingsWV_SetMaxHandBrakeTorque")
	jph_wheel_settings_wv_set_max_hand_brake_torque :: proc "c" (settings: JPH_WheelSettingsWV, value: f32) ---

	@(link_name="JPH_WheelWV_Create")
	jph_wheel_wv_create :: proc "c" (settings: JPH_WheelSettingsWV) -> JPH_WheelWV ---

	@(link_name="JPH_WheelWV_GetSettings")
	jph_wheel_wv_get_settings :: proc "c" (wheel: JPH_WheelWV) -> JPH_WheelSettingsWV ---

	@(link_name="JPH_WheelWV_ApplyTorque")
	jph_wheel_wv_apply_torque :: proc "c" (wheel: JPH_WheelWV, torque: f32, deltaTime: f32) ---

	@(link_name="JPH_WheeledVehicleControllerSettings_Create")
	jph_wheeled_vehicle_controller_settings_create :: proc "c" () -> JPH_WheeledVehicleControllerSettings ---

	@(link_name="JPH_WheeledVehicleControllerSettings_GetEngine")
	jph_wheeled_vehicle_controller_settings_get_engine :: proc "c" (settings: JPH_WheeledVehicleControllerSettings, result: ^JPH_VehicleEngineSettings) ---

	@(link_name="JPH_WheeledVehicleControllerSettings_SetEngine")
	jph_wheeled_vehicle_controller_settings_set_engine :: proc "c" (settings: JPH_WheeledVehicleControllerSettings, value: ^JPH_VehicleEngineSettings) ---

	@(link_name="JPH_WheeledVehicleControllerSettings_GetTransmission")
	jph_wheeled_vehicle_controller_settings_get_transmission :: proc "c" (settings: JPH_WheeledVehicleControllerSettings) -> JPH_VehicleTransmissionSettings ---

	@(link_name="JPH_WheeledVehicleControllerSettings_SetTransmission")
	jph_wheeled_vehicle_controller_settings_set_transmission :: proc "c" (settings: JPH_WheeledVehicleControllerSettings, value: JPH_VehicleTransmissionSettings) ---

	@(link_name="JPH_WheeledVehicleControllerSettings_GetDifferentialsCount")
	jph_wheeled_vehicle_controller_settings_get_differentials_count :: proc "c" (settings: JPH_WheeledVehicleControllerSettings) -> u32 ---

	@(link_name="JPH_WheeledVehicleControllerSettings_SetDifferentialsCount")
	jph_wheeled_vehicle_controller_settings_set_differentials_count :: proc "c" (settings: JPH_WheeledVehicleControllerSettings, count: u32) ---

	@(link_name="JPH_WheeledVehicleControllerSettings_GetDifferential")
	jph_wheeled_vehicle_controller_settings_get_differential :: proc "c" (settings: JPH_WheeledVehicleControllerSettings, index: u32, result: ^JPH_VehicleDifferentialSettings) ---

	@(link_name="JPH_WheeledVehicleControllerSettings_SetDifferential")
	jph_wheeled_vehicle_controller_settings_set_differential :: proc "c" (settings: JPH_WheeledVehicleControllerSettings, index: u32, value: ^JPH_VehicleDifferentialSettings) ---

	@(link_name="JPH_WheeledVehicleControllerSettings_SetDifferentials")
	jph_wheeled_vehicle_controller_settings_set_differentials :: proc "c" (settings: JPH_WheeledVehicleControllerSettings, values: ^JPH_VehicleDifferentialSettings, count: u32) ---

	@(link_name="JPH_WheeledVehicleControllerSettings_AddDifferential")
	jph_wheeled_vehicle_controller_settings_add_differential :: proc "c" (settings: JPH_WheeledVehicleControllerSettings, leftWheel: i32, rightWheel: i32) ---

	@(link_name="JPH_WheeledVehicleControllerSettings_GetDifferentialLimitedSlipRatio")
	jph_wheeled_vehicle_controller_settings_get_differential_limited_slip_ratio :: proc "c" (settings: JPH_WheeledVehicleControllerSettings) -> f32 ---

	@(link_name="JPH_WheeledVehicleControllerSettings_SetDifferentialLimitedSlipRatio")
	jph_wheeled_vehicle_controller_settings_set_differential_limited_slip_ratio :: proc "c" (settings: JPH_WheeledVehicleControllerSettings, value: f32) ---

	@(link_name="JPH_WheeledVehicleController_SetDriverInput")
	jph_wheeled_vehicle_controller_set_driver_input :: proc "c" (controller: JPH_WheeledVehicleController, forward: f32, right: f32, brake: f32, handBrake: f32) ---

	@(link_name="JPH_WheeledVehicleController_SetForwardInput")
	jph_wheeled_vehicle_controller_set_forward_input :: proc "c" (controller: JPH_WheeledVehicleController, forward: f32) ---

	@(link_name="JPH_WheeledVehicleController_GetForwardInput")
	jph_wheeled_vehicle_controller_get_forward_input :: proc "c" (controller: JPH_WheeledVehicleController) -> f32 ---

	@(link_name="JPH_WheeledVehicleController_SetRightInput")
	jph_wheeled_vehicle_controller_set_right_input :: proc "c" (controller: JPH_WheeledVehicleController, rightRatio: f32) ---

	@(link_name="JPH_WheeledVehicleController_GetRightInput")
	jph_wheeled_vehicle_controller_get_right_input :: proc "c" (controller: JPH_WheeledVehicleController) -> f32 ---

	@(link_name="JPH_WheeledVehicleController_SetBrakeInput")
	jph_wheeled_vehicle_controller_set_brake_input :: proc "c" (controller: JPH_WheeledVehicleController, brakeInput: f32) ---

	@(link_name="JPH_WheeledVehicleController_GetBrakeInput")
	jph_wheeled_vehicle_controller_get_brake_input :: proc "c" (controller: JPH_WheeledVehicleController) -> f32 ---

	@(link_name="JPH_WheeledVehicleController_SetHandBrakeInput")
	jph_wheeled_vehicle_controller_set_hand_brake_input :: proc "c" (controller: JPH_WheeledVehicleController, handBrakeInput: f32) ---

	@(link_name="JPH_WheeledVehicleController_GetHandBrakeInput")
	jph_wheeled_vehicle_controller_get_hand_brake_input :: proc "c" (controller: JPH_WheeledVehicleController) -> f32 ---

	@(link_name="JPH_WheeledVehicleController_GetWheelSpeedAtClutch")
	jph_wheeled_vehicle_controller_get_wheel_speed_at_clutch :: proc "c" (controller: JPH_WheeledVehicleController) -> f32 ---

	@(link_name="JPH_WheeledVehicleController_SetTireMaxImpulseCallback")
	jph_wheeled_vehicle_controller_set_tire_max_impulse_callback :: proc "c" (controller: JPH_WheeledVehicleController, tireMaxImpulseCallback: JPH_TireMaxImpulseCallback, userData: rawptr) ---

	@(link_name="JPH_WheeledVehicleController_GetEngine")
	jph_wheeled_vehicle_controller_get_engine :: proc "c" (controller: JPH_WheeledVehicleController) -> JPH_VehicleEngine ---

	@(link_name="JPH_WheeledVehicleController_GetTransmission")
	jph_wheeled_vehicle_controller_get_transmission :: proc "c" (controller: JPH_WheeledVehicleController) -> JPH_VehicleTransmission ---

	// --- WheelSettingsTV / WheelTV / TrackedVehicleController ---

	@(link_name="JPH_WheelSettingsTV_Create")
	jph_wheel_settings_tv_create :: proc "c" () -> JPH_WheelSettingsTV ---

	@(link_name="JPH_WheelSettingsTV_GetLongitudinalFriction")
	jph_wheel_settings_tv_get_longitudinal_friction :: proc "c" (settings: JPH_WheelSettingsTV) -> f32 ---

	@(link_name="JPH_WheelSettingsTV_SetLongitudinalFriction")
	jph_wheel_settings_tv_set_longitudinal_friction :: proc "c" (settings: JPH_WheelSettingsTV, value: f32) ---

	@(link_name="JPH_WheelSettingsTV_GetLateralFriction")
	jph_wheel_settings_tv_get_lateral_friction :: proc "c" (settings: JPH_WheelSettingsTV) -> f32 ---

	@(link_name="JPH_WheelSettingsTV_SetLateralFriction")
	jph_wheel_settings_tv_set_lateral_friction :: proc "c" (settings: JPH_WheelSettingsTV, value: f32) ---

	@(link_name="JPH_WheelTV_Create")
	jph_wheel_tv_create :: proc "c" (settings: JPH_WheelSettingsTV) -> JPH_WheelTV ---

	@(link_name="JPH_WheelTV_GetSettings")
	jph_wheel_tv_get_settings :: proc "c" (wheel: JPH_WheelTV) -> JPH_WheelSettingsTV ---

	@(link_name="JPH_TrackedVehicleControllerSettings_Create")
	jph_tracked_vehicle_controller_settings_create :: proc "c" () -> JPH_TrackedVehicleControllerSettings ---

	@(link_name="JPH_TrackedVehicleControllerSettings_GetEngine")
	jph_tracked_vehicle_controller_settings_get_engine :: proc "c" (settings: JPH_TrackedVehicleControllerSettings, result: ^JPH_VehicleEngineSettings) ---

	@(link_name="JPH_TrackedVehicleControllerSettings_SetEngine")
	jph_tracked_vehicle_controller_settings_set_engine :: proc "c" (settings: JPH_TrackedVehicleControllerSettings, value: ^JPH_VehicleEngineSettings) ---

	@(link_name="JPH_TrackedVehicleControllerSettings_GetTransmission")
	jph_tracked_vehicle_controller_settings_get_transmission :: proc "c" (settings: JPH_TrackedVehicleControllerSettings) -> JPH_VehicleTransmissionSettings ---

	@(link_name="JPH_TrackedVehicleControllerSettings_SetTransmission")
	jph_tracked_vehicle_controller_settings_set_transmission :: proc "c" (settings: JPH_TrackedVehicleControllerSettings, value: JPH_VehicleTransmissionSettings) ---

	@(link_name="JPH_TrackedVehicleControllerSettings_SetTrack")
	jph_tracked_vehicle_controller_settings_set_track :: proc "c" (settings: JPH_TrackedVehicleControllerSettings, index: u32, track: ^JPH_VehicleTrackSettings) ---

	@(link_name="JPH_TrackedVehicleController_SetDriverInput")
	jph_tracked_vehicle_controller_set_driver_input :: proc "c" (controller: JPH_TrackedVehicleController, forward: f32, leftRatio: f32, rightRatio: f32, brake: f32) ---

	@(link_name="JPH_TrackedVehicleController_GetForwardInput")
	jph_tracked_vehicle_controller_get_forward_input :: proc "c" (controller: JPH_TrackedVehicleController) -> f32 ---

	@(link_name="JPH_TrackedVehicleController_SetForwardInput")
	jph_tracked_vehicle_controller_set_forward_input :: proc "c" (controller: JPH_TrackedVehicleController, value: f32) ---

	@(link_name="JPH_TrackedVehicleController_GetLeftRatio")
	jph_tracked_vehicle_controller_get_left_ratio :: proc "c" (controller: JPH_TrackedVehicleController) -> f32 ---

	@(link_name="JPH_TrackedVehicleController_SetLeftRatio")
	jph_tracked_vehicle_controller_set_left_ratio :: proc "c" (controller: JPH_TrackedVehicleController, value: f32) ---

	@(link_name="JPH_TrackedVehicleController_GetRightRatio")
	jph_tracked_vehicle_controller_get_right_ratio :: proc "c" (controller: JPH_TrackedVehicleController) -> f32 ---

	@(link_name="JPH_TrackedVehicleController_SetRightRatio")
	jph_tracked_vehicle_controller_set_right_ratio :: proc "c" (controller: JPH_TrackedVehicleController, value: f32) ---

	@(link_name="JPH_TrackedVehicleController_GetBrakeInput")
	jph_tracked_vehicle_controller_get_brake_input :: proc "c" (controller: JPH_TrackedVehicleController) -> f32 ---

	@(link_name="JPH_TrackedVehicleController_SetBrakeInput")
	jph_tracked_vehicle_controller_set_brake_input :: proc "c" (controller: JPH_TrackedVehicleController, value: f32) ---

	@(link_name="JPH_TrackedVehicleController_GetEngine")
	jph_tracked_vehicle_controller_get_engine :: proc "c" (controller: JPH_TrackedVehicleController) -> JPH_VehicleEngine ---

	@(link_name="JPH_TrackedVehicleController_GetTransmission")
	jph_tracked_vehicle_controller_get_transmission :: proc "c" (controller: JPH_TrackedVehicleController) -> JPH_VehicleTransmission ---

	// --- VehicleTrack ---

	@(link_name="JPH_VehicleTrackSettings_Init")
	jph_vehicle_track_settings_init :: proc "c" (settings: ^JPH_VehicleTrackSettings) ---

	@(link_name="JPH_VehicleTrack_GetAngularVelocity")
	jph_vehicle_track_get_angular_velocity :: proc "c" (track: JPH_VehicleTrack) -> f32 ---

	@(link_name="JPH_VehicleTrack_SetAngularVelocity")
	jph_vehicle_track_set_angular_velocity :: proc "c" (track: JPH_VehicleTrack, velocity: f32) ---

	@(link_name="JPH_VehicleTrack_GetDrivenWheel")
	jph_vehicle_track_get_driven_wheel :: proc "c" (track: JPH_VehicleTrack) -> u32 ---

	@(link_name="JPH_VehicleTrack_GetInertia")
	jph_vehicle_track_get_inertia :: proc "c" (track: JPH_VehicleTrack) -> f32 ---

	@(link_name="JPH_VehicleTrack_GetAngularDamping")
	jph_vehicle_track_get_angular_damping :: proc "c" (track: JPH_VehicleTrack) -> f32 ---

	@(link_name="JPH_VehicleTrack_GetMaxBrakeTorque")
	jph_vehicle_track_get_max_brake_torque :: proc "c" (track: JPH_VehicleTrack) -> f32 ---

	@(link_name="JPH_VehicleTrack_GetDifferentialRatio")
	jph_vehicle_track_get_differential_ratio :: proc "c" (track: JPH_VehicleTrack) -> f32 ---

	@(link_name="JPH_TrackedVehicleController_GetTrack")
	jph_tracked_vehicle_controller_get_track :: proc "c" (controller: JPH_TrackedVehicleController, side: JPH_TrackSide) -> JPH_VehicleTrack ---

	// --- MotorcycleController ---

	@(link_name="JPH_MotorcycleControllerSettings_Create")
	jph_motorcycle_controller_settings_create :: proc "c" () -> JPH_MotorcycleControllerSettings ---

	@(link_name="JPH_MotorcycleControllerSettings_GetMaxLeanAngle")
	jph_motorcycle_controller_settings_get_max_lean_angle :: proc "c" (settings: JPH_MotorcycleControllerSettings) -> f32 ---

	@(link_name="JPH_MotorcycleControllerSettings_SetMaxLeanAngle")
	jph_motorcycle_controller_settings_set_max_lean_angle :: proc "c" (settings: JPH_MotorcycleControllerSettings, value: f32) ---

	@(link_name="JPH_MotorcycleControllerSettings_GetLeanSpringConstant")
	jph_motorcycle_controller_settings_get_lean_spring_constant :: proc "c" (settings: JPH_MotorcycleControllerSettings) -> f32 ---

	@(link_name="JPH_MotorcycleControllerSettings_SetLeanSpringConstant")
	jph_motorcycle_controller_settings_set_lean_spring_constant :: proc "c" (settings: JPH_MotorcycleControllerSettings, value: f32) ---

	@(link_name="JPH_MotorcycleControllerSettings_GetLeanSpringDamping")
	jph_motorcycle_controller_settings_get_lean_spring_damping :: proc "c" (settings: JPH_MotorcycleControllerSettings) -> f32 ---

	@(link_name="JPH_MotorcycleControllerSettings_SetLeanSpringDamping")
	jph_motorcycle_controller_settings_set_lean_spring_damping :: proc "c" (settings: JPH_MotorcycleControllerSettings, value: f32) ---

	@(link_name="JPH_MotorcycleControllerSettings_GetLeanSpringIntegrationCoefficient")
	jph_motorcycle_controller_settings_get_lean_spring_integration_coefficient :: proc "c" (settings: JPH_MotorcycleControllerSettings) -> f32 ---

	@(link_name="JPH_MotorcycleControllerSettings_SetLeanSpringIntegrationCoefficient")
	jph_motorcycle_controller_settings_set_lean_spring_integration_coefficient :: proc "c" (settings: JPH_MotorcycleControllerSettings, value: f32) ---

	@(link_name="JPH_MotorcycleControllerSettings_GetLeanSpringIntegrationCoefficientDecay")
	jph_motorcycle_controller_settings_get_lean_spring_integration_coefficient_decay :: proc "c" (settings: JPH_MotorcycleControllerSettings) -> f32 ---

	@(link_name="JPH_MotorcycleControllerSettings_SetLeanSpringIntegrationCoefficientDecay")
	jph_motorcycle_controller_settings_set_lean_spring_integration_coefficient_decay :: proc "c" (settings: JPH_MotorcycleControllerSettings, value: f32) ---

	@(link_name="JPH_MotorcycleControllerSettings_GetLeanSmoothingFactor")
	jph_motorcycle_controller_settings_get_lean_smoothing_factor :: proc "c" (settings: JPH_MotorcycleControllerSettings) -> f32 ---

	@(link_name="JPH_MotorcycleControllerSettings_SetLeanSmoothingFactor")
	jph_motorcycle_controller_settings_set_lean_smoothing_factor :: proc "c" (settings: JPH_MotorcycleControllerSettings, value: f32) ---

	@(link_name="JPH_MotorcycleController_GetWheelBase")
	jph_motorcycle_controller_get_wheel_base :: proc "c" (controller: JPH_MotorcycleController) -> f32 ---

	@(link_name="JPH_MotorcycleController_IsLeanControllerEnabled")
	jph_motorcycle_controller_is_lean_controller_enabled :: proc "c" (controller: JPH_MotorcycleController) -> bool ---

	@(link_name="JPH_MotorcycleController_EnableLeanController")
	jph_motorcycle_controller_enable_lean_controller :: proc "c" (controller: JPH_MotorcycleController, value: bool) ---

	@(link_name="JPH_MotorcycleController_IsLeanSteeringLimitEnabled")
	jph_motorcycle_controller_is_lean_steering_limit_enabled :: proc "c" (controller: JPH_MotorcycleController) -> bool ---

	@(link_name="JPH_MotorcycleController_EnableLeanSteeringLimit")
	jph_motorcycle_controller_enable_lean_steering_limit :: proc "c" (controller: JPH_MotorcycleController, value: bool) ---

	@(link_name="JPH_MotorcycleController_GetLeanSpringConstant")
	jph_motorcycle_controller_get_lean_spring_constant :: proc "c" (controller: JPH_MotorcycleController) -> f32 ---

	@(link_name="JPH_MotorcycleController_SetLeanSpringConstant")
	jph_motorcycle_controller_set_lean_spring_constant :: proc "c" (controller: JPH_MotorcycleController, value: f32) ---

	@(link_name="JPH_MotorcycleController_GetLeanSpringDamping")
	jph_motorcycle_controller_get_lean_spring_damping :: proc "c" (controller: JPH_MotorcycleController) -> f32 ---

	@(link_name="JPH_MotorcycleController_SetLeanSpringDamping")
	jph_motorcycle_controller_set_lean_spring_damping :: proc "c" (controller: JPH_MotorcycleController, value: f32) ---

	@(link_name="JPH_MotorcycleController_GetLeanSpringIntegrationCoefficient")
	jph_motorcycle_controller_get_lean_spring_integration_coefficient :: proc "c" (controller: JPH_MotorcycleController) -> f32 ---

	@(link_name="JPH_MotorcycleController_SetLeanSpringIntegrationCoefficient")
	jph_motorcycle_controller_set_lean_spring_integration_coefficient :: proc "c" (controller: JPH_MotorcycleController, value: f32) ---

	@(link_name="JPH_MotorcycleController_GetLeanSpringIntegrationCoefficientDecay")
	jph_motorcycle_controller_get_lean_spring_integration_coefficient_decay :: proc "c" (controller: JPH_MotorcycleController) -> f32 ---

	@(link_name="JPH_MotorcycleController_SetLeanSpringIntegrationCoefficientDecay")
	jph_motorcycle_controller_set_lean_spring_integration_coefficient_decay :: proc "c" (controller: JPH_MotorcycleController, value: f32) ---

	@(link_name="JPH_MotorcycleController_GetLeanSmoothingFactor")
	jph_motorcycle_controller_get_lean_smoothing_factor :: proc "c" (controller: JPH_MotorcycleController) -> f32 ---

	@(link_name="JPH_MotorcycleController_SetLeanSmoothingFactor")
	jph_motorcycle_controller_set_lean_smoothing_factor :: proc "c" (controller: JPH_MotorcycleController, value: f32) ---

	// --- LinearCurve ---

	@(link_name="JPH_LinearCurve_Create")
	jph_linear_curve_create :: proc "c" () -> JPH_LinearCurve ---

	@(link_name="JPH_LinearCurve_Destroy")
	jph_linear_curve_destroy :: proc "c" (curve: JPH_LinearCurve) ---

	@(link_name="JPH_LinearCurve_Clear")
	jph_linear_curve_clear :: proc "c" (curve: JPH_LinearCurve) ---

	@(link_name="JPH_LinearCurve_Reserve")
	jph_linear_curve_reserve :: proc "c" (curve: JPH_LinearCurve, numPoints: u32) ---

	@(link_name="JPH_LinearCurve_AddPoint")
	jph_linear_curve_add_point :: proc "c" (curve: JPH_LinearCurve, x: f32, y: f32) ---

	@(link_name="JPH_LinearCurve_Sort")
	jph_linear_curve_sort :: proc "c" (curve: JPH_LinearCurve) ---

	@(link_name="JPH_LinearCurve_GetMinX")
	jph_linear_curve_get_min_x :: proc "c" (curve: JPH_LinearCurve) -> f32 ---

	@(link_name="JPH_LinearCurve_GetMaxX")
	jph_linear_curve_get_max_x :: proc "c" (curve: JPH_LinearCurve) -> f32 ---

	@(link_name="JPH_LinearCurve_GetValue")
	jph_linear_curve_get_value :: proc "c" (curve: JPH_LinearCurve, x: f32) -> f32 ---

	@(link_name="JPH_LinearCurve_GetPointCount")
	jph_linear_curve_get_point_count :: proc "c" (curve: JPH_LinearCurve) -> u32 ---

	@(link_name="JPH_LinearCurve_GetPoint")
	jph_linear_curve_get_point :: proc "c" (curve: JPH_LinearCurve, index: u32, result: ^JPH_Point) ---

	@(link_name="JPH_LinearCurve_GetPoints")
	jph_linear_curve_get_points :: proc "c" (curve: JPH_LinearCurve, points: ^JPH_Point, count: ^u32) ---

} // end foreign joltc
