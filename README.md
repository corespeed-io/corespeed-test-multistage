# corespeed-test-multistage

测试 `build_target` 参数（多阶段构建）。

## 构建阶段

Dockerfile 包含以下阶段：

1. `base` - 基础依赖阶段
2. `builder` - 编译/构建阶段
3. `development` - 开发环境（包含完整 node_modules）
4. `production` - 生产环境（精简版）
5. `test` - 测试环境（包含测试工具）

## 测试用例

### Case 1: 完整构建（无 target，构建最后一个阶段）
| 参数 | 值 |
|------|-----|
| `build_target` | `` |
| 结果 | 构建 `production` 阶段 |

### Case 2: 构建开发环境
| 参数 | 值 |
|------|-----|
| `build_target` | `development` |
| 结果 | 包含开发依赖，支持热重载 |

### Case 3: 构建生产环境
| 参数 | 值 |
|------|-----|
| `build_target` | `production` |
| 结果 | 最小化镜像，只有生产依赖 |

### Case 4: 构建测试环境
| 参数 | 值 |
|------|-----|
| `build_target` | `test` |
| 结果 | 包含测试工具，用于 CI/CD |

## 预期镜像大小差异

| 阶段 | 预期大小 | 说明 |
|------|----------|------|
| development | ~300MB | 完整依赖 + 开发工具 |
| production | ~150MB | 只有运行时依赖 |
| test | ~350MB | 包含测试框架 |

## 验证方式

访问 `/stage` 接口查看当前构建阶段：

```json
{
  "stage": "production",
  "nodeEnv": "production"
}
```

## 本地测试

```bash
# Case 1: 完整构建（production）
docker build -t test-multi-1 .

# Case 2: 开发环境
docker build -t test-multi-2 --target development .

# Case 3: 生产环境
docker build -t test-multi-3 --target production .

# Case 4: 测试环境
docker build -t test-multi-4 --target test .

# 验证
docker run -p 8080:8080 test-multi-3
curl http://localhost:8080/stage
```
