# Architecture

## 1. Request Flow

Client  
↓  
ALB (Layer 7 routing)  
↓  
ECS Fargate Task  
↓  
Redis  
↓  
Lua Script (atomic rate limiter)

---

## 2. Rate Limiting Implementation

Gatekeeper uses Redis Lua scripting for atomicity.

Why Lua?

Because naive rate limiting using:

- GET
- INCR
- EXPIRE

can cause race conditions under concurrency.

The Lua script ensures:

- Increment + expiration logic is atomic
- Accurate window handling
- No double increments
- Correct behavior under burst traffic

---

## 3. Failure Behavior

If Redis is unreachable:

- Requests are rejected
- System fails closed

This prevents accidental unlimited access.

---

## 4. Deployment Architecture

Public Subnets:

- ALB
- ECS tasks
- Redis

No NAT gateway or VPC Interface Endpoints required (Cost Optimized).

ECS tasks use public IPs for outbound AWS service access, but ingress is strictly limited to the ALB via Security Groups.
