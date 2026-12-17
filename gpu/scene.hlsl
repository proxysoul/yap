struct Draw
{
    int4 eye;
    int4 target;
    int4 place;
    int4 size;
    int4 sun;
    int4 look;
};

#ifdef VULKAN
[[vk::push_constant]] ConstantBuffer<Draw> d;
[[vk::binding(0, 0)]] Texture2D maps[3];
[[vk::binding(1, 0)]] Texture2D shade;
[[vk::binding(2, 0)]] SamplerState wrap;
[[vk::binding(3, 0)]] SamplerComparisonState less;
#else
ConstantBuffer<Draw> d : register(b0);
Texture2D maps[3] : register(t0);
Texture2D shade : register(t3);
SamplerState wrap : register(s0);
SamplerComparisonState less : register(s1);
#endif

static const float PI = 3.14159265;
static const float NEAR = 0.05;
static const float FAR = 600.0;
static const float SPAN = 48.0;

struct Mesh
{
    float3 pos : POSITION;
    float3 nrm : NORMAL;
    float2 uv : TEXCOORD0;
};

struct Lit
{
    float4 clip : SV_Position;
    float3 world : TEXCOORD0;
    float3 nrm : TEXCOORD1;
    float2 uv : TEXCOORD2;
};

float3 milli(int3 v) { return float3(v) * 0.001; }

float height(float2 p)
{
    float h = sin(p.x * 0.11) * 0.55 + cos(p.y * 0.083) * 0.7;
    h += sin((p.x + p.y) * 0.31) * 0.12 + cos(p.x * 0.57 - p.y * 0.41) * 0.06;
    float clearing = saturate(length(p - float2(0.0, 6.0)) / 18.0);
    float far = smoothstep(28.0, 110.0, length(p - float2(0.0, 12.0)));
    h = h * (0.25 + clearing) - 0.4;
    h += (sin(p.x * 0.021 + 1.3) * cos(p.y * 0.017) * 7.0 + sin(p.x * 0.047 + p.y * 0.031) * 2.5 + 4.0) * far;
    return h;
}

float3 slope(float2 p)
{
    float e = 0.05;
    float dx = height(p + float2(e, 0)) - height(p - float2(e, 0));
    float dz = height(p + float2(0, e)) - height(p - float2(0, e));
    return normalize(float3(-dx, 2.0 * e, -dz));
}

float4 project(float3 p)
{
    float3 eye = milli(d.eye.xyz);
    float3 f = normalize(milli(d.target.xyz) - eye);
    float3 r = normalize(cross(float3(0, 1, 0), f));
    float3 u = cross(f, r);
    float3 v = p - eye;
    float3 c = float3(dot(v, r), dot(v, u), dot(v, f));
    float t = 1.0 / tan(d.eye.w * 0.0005);
    float aspect = d.target.w * 0.001;
    float a = FAR / (FAR - NEAR);
    float4 clip = float4(c.x * t / aspect, c.y * t, c.z * a - NEAR * a, c.z);
#ifdef VULKAN
    clip.y = -clip.y;
#endif
    return clip;
}

float3 sunward() { return normalize(float3(d.sun.xyz)); }

float3 lightspace(float3 p)
{
    float3 l = sunward();
    float3 r = normalize(cross(float3(0, 1, 0), l));
    float3 u = cross(l, r);
    float3 c = p - float3(0, 0, 16);
    return float3(dot(c, r) / SPAN, dot(c, u) / SPAN, 0.5 - dot(c, l) / 120.0);
}

float3 placed(float3 local)
{
    float3 size = milli(d.size.xyz);
    float yaw = d.place.w * 0.001;
    float3 p = local * size;
    p = float3(p.x * cos(yaw) - p.z * sin(yaw), p.y, p.x * sin(yaw) + p.z * cos(yaw));
    float2 at = milli(d.place.xyz).xz;
    return p + float3(at.x, height(at) + d.place.y * 0.001 + size.y * 0.5, at.y);
}

Lit vsMesh(Mesh m)
{
    Lit o;
    float3 size = milli(d.size.xyz);
    float yaw = d.place.w * 0.001;
    float3 n = m.nrm / size;
    n = float3(n.x * cos(yaw) - n.z * sin(yaw), n.y, n.x * sin(yaw) + n.z * cos(yaw));
    o.world = placed(m.pos);
    o.nrm = normalize(n);
    o.uv = m.uv;
    o.clip = project(o.world);
    return o;
}

float4 vsShadow(Mesh m) : SV_Position
{
    float3 s = lightspace(placed(m.pos));
    float4 clip = float4(s.x, s.y, s.z, 1);
#ifdef VULKAN
    clip.y = -clip.y;
#endif
    return clip;
}

static const uint CELLS = 400;
static const float CELL = 0.6;

Lit vsGround(uint id : SV_VertexID)
{
    uint quad = id / 6;
    uint corner = id % 6;
    uint2 k = uint2(quad % CELLS, quad / CELLS);
    uint2 step[6] = { uint2(0, 0), uint2(0, 1), uint2(1, 1), uint2(0, 0), uint2(1, 1), uint2(1, 0) };
    float2 p = (float2(k + step[corner]) - CELLS * 0.5) * CELL + float2(0, 40);
    Lit o;
    o.world = float3(p.x, height(p), p.y);
    o.nrm = slope(p);
    o.uv = p / 2.2;
    o.clip = project(o.world);
    return o;
}

float4 vsSky(uint id : SV_VertexID) : SV_Position
{
    float2 p = float2((id << 1) & 2, id & 2);
    return float4(p * 2.0 - 1.0, 0.0, 1.0);
}

float3 skyColor(float3 dir)
{
    float3 l = sunward();
    float up = saturate(dir.y);
    float3 zenith = float3(0.09, 0.22, 0.50);
    float3 horizon = float3(0.66, 0.60, 0.53);
    float3 c = lerp(horizon, zenith, pow(up, 0.45));
    float mu = saturate(dot(dir, l));
    c += float3(1.0, 0.62, 0.32) * (pow(mu, 12.0) * 0.35 + pow(mu, 96.0) * 1.2);
    c += float3(1.0, 0.9, 0.75) * smoothstep(0.9994, 0.9997, mu) * 40.0;
    c = lerp(c, float3(0.42, 0.40, 0.36), saturate(-dir.y * 3.0));
    return c;
}

float3 aces(float3 x)
{
    x *= 0.62;
    return saturate((x * (2.51 * x + 0.03)) / (x * (2.43 * x + 0.59) + 0.14));
}

float sunlit(float3 world, float3 n)
{
    float3 s = lightspace(world + n * 0.04);
    float2 uv = float2(s.x * 0.5 + 0.5, 0.5 - s.y * 0.5);
    if (any(uv < 0.0) || any(uv > 1.0)) return 1.0;
    float lit = 0.0;
    float texel = 1.0 / 4096.0;
    [unroll] for (int y = -2; y <= 2; y++)
        [unroll] for (int x = -2; x <= 2; x++)
            lit += shade.SampleCmpLevelZero(less, uv + float2(x, y) * texel * 1.5, s.z - 0.0015);
    return lit / 25.0;
}

float3 lighting(float3 world, float3 n, float3 albedo, float rough, float ao)
{
    float3 l = sunward();
    float3 eye = milli(d.eye.xyz);
    float3 v = normalize(eye - world);
    float3 h = normalize(l + v);
    float nl = saturate(dot(n, l));
    float nv = saturate(dot(n, v)) + 1e-4;
    float nh = saturate(dot(n, h));
    float a = rough * rough;
    float a2 = a * a;
    float dd = nh * nh * (a2 - 1.0) + 1.0;
    float D = a2 / (PI * dd * dd);
    float k = (rough + 1.0) * (rough + 1.0) / 8.0;
    float G = (nl / (nl * (1.0 - k) + k)) * (nv / (nv * (1.0 - k) + k));
    float F = 0.04 + 0.96 * pow(1.0 - saturate(dot(v, h)), 5.0);
    float3 spec = D * G * F / max(4.0 * nl * nv, 1e-4);
    float3 diffuse = albedo / PI * (1.0 - F);
    float3 sun = float3(1.0, 0.86, 0.68) * 5.2;
    float shadow = sunlit(world, n);
    float3 sky = lerp(float3(0.20, 0.17, 0.13), float3(0.34, 0.46, 0.66), n.y * 0.5 + 0.5);
    float3 c = (diffuse + spec) * sun * nl * shadow + albedo * sky * ao * 1.25;
    float dist = length(world - eye);
    float3 dir = -v;
    float fog = 1.0 - exp(-dist * 0.0052 * exp(-max(world.y, 0.0) * 0.15));
    float3 haze = skyColor(normalize(float3(dir.x, max(dir.y, 0.02), dir.z))) * 0.85;
    return lerp(c, haze, fog);
}

float3 unpackNormal(float4 t, float3 n)
{
    float3 m = t.xyz * 2.0 - 1.0;
    float3 tx = normalize(float3(1, 0, 0) - n * n.x);
    float3 bz = cross(tx, n);
    return normalize(m.x * tx - m.y * bz + m.z * n);
}

float patch(float2 p)
{
    return sin(p.x * 0.071 + sin(p.y * 0.043) * 2.0) * 0.5 + sin(p.y * 0.057 + sin(p.x * 0.031) * 2.3) * 0.5;
}

float4 psGround(Lit i) : SV_Target
{
    float3 near = maps[0].Sample(wrap, i.uv).rgb;
    float3 far = maps[0].Sample(wrap, i.uv * 0.23 + 0.37).rgb;
    float3 albedo = lerp(near, far, 0.35) * lerp(0.72, 1.12, patch(i.world.xz) * 0.5 + 0.5);
    float3 arm = maps[2].Sample(wrap, i.uv).rgb;
    float3 n = unpackNormal(maps[1].Sample(wrap, i.uv), normalize(i.nrm));
    float3 c = lighting(i.world, n, albedo, max(arm.g, 0.35), arm.r);
    return float4(aces(c), 1);
}

float4 psMesh(Lit i) : SV_Target
{
    float3 albedo = maps[0].Sample(wrap, i.uv).rgb * (d.look.x * 0.001);
    float3 n = normalize(i.nrm);
    float rough = d.look.y * 0.001;
    float cavity = saturate(dot(albedo, float3(0.3, 0.59, 0.11)) * 2.4 + 0.35);
    float3 c = lighting(i.world, n, albedo, rough, cavity);
    return float4(aces(c), 1);
}

float4 psSky(float4 at : SV_Position) : SV_Target
{
    float2 ndc = float2(at.x / (d.size.w * 1.0), at.y / (d.look.w * 1.0)) * 2.0 - 1.0;
    float3 eye = milli(d.eye.xyz);
    float3 f = normalize(milli(d.target.xyz) - eye);
    float3 r = normalize(cross(float3(0, 1, 0), f));
    float3 u = cross(f, r);
    float t = tan(d.eye.w * 0.0005);
    float aspect = d.target.w * 0.001;
    float3 dir = normalize(f + r * ndc.x * t * aspect - u * ndc.y * t);
    return float4(aces(skyColor(dir) * 1.25), 1);
}
