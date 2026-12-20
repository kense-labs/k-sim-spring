# k-sim-spring

K1514 · 弹簧阻尼 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 胡克弹簧阻尼器力计算器(F=-k*(x-x0)-c*v)，校验刚度与阻尼非负并确保平衡静止态输出零力。

## 架构与安装

根门面 [`sim_spring.k`](sim_spring.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import sim_spring;`：

```sh
k add kense-labs/k-sim-spring --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](sim_spring.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：位置偏移、速度、弹簧刚度(-1..10)与阻尼(-1..5)共 24 组弹簧验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
